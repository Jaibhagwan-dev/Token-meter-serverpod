import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Generates token-efficiency insights using Google Gemini when configured,
/// falling back cleanly to deterministic telemetry heuristics otherwise.
class GeminiInsightsService {
  static const List<String> _geminiModels = [
    'gemini-flash-latest',
    'gemini-3.5-flash-lite',
  ];

  /// Generates up to 4 optimization insights for the provided telemetry.
  static Future<List<OptimizationInsight>> generateInsights({
    required Session session,
    required int? projectId,
    required List<Project> projects,
    required List<UsageEvent> events,
  }) async {
    if (events.isEmpty) {
      return [];
    }

    final isSample = events.any((e) => e.isSampleData);
    final apiKey = _resolveApiKey(session);

    if (apiKey != null && apiKey.isNotEmpty) {
      try {
        final geminiInsights = await _callGemini(
          apiKey: apiKey,
          projectId: projectId,
          projects: projects,
          events: events,
          isSample: isSample,
        );
        if (geminiInsights.isNotEmpty) {
          return geminiInsights;
        }
      } catch (e, stack) {
        session.log(
          'Gemini insight generation failed, falling back to heuristics: $e',
          level: LogLevel.warning,
          stackTrace: stack,
        );
      }
    }

    return generateHeuristicInsights(
      projectId: projectId,
      events: events,
      isSample: isSample,
    );
  }

  static String? _resolveApiKey(Session session) {
    final fromPasswords = session.passwords['geminiApiKey']?.trim();
    if (fromPasswords != null && fromPasswords.isNotEmpty) {
      return fromPasswords;
    }
    final fromEnv = Platform.environment['GEMINI_API_KEY']?.trim();
    if (fromEnv != null && fromEnv.isNotEmpty) {
      return fromEnv;
    }
    return null;
  }

