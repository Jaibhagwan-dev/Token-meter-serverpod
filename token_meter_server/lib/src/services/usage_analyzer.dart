import 'dart:math' as math;

import '../generated/protocol.dart';

/// Per-1M-token USD pricing for common LLM models.
class ModelPricing {
  final double inputPerMillion;
  final double outputPerMillion;

  const ModelPricing({
    required this.inputPerMillion,
    required this.outputPerMillion,
  });
}

/// Result of analyzing a single usage event for waste indicators.
class WasteEvaluation {
  final double wasteScore;
  final List<String> wasteFlags;

  const WasteEvaluation({
    required this.wasteScore,
    required this.wasteFlags,
  });
}

/// Stateless pricing, waste detection, and dashboard aggregation utilities.
class UsageAnalyzer {
  static const Map<String, ModelPricing> _pricingByModel = {
    'gemini-2.5-pro': ModelPricing(
      inputPerMillion: 1.25,
      outputPerMillion: 10.0,
    ),
    'gemini-2.5-flash': ModelPricing(
      inputPerMillion: 0.15,
      outputPerMillion: 0.60,
    ),
    'gemini-2.0-flash': ModelPricing(
      inputPerMillion: 0.10,
      outputPerMillion: 0.40,
    ),
    'gpt-4o': ModelPricing(inputPerMillion: 2.50, outputPerMillion: 10.0),
    'gpt-4o-mini': ModelPricing(inputPerMillion: 0.15, outputPerMillion: 0.60),
    'o3-mini': ModelPricing(inputPerMillion: 1.10, outputPerMillion: 4.40),
    'claude-sonnet-4': ModelPricing(
      inputPerMillion: 3.00,
      outputPerMillion: 15.0,
    ),
    'claude-3-5-haiku': ModelPricing(
      inputPerMillion: 0.80,
      outputPerMillion: 4.00,
    ),
    'claude-opus-4': ModelPricing(
      inputPerMillion: 15.0,
      outputPerMillion: 75.0,
    ),
  };

  static const ModelPricing _fallbackPricing = ModelPricing(
    inputPerMillion: 1.00,
    outputPerMillion: 4.00,
  );

  static const List<String> _flagshipModels = [
    'gemini-2.5-pro',
    'gpt-4o',
    'claude-sonnet-4',
    'claude-opus-4',
  ];

  /// Resolves pricing for [model] by exact or substring match.
  static ModelPricing pricingForModel(String model) {
    final normalized = model.trim().toLowerCase();
    final exact = _pricingByModel[normalized];
    if (exact != null) return exact;

    for (final entry in _pricingByModel.entries) {
      if (normalized.contains(entry.key)) {
        return entry.value;
      }
    }
    return _fallbackPricing;
  }

  /// Estimates USD cost for input, context, and output tokens.
  static double estimateCostUsd({
    required String model,
    required int inputTokens,
    required int outputTokens,
    required int contextTokens,
  }) {
    final pricing = pricingForModel(model);
    final promptTokens = math.max(0, inputTokens) + math.max(0, contextTokens);
    final completionTokens = math.max(0, outputTokens);
    final raw =
        (promptTokens / 1000000.0) * pricing.inputPerMillion +
        (completionTokens / 1000000.0) * pricing.outputPerMillion;
    return (raw * 1000000).round() / 1000000;
  }

  /// Evaluates potential token waste flags and score for a new event against
  /// recent events in the same project.
  static WasteEvaluation evaluateWaste({
    required IngestUsageRequest request,
    required List<UsageEvent> recentProjectEvents,
  }) {
    final input = math.max(0, request.inputTokens);
    final output = math.max(0, request.outputTokens);
    final context = math.max(0, request.contextTokens);
    final total = input + output + context;

    final flags = <String>[];
    var score = 0.0;

    if (total == 0) {
      return const WasteEvaluation(wasteScore: 0.0, wasteFlags: []);
    }

    // 1. Repeated context detection via matching promptHash.
    final hash = request.promptHash?.trim();
    if (hash != null && hash.isNotEmpty && context >= 1200) {
      final matches = recentProjectEvents
          .where((e) => e.promptHash == hash && e.contextTokens >= 1200)
          .length;
      if (matches >= 2) {
        flags.add('repeated_context');
        score += 0.34;
      }
    }

    // 2. Context/history dominating the total token payload.
    final contextRatio = context / total;
    if (context >= 1500 && contextRatio >= 0.45) {
      flags.add('high_context_ratio');
      score += math.min(0.32, (contextRatio - 0.30) * 0.65);
    }

    // 3. Oversized prompt + context payload.
    if (input + context >= 24000) {
      flags.add('oversized_prompt');
      score += 0.25;
    }

    // 4. Usage spike compared to recent baseline for the project.
    if (recentProjectEvents.length >= 3 && total >= 4000) {
      final sum = recentProjectEvents.fold<int>(
        0,
        (acc, e) => acc + e.totalTokens,
      );
      final avg = sum / recentProjectEvents.length;
      if (avg > 0 && total >= avg * 2.2) {
        flags.add('usage_spike');
        score += 0.25;
      }
    }

    // 5. Flagship model used for tiny low-complexity completion.
    final normalizedModel = request.model.trim().toLowerCase();
    final isFlagship = _flagshipModels.any(normalizedModel.contains);
    if (isFlagship && output < 250 && (input + context) < 4000) {
      flags.add('suboptimal_model_tier');
      score += 0.22;
    }

    final clamped = math.min(0.95, math.max(0.0, score));
    final roundedScore = (clamped * 1000).round() / 1000;
    return WasteEvaluation(wasteScore: roundedScore, wasteFlags: flags);
  }

