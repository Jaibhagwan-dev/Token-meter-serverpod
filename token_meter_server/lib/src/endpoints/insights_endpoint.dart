import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/gemini_insights_service.dart';

/// Generates and retrieves AI usage optimization insights.
class InsightsEndpoint extends Endpoint {
  /// Lists persisted optimization insights ordered by newest first.
  Future<List<OptimizationInsight>> listInsights(
    Session session, {
    int? projectId,
  }) async {
    return OptimizationInsight.db.find(
      session,
      where: projectId != null
          ? (t) => t.projectId.equals(projectId) | t.projectId.equals(null)
          : null,
      orderBy: (t) => t.createdAt.desc(),
      limit: 12,
    );
  }

  /// Analyzes current usage telemetry via Google Gemini (with deterministic
  /// heuristic fallback) and persists fresh [OptimizationInsight] records.
  Future<List<OptimizationInsight>> analyzeAndGenerateInsights(
    Session session, {
    int? projectId,
  }) async {
    final projects = await Project.db.find(session);
    final events = await UsageEvent.db.find(
      session,
      where: projectId != null ? (t) => t.projectId.equals(projectId) : null,
      orderBy: (t) => t.createdAt.desc(),
      limit: 150,
    );

    if (events.isEmpty) {
      return [];
    }

    final generated = await GeminiInsightsService.generateInsights(
      session: session,
      projectId: projectId,
      projects: projects,
      events: events,
    );

    if (projectId != null) {
      await OptimizationInsight.db.deleteWhere(
        session,
        where: (t) => t.projectId.equals(projectId),
      );
    } else {
      await OptimizationInsight.db.deleteWhere(
        session,
        where: (t) => t.projectId.equals(null),
      );
    }

    final inserted = <OptimizationInsight>[];
    for (final insight in generated) {
      inserted.add(await OptimizationInsight.db.insertRow(session, insight));
    }
    return inserted;
  }
}