  static Future<List<OptimizationInsight>> _callGemini({
    required String apiKey,
    required int? projectId,
    required List<Project> projects,
    required List<UsageEvent> events,
    required bool isSample,
  }) async {
    final telemetrySummary = _buildPromptPayload(projects, events);
    final prompt =
        '''
You are Token Meter's AI usage optimization analyst.
Analyze the following developer AI token telemetry JSON and return ONLY a JSON array (no markdown prose) of 2 to 4 concrete optimization insights.
Each array item must have these exact keys:
- "title": short string (<= 65 chars)
- "summary": 1-2 sentence explanation referencing numbers from the telemetry
- "recommendation": 1-2 sentence concrete developer action
- "category": one of "repeated_context", "context_bloat", "model_rightsizing", "spike_alert"
- "severity": one of "high", "medium", "low"
- "estimatedSavingsTokens": integer
- "estimatedSavingsUsd": number

Telemetry:
$telemetrySummary
''';

    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      Object? lastError;
      for (final model in _geminiModels) {
        try {
          final uri = Uri.parse(
            'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent',
          );
          final request = await client.postUrl(uri);
          request.headers.contentType = ContentType.json;
          request.headers.set('x-goog-api-key', apiKey);
          request.write(
            jsonEncode({
              'contents': [
                {
                  'parts': [
                    {'text': prompt},
                  ],
                },
              ],
              'generationConfig': {
                'temperature': 0.2,
                'responseMimeType': 'application/json',
              },
            }),
          );

          final response = await request.close().timeout(
            const Duration(seconds: 20),
          );
          final body = await utf8.decodeStream(response);
          if (response.statusCode < 200 || response.statusCode >= 300) {
            lastError = HttpException(
              'Gemini ($model) HTTP ${response.statusCode}: $body',
              uri: uri,
            );
            continue;
          }

          final decoded = jsonDecode(body) as Map<String, dynamic>;
          final candidates = decoded['candidates'] as List<dynamic>?;
          if (candidates == null || candidates.isEmpty) {
            continue;
          }
          final content = candidates.first['content'] as Map<String, dynamic>?;
          final parts = content?['parts'] as List<dynamic>?;
          if (parts == null || parts.isEmpty) {
            continue;
          }
          var rawText = (parts.first['text'] as String? ?? '').trim();
          rawText = _stripMarkdownFences(rawText);

          final parsed = jsonDecode(rawText);
          final items = parsed is List
              ? parsed
              : (parsed is Map<String, dynamic> && parsed['insights'] is List
                    ? parsed['insights'] as List<dynamic>
                    : null);
          if (items == null) continue;

          final now = DateTime.now().toUtc();
          final results = <OptimizationInsight>[];
          for (final item in items.take(4)) {
            if (item is! Map<String, dynamic>) continue;
            final title = (item['title'] as String? ?? '').trim();
            final summary = (item['summary'] as String? ?? '').trim();
            final recommendation = (item['recommendation'] as String? ?? '')
                .trim();
            if (title.isEmpty || summary.isEmpty || recommendation.isEmpty) {
              continue;
            }
            results.add(
              OptimizationInsight(
                projectId: projectId,
                title: title,
                summary: summary,
                recommendation: recommendation,
                category: _validCategory(item['category'] as String?),
                severity: _validSeverity(item['severity'] as String?),
                estimatedSavingsTokens:
                    (item['estimatedSavingsTokens'] as num?)?.toInt() ?? 0,
                estimatedSavingsUsd:
                    (item['estimatedSavingsUsd'] as num?)?.toDouble() ?? 0.0,
                source: 'gemini',
                isSampleData: isSample,
                createdAt: now,
              ),
            );
          }
          if (results.isNotEmpty) {
            return results;
          }
        } catch (e) {
          lastError = e;
        }
      }
      if (lastError != null) {
        throw lastError;
      }
      return [];
    } finally {
      client.close(force: true);
    }
  }

  /// Deterministic analyzer used when GEMINI_API_KEY is unset or unavailable.
  static List<OptimizationInsight> generateHeuristicInsights({
    required int? projectId,
    required List<UsageEvent> events,
    required bool isSample,
  }) {
    final now = DateTime.now().toUtc();
    final insights = <OptimizationInsight>[];

    final totalTokens = events.fold<int>(0, (s, e) => s + e.totalTokens);
    final totalContext = events.fold<int>(0, (s, e) => s + e.contextTokens);
    final totalSpend = events.fold<double>(
      0,
      (s, e) => s + e.estimatedCostUsd,
    );

    final repeatedEvents = events
        .where((e) => e.wasteFlags.contains('repeated_context'))
        .toList();
    if (repeatedEvents.isNotEmpty) {
      final repeatedCtxTokens = repeatedEvents.fold<int>(
        0,
        (s, e) => s + (e.contextTokens * 0.65).round(),
      );
      final repeatedSavingsUsd = repeatedEvents.fold<double>(
        0,
        (s, e) => s + e.estimatedCostUsd * 0.45,
      );
      insights.add(
        OptimizationInsight(
          projectId: projectId,
          title: 'Repeated system & repo context across requests',
          summary:
              '${repeatedEvents.length} requests resent the same context prefix, accounting for ~${_formatTokens(repeatedCtxTokens)} redundant context tokens.',
          recommendation:
              'Enable provider prompt caching or trim static system instructions and unchanged repository files between turns.',
          category: 'repeated_context',
          severity: repeatedEvents.length >= 4 ? 'high' : 'medium',
          estimatedSavingsTokens: repeatedCtxTokens,
          estimatedSavingsUsd: _round2(repeatedSavingsUsd),
          source: 'heuristic',
          isSampleData: isSample,
          createdAt: now,
        ),
      );
    }

    final contextShare = totalTokens > 0 ? totalContext / totalTokens : 0.0;
    if (contextShare >= 0.32) {
      final reducibleTokens = (totalContext * 0.35).round();
      final savingsUsd = totalSpend * contextShare * 0.35;
      insights.add(
        OptimizationInsight(
          projectId: projectId,
          title: 'Context history dominates token consumption',
          summary:
              'Context and conversation history make up ${(contextShare * 100).toStringAsFixed(1)}% of total tokens (${_formatTokens(totalContext)} of ${_formatTokens(totalTokens)}).',
          recommendation:
              'Compact long coding threads every 8-10 turns and pass targeted file ranges instead of whole-file dumps.',
          category: 'context_bloat',
          severity: contextShare >= 0.45 ? 'high' : 'medium',
          estimatedSavingsTokens: reducibleTokens,
          estimatedSavingsUsd: _round2(savingsUsd),
          source: 'heuristic',
          isSampleData: isSample,
          createdAt: now,
        ),
      );
    }

    final rightsizingEvents = events
        .where((e) => e.wasteFlags.contains('suboptimal_model_tier'))
        .toList();
    if (rightsizingEvents.isNotEmpty) {
      final savingsUsd = rightsizingEvents.fold<double>(
        0,
        (s, e) => s + e.estimatedCostUsd * 0.70,
      );
      final tokens = rightsizingEvents.fold<int>(
        0,
        (s, e) => s + e.totalTokens,
      );
      insights.add(
        OptimizationInsight(
          projectId: projectId,
          title: 'Flagship models used for short-output tasks',
          summary:
              '${rightsizingEvents.length} low-output calls (<250 output tokens) used flagship models when a Flash/Mini tier handles them at ~70-85% lower cost.',
          recommendation:
              'Route boilerplate edits, classification, and short Q&A to gemini-2.5-flash, gpt-4o-mini, or claude-3-5-haiku.',
          category: 'model_rightsizing',
          severity: 'medium',
          estimatedSavingsTokens: (tokens * 0.25).round(),
          estimatedSavingsUsd: _round2(math.max(0.05, savingsUsd)),
          source: 'heuristic',
          isSampleData: isSample,
          createdAt: now,
        ),
      );
    }

    final spikeEvents = events
        .where(
          (e) =>
              e.wasteFlags.contains('usage_spike') ||
              e.wasteFlags.contains('oversized_prompt'),
        )
        .toList();
    if (spikeEvents.isNotEmpty) {
      final spikeTokens = spikeEvents.fold<int>(
        0,
        (s, e) => s + (e.totalTokens * 0.4).round(),
      );
      final spikeUsd = spikeEvents.fold<double>(
        0,
        (s, e) => s + e.estimatedCostUsd * 0.4,
      );
      insights.add(
        OptimizationInsight(
          projectId: projectId,
          title: 'Oversized prompt spikes detected',
          summary:
              '${spikeEvents.length} requests exceeded normal project size or 24K prompt tokens, driving disproportionate spend.',
          recommendation:
              'Add pre-flight token budget guards and exclude lockfiles, build artifacts, and generated directories from context.',
          category: 'spike_alert',
          severity: 'high',
          estimatedSavingsTokens: spikeTokens,
          estimatedSavingsUsd: _round2(spikeUsd),
          source: 'heuristic',
          isSampleData: isSample,
          createdAt: now,
        ),
      );
    }

    if (insights.isEmpty) {
      insights.add(
        OptimizationInsight(
          projectId: projectId,
          title: 'Token efficiency looks healthy',
          summary:
              'Across ${events.length} tracked requests (${_formatTokens(totalTokens)} tokens), no major context bloat or spike anomalies were detected.',
          recommendation:
              'Continue monitoring prompt hashes and per-project spend budgets as session volume grows.',
          category: 'context_bloat',
          severity: 'low',
          estimatedSavingsTokens: 0,
          estimatedSavingsUsd: 0.0,
          source: 'heuristic',
          isSampleData: isSample,
          createdAt: now,
        ),
      );
    }

    return insights;
  }

  static String _buildPromptPayload(
    List<Project> projects,
    List<UsageEvent> events,
  ) {
    final totalTokens = events.fold<int>(0, (s, e) => s + e.totalTokens);
    final totalCost = events.fold<double>(0, (s, e) => s + e.estimatedCostUsd);
    final totalContext = events.fold<int>(0, (s, e) => s + e.contextTokens);
    final flagCounts = <String, int>{};
    final modelStats = <String, Map<String, dynamic>>{};

    for (final e in events) {
      for (final f in e.wasteFlags) {
        flagCounts[f] = (flagCounts[f] ?? 0) + 1;
      }
      final m = modelStats.putIfAbsent(
        e.model,
        () => {'requests': 0, 'tokens': 0, 'costUsd': 0.0},
      );
      m['requests'] = (m['requests'] as int) + 1;
      m['tokens'] = (m['tokens'] as int) + e.totalTokens;
      m['costUsd'] = _round2((m['costUsd'] as double) + e.estimatedCostUsd);
    }

    return jsonEncode({
      'projectCount': projects.length,
      'requestCount': events.length,
      'totalTokens': totalTokens,
      'contextTokens': totalContext,
      'totalCostUsd': _round2(totalCost),
      'wasteFlagCounts': flagCounts,
      'models': modelStats,
    });
  }

  static String _stripMarkdownFences(String text) {
    var out = text.trim();
    if (out.startsWith('```')) {
      final firstNewline = out.indexOf('\n');
      if (firstNewline != -1) {
        out = out.substring(firstNewline + 1);
      }
      if (out.endsWith('```')) {
        out = out.substring(0, out.length - 3);
      }
    }
    return out.trim();
  }

  static String _validCategory(String? value) {
    const allowed = {
      'repeated_context',
      'context_bloat',
      'model_rightsizing',
      'spike_alert',
    };
    return allowed.contains(value) ? value! : 'context_bloat';
  }

  static String _validSeverity(String? value) {
    const allowed = {'high', 'medium', 'low'};
    return allowed.contains(value) ? value! : 'medium';
  }

  static String _formatTokens(int tokens) {
    if (tokens >= 1000000) {
      return '${(tokens / 1000000).toStringAsFixed(2)}M';
    }
    if (tokens >= 1000) {
      return '${(tokens / 1000).toStringAsFixed(1)}K';
    }
    return '$tokens';
  }

  static double _round2(double v) => (v * 100).round() / 100;
}
