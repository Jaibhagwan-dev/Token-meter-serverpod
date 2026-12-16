import 'package:test/test.dart';
import 'package:token_meter_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Token Meter endpoints', (sessionBuilder, endpoints) {
    test('creates projects with unique slugs and lists them', () async {
      final first = await endpoints.project.createProject(
        sessionBuilder,
        name: 'My AI App',
        description: 'Primary assistant',
        defaultProvider: 'google',
        monthlyBudgetUsd: 30.0,
      );
      final second = await endpoints.project.createProject(
        sessionBuilder,
        name: 'My AI App',
        defaultProvider: 'openai',
      );

      expect(first.id, isNotNull);
      expect(first.slug, 'my-ai-app');
      expect(second.slug, 'my-ai-app-2');

      final projects = await endpoints.project.listProjects(sessionBuilder);
      expect(projects.length, greaterThanOrEqualTo(2));
    });

    test(
      'ingests events, estimates cost, and flags repeated context and waste',
      () async {
        final project = await endpoints.project.createProject(
          sessionBuilder,
          name: 'Telemetry Suite',
          defaultProvider: 'openai',
        );
        final projectId = project.id!;

        // Baseline events with matching promptHash to trigger repeated_context
        for (var i = 0; i < 3; i++) {
          await endpoints.usage.ingestUsageEvent(
            sessionBuilder,
            IngestUsageRequest(
              projectId: projectId,
              sessionKey: 'sess-1',
              provider: 'openai',
              model: 'gpt-4o',
              sourceTool: 'vscode',
              inputTokens: 1200,
              outputTokens: 180,
              contextTokens: 3200,
              promptHash: 'shared-sys-hash',
              promptPreview: 'Iteration $i',
            ),
          );
        }

        final fourth = await endpoints.usage.ingestUsageEvent(
          sessionBuilder,
          IngestUsageRequest(
            projectId: projectId,
            sessionKey: 'sess-1',
            provider: 'openai',
            model: 'gpt-4o',
            sourceTool: 'vscode',
            inputTokens: 8000,
            outputTokens: 600,
            contextTokens: 20000,
            promptHash: 'shared-sys-hash',
            promptPreview: 'Large spike request',
          ),
        );

        expect(fourth.totalTokens, 28600);
        expect(fourth.estimatedCostUsd, greaterThan(0));
        expect(fourth.isSampleData, isFalse);
        expect(fourth.wasteFlags, contains('repeated_context'));
        expect(fourth.wasteFlags, contains('high_context_ratio'));
        expect(fourth.wasteFlags, contains('oversized_prompt'));
        expect(fourth.wasteFlags, contains('usage_spike'));
        expect(fourth.wasteScore, greaterThan(0.5));

        final flagged = await endpoints.usage.listUsageEvents(
          sessionBuilder,
          projectId: projectId,
          onlyFlagged: true,
          limit: 50,
        );
        expect(flagged, isNotEmpty);

        final summary = await endpoints.usage.getDashboardSummary(
          sessionBuilder,
          projectId: projectId,
          days: 14,
        );
        expect(summary.requestCount, 4);
        expect(summary.totalTokens, greaterThan(28600));
        expect(summary.potentialWastePercent, greaterThan(0));
        expect(summary.isSampleData, isFalse);
        expect(
          summary.inputSharePercent +
              summary.outputSharePercent +
              summary.contextSharePercent,
          closeTo(100.0, 0.2),
        );

        final insights = await endpoints.insights.analyzeAndGenerateInsights(
          sessionBuilder,
          projectId: projectId,
        );
        expect(insights, isNotEmpty);
        expect(
          insights.any((i) => i.category == 'repeated_context'),
          isTrue,
        );
      },
    );

    test(
      'seeds and clears sample telemetry without removing live events',
      () async {
        final project = await endpoints.project.createProject(
          sessionBuilder,
          name: 'Live Project',
          defaultProvider: 'google',
        );
        await endpoints.usage.ingestUsageEvent(
          sessionBuilder,
          IngestUsageRequest(
            projectId: project.id!,
            provider: 'google',
            model: 'gemini-2.5-flash',
            sourceTool: 'api',
            inputTokens: 500,
            outputTokens: 300,
            contextTokens: 200,
          ),
        );

        final seededCount = await endpoints.usage.seedSampleData(
          sessionBuilder,
        );
        expect(seededCount, greaterThan(10));

        final deletedSample = await endpoints.usage.clearSampleData(
          sessionBuilder,
        );
        expect(deletedSample, greaterThan(10));

        final remaining = await endpoints.usage.listUsageEvents(
          sessionBuilder,
          projectId: project.id!,
          onlyFlagged: false,
          limit: 50,
        );
        expect(remaining.length, 1);
        expect(remaining.first.isSampleData, isFalse);
      },
    );
  });
}