  /// Aggregates projects, events, and insights into a [DashboardSummary].
  static DashboardSummary buildDashboardSummary({
    required List<Project> projects,
    required List<UsageEvent> events,
    required List<OptimizationInsight> insights,
  }) {
    var totalTokens = 0;
    var totalInput = 0;
    var totalOutput = 0;
    var totalContext = 0;
    var totalSpend = 0.0;
    var weightedWasteTokens = 0.0;
    var potentialSavingsUsd = 0.0;
    var flaggedCount = 0;
    var hasSample = false;

    final eventsByProject = <int, List<UsageEvent>>{};
    final eventsByDay = <String, List<UsageEvent>>{};
    final eventsByModel = <String, List<UsageEvent>>{};

    for (final e in events) {
      totalTokens += e.totalTokens;
      totalInput += e.inputTokens;
      totalOutput += e.outputTokens;
      totalContext += e.contextTokens;
      totalSpend += e.estimatedCostUsd;
      weightedWasteTokens += e.totalTokens * e.wasteScore;
      potentialSavingsUsd += e.estimatedCostUsd * e.wasteScore;
      if (e.wasteFlags.isNotEmpty) {
        flaggedCount++;
      }
      if (e.isSampleData) {
        hasSample = true;
      }

      eventsByProject.putIfAbsent(e.projectId, () => []).add(e);

      final dayKey = _dayKey(e.createdAt);
      eventsByDay.putIfAbsent(dayKey, () => []).add(e);

      final modelKey = '${e.provider}::${e.model}';
      eventsByModel.putIfAbsent(modelKey, () => []).add(e);
    }

    final inputShare = totalTokens > 0
        ? _round1((totalInput / totalTokens) * 100)
        : 0.0;
    final outputShare = totalTokens > 0
        ? _round1((totalOutput / totalTokens) * 100)
        : 0.0;
    final contextShare = totalTokens > 0
        ? _round1(math.max(0.0, 100.0 - inputShare - outputShare))
        : 0.0;
    final potentialWastePct = totalTokens > 0
        ? _round1((weightedWasteTokens / totalTokens) * 100)
        : 0.0;

    final projectStats = projects.map((project) {
      final pEvents = eventsByProject[project.id] ?? const <UsageEvent>[];
      var pTokens = 0;
      var pSpend = 0.0;
      var pWeightedWaste = 0.0;
      var pFlagged = 0;
      for (final e in pEvents) {
        pTokens += e.totalTokens;
        pSpend += e.estimatedCostUsd;
        pWeightedWaste += e.totalTokens * e.wasteScore;
        if (e.wasteFlags.isNotEmpty) pFlagged++;
      }
      return ProjectStats(
        project: project,
        totalTokens: pTokens,
        estimatedSpendUsd: _round4(pSpend),
        requestCount: pEvents.length,
        wastePercent: pTokens > 0
            ? _round1((pWeightedWaste / pTokens) * 100)
            : 0.0,
        flaggedEventsCount: pFlagged,
      );
    }).toList()..sort((a, b) => b.totalTokens.compareTo(a.totalTokens));

    final sortedDayKeys = eventsByDay.keys.toList()..sort();
    final dailyTrend = sortedDayKeys.map((day) {
      final dayEvents = eventsByDay[day]!;
      var dIn = 0;
      var dOut = 0;
      var dCtx = 0;
      var dCost = 0.0;
      for (final e in dayEvents) {
        dIn += e.inputTokens;
        dOut += e.outputTokens;
        dCtx += e.contextTokens;
        dCost += e.estimatedCostUsd;
      }
      return DailyUsagePoint(
        dateLabel: day.substring(5), // MM-DD
        inputTokens: dIn,
        outputTokens: dOut,
        contextTokens: dCtx,
        costUsd: _round4(dCost),
        requests: dayEvents.length,
      );
    }).toList();

    final modelBreakdown = eventsByModel.entries.map((entry) {
      final parts = entry.key.split('::');
      final mEvents = entry.value;
      var mTokens = 0;
      var mCost = 0.0;
      var mWasteSum = 0.0;
      for (final e in mEvents) {
        mTokens += e.totalTokens;
        mCost += e.estimatedCostUsd;
        mWasteSum += e.wasteScore;
      }
      return ModelUsageStats(
        provider: parts[0],
        model: parts.length > 1 ? parts[1] : parts[0],
        totalTokens: mTokens,
        costUsd: _round4(mCost),
        requests: mEvents.length,
        avgWasteScore: mEvents.isNotEmpty
            ? _round4(mWasteSum / mEvents.length)
            : 0.0,
      );
    }).toList()..sort((a, b) => b.totalTokens.compareTo(a.totalTokens));

    final recent = List<UsageEvent>.from(events)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return DashboardSummary(
      totalTokens: totalTokens,
      totalInputTokens: totalInput,
      totalOutputTokens: totalOutput,
      totalContextTokens: totalContext,
      estimatedSpendUsd: _round4(totalSpend),
      requestCount: events.length,
      flaggedRequestCount: flaggedCount,
      potentialWastePercent: potentialWastePct,
      potentialSavingsUsd: _round4(potentialSavingsUsd),
      inputSharePercent: inputShare,
      outputSharePercent: outputShare,
      contextSharePercent: contextShare,
      isSampleData: hasSample,
      projects: projectStats,
      dailyTrend: dailyTrend,
      modelBreakdown: modelBreakdown,
      recentEvents: recent.take(25).toList(),
      insights: insights,
    );
  }

  static String _dayKey(DateTime dt) {
    final utc = dt.toUtc();
    final m = utc.month.toString().padLeft(2, '0');
    final d = utc.day.toString().padLeft(2, '0');
    return '${utc.year}-$m-$d';
  }

  static double _round1(double v) => (v * 10).round() / 10;
  static double _round4(double v) => (v * 10000).round() / 10000;
}
