import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/sample_data_seeder.dart';
import '../services/usage_analyzer.dart';

/// Handles usage telemetry ingestion, waste analysis, and dashboard analytics.
class UsageEndpoint extends Endpoint {
  /// Returns the aggregated dashboard summary for all projects or a single
  /// [projectId] over the trailing [days] window.
  Future<DashboardSummary> getDashboardSummary(
    Session session, {
    int? projectId,
    int days = 14,
  }) async {
    await SampleDataSeeder.seedIfEmpty(session);

    final projects = await Project.db.find(
      session,
      orderBy: (t) => t.createdAt.asc(),
    );

    final safeDays = math.max(1, math.min(90, days));
    final cutoff = DateTime.now().toUtc().subtract(Duration(days: safeDays));

    final events = await UsageEvent.db.find(
      session,
      where: (t) {
        final timeFilter = t.createdAt >= cutoff;
        return projectId != null
            ? t.projectId.equals(projectId) & timeFilter
            : timeFilter;
      },
      orderBy: (t) => t.createdAt.desc(),
    );

    final insights = await OptimizationInsight.db.find(
      session,
      where: projectId != null
          ? (t) => t.projectId.equals(projectId) | t.projectId.equals(null)
          : null,
      orderBy: (t) => t.createdAt.desc(),
      limit: 10,
    );

    return UsageAnalyzer.buildDashboardSummary(
      projects: projects,
      events: events,
      insights: insights,
    );
  }

  /// Lists usage telemetry events, optionally filtered by [projectId] and
  /// [onlyFlagged].
  Future<List<UsageEvent>> listUsageEvents(
    Session session, {
    int? projectId,
    bool onlyFlagged = false,
    int limit = 50,
  }) async {
    final safeLimit = math.max(1, math.min(200, limit));
    final events = await UsageEvent.db.find(
      session,
      where: projectId != null ? (t) => t.projectId.equals(projectId) : null,
      orderBy: (t) => t.createdAt.desc(),
      limit: onlyFlagged ? safeLimit * 3 : safeLimit,
    );

    if (!onlyFlagged) {
      return events;
    }
    return events
        .where((e) => e.wasteFlags.isNotEmpty)
        .take(safeLimit)
        .toList();
  }

  /// Ingests a new AI usage telemetry event, estimates cost if omitted,
  /// evaluates waste flags against recent project events, and stores the row.
  Future<UsageEvent> ingestUsageEvent(
    Session session,
    IngestUsageRequest request,
  ) async {
    final project = await Project.db.findById(session, request.projectId);
    if (project == null) {
      throw ArgumentError('Project with id ${request.projectId} not found.');
    }

    final input = math.max(0, request.inputTokens);
    final output = math.max(0, request.outputTokens);
    final context = math.max(0, request.contextTokens);
    final total = input + output + context;

    final recentEvents = await UsageEvent.db.find(
      session,
      where: (t) => t.projectId.equals(request.projectId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 20,
    );

    final normalizedReq = IngestUsageRequest(
      projectId: request.projectId,
      sessionKey: request.sessionKey,
      provider: request.provider.trim().toLowerCase(),
      model: request.model.trim(),
      sourceTool: request.sourceTool.trim().toLowerCase(),
      inputTokens: input,
      outputTokens: output,
      contextTokens: context,
      promptHash: request.promptHash?.trim(),
      promptPreview: request.promptPreview?.trim(),
      estimatedCostUsd: request.estimatedCostUsd,
    );

    final evaluation = UsageAnalyzer.evaluateWaste(
      request: normalizedReq,
      recentProjectEvents: recentEvents,
    );

    final cost =
        request.estimatedCostUsd ??
        UsageAnalyzer.estimateCostUsd(
          model: normalizedReq.model,
          inputTokens: input,
          outputTokens: output,
          contextTokens: context,
        );

    final now = DateTime.now().toUtc();
    project.updatedAt = now;
    await Project.db.updateRow(session, project);

    return UsageEvent.db.insertRow(
      session,
      UsageEvent(
        projectId: request.projectId,
        sessionKey: normalizedReq.sessionKey,
        provider: normalizedReq.provider.isEmpty
            ? project.defaultProvider
            : normalizedReq.provider,
        model: normalizedReq.model.isEmpty
            ? 'gemini-2.5-flash'
            : normalizedReq.model,
        sourceTool: normalizedReq.sourceTool.isEmpty
            ? 'api'
            : normalizedReq.sourceTool,
        inputTokens: input,
        outputTokens: output,
        contextTokens: context,
        totalTokens: total,
        estimatedCostUsd: cost,
        promptHash: normalizedReq.promptHash?.isEmpty == true
            ? null
            : normalizedReq.promptHash,
        promptPreview: normalizedReq.promptPreview?.isEmpty == true
            ? null
            : normalizedReq.promptPreview,
        wasteScore: evaluation.wasteScore,
        wasteFlags: evaluation.wasteFlags,
        isSampleData: false,
        createdAt: now,
      ),
    );
  }

  /// Populates illustrative sample telemetry across demo projects.
  Future<int> seedSampleData(Session session) async {
    await clearSampleData(session);
    await SampleDataSeeder.seedSampleTelemetry(session);
    return UsageEvent.db.count(session);
  }

  /// Removes sample telemetry rows while preserving live ingested events.
  Future<int> clearSampleData(Session session) async {
    final deletedEvents = await UsageEvent.db.deleteWhere(
      session,
      where: (t) => t.isSampleData.equals(true),
    );
    await OptimizationInsight.db.deleteWhere(
      session,
      where: (t) => t.isSampleData.equals(true),
    );
    return deletedEvents.length;
  }
}
