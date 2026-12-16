import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'gemini_insights_service.dart';
import 'usage_analyzer.dart';

/// Seeds illustrative sample developer telemetry so Token Meter demonstrates
/// real analytics, waste detection, and optimization insights out of the box.
class SampleDataSeeder {
  /// Ensures sample projects and telemetry exist when the database is empty.
  static Future<void> seedIfEmpty(Session session) async {
    final existingCount = await Project.db.count(session);
    if (existingCount > 0) return;
    await seedSampleTelemetry(session);
  }

  /// Inserts a curated set of 3 developer projects and 21 telemetry events.
  static Future<void> seedSampleTelemetry(Session session) async {
    final now = DateTime.now().toUtc();

    final existingProjects = await Project.db.find(session);
    final bySlug = {for (final p in existingProjects) p.slug: p};

    Future<Project> ensureProject({
      required String name,
      required String slug,
      required String description,
      required String defaultProvider,
      required double monthlyBudgetUsd,
    }) async {
      final found = bySlug[slug];
      if (found != null) return found;
      return Project.db.insertRow(
        session,
        Project(
          name: name,
          slug: slug,
          description: description,
          defaultProvider: defaultProvider,
          monthlyBudgetUsd: monthlyBudgetUsd,
          createdAt: now.subtract(const Duration(days: 10)),
          updatedAt: now,
        ),
      );
    }

    final coreProject = await ensureProject(
      name: 'Token Meter Core',
      slug: 'token-meter-core',
      description: 'Serverpod backend & Flutter telemetry dashboard',
      defaultProvider: 'google',
      monthlyBudgetUsd: 25.0,
    );

    final docsProject = await ensureProject(
      name: 'AI Docs Assistant',
      slug: 'ai-docs-assistant',
      description: 'RAG search and markdown summarization assistant',
      defaultProvider: 'openai',
      monthlyBudgetUsd: 40.0,
    );

    final agentProject = await ensureProject(
      name: 'Codegen Agent CLI',
      slug: 'codegen-agent-cli',
      description: 'Multi-file refactoring workflow using coding tools',
      defaultProvider: 'anthropic',
      monthlyBudgetUsd: 60.0,
    );

    final specs = <_SampleSpec>[
      // Token Meter Core (Gemini + Antigravity/VS Code)
      _SampleSpec(
        projectId: coreProject.id!,
        daysAgo: 6,
        provider: 'google',
        model: 'gemini-2.5-flash',
        sourceTool: 'vscode',
        inputTokens: 1850,
        outputTokens: 640,
        contextTokens: 2100,
        promptHash: 'sys_core_v1',
        promptPreview: 'Generate Serverpod model YAML schemas',
      ),
      _SampleSpec(
        projectId: coreProject.id!,
        daysAgo: 5,
        provider: 'google',
        model: 'gemini-2.5-pro',
        sourceTool: 'antigravity',
        inputTokens: 2400,
        outputTokens: 1450,
        contextTokens: 5800,
        promptHash: 'sys_core_v1',
        promptPreview: 'Design usage analyzer & waste scoring',
      ),
      _SampleSpec(
        projectId: coreProject.id!,
        daysAgo: 4,
        provider: 'google',
        model: 'gemini-2.5-pro',
        sourceTool: 'antigravity',
        inputTokens: 1100,
        outputTokens: 160,
        contextTokens: 2400,
        promptHash: 'sys_core_v1',
        promptPreview: 'Quick rename of endpoint method',
      ),
      _SampleSpec(
        projectId: coreProject.id!,
        daysAgo: 3,
        provider: 'google',
        model: 'gemini-2.5-flash',
        sourceTool: 'vscode',
        inputTokens: 2100,
        outputTokens: 980,
        contextTokens: 3200,
        promptHash: 'sys_core_v1',
        promptPreview: 'Build Flutter KPI cards & chart widgets',
      ),
      _SampleSpec(
        projectId: coreProject.id!,
        daysAgo: 2,
        provider: 'google',
        model: 'gemini-2.5-pro',
        sourceTool: 'antigravity',
        inputTokens: 3100,
        outputTokens: 1200,
        contextTokens: 11400,
        promptHash: 'sys_core_v1',
        promptPreview: 'Debug migration & client serialization',
      ),
      _SampleSpec(
        projectId: coreProject.id!,
        daysAgo: 1,
        provider: 'google',
        model: 'gemini-2.5-flash',
        sourceTool: 'sdk',
        inputTokens: 1400,
        outputTokens: 520,
        contextTokens: 900,
        promptHash: 'insights_eval_v1',
        promptPreview: 'Generate optimization recommendations',
      ),
      _SampleSpec(
        projectId: coreProject.id!,
        daysAgo: 0,
        provider: 'google',
        model: 'gemini-2.5-pro',
        sourceTool: 'vscode',
        inputTokens: 1950,
        outputTokens: 890,
        contextTokens: 6900,
        promptHash: 'sys_core_v1',
        promptPreview: 'Add responsive layout to dashboard',
      ),

      // AI Docs Assistant (OpenAI)
      _SampleSpec(
        projectId: docsProject.id!,
        daysAgo: 6,
        provider: 'openai',
        model: 'gpt-4o-mini',
        sourceTool: 'api',
        inputTokens: 3200,
        outputTokens: 780,
        contextTokens: 1800,
        promptHash: 'rag_prompt_v2',
        promptPreview: 'Summarize changelog section',
      ),
      _SampleSpec(
        projectId: docsProject.id!,
        daysAgo: 5,
        provider: 'openai',
        model: 'gpt-4o',
        sourceTool: 'api',
        inputTokens: 2900,
        outputTokens: 610,
        contextTokens: 6200,
        promptHash: 'rag_prompt_v2',
        promptPreview: 'Answer API auth question with RAG chunks',
      ),
      _SampleSpec(
        projectId: docsProject.id!,
        daysAgo: 4,
        provider: 'openai',
        model: 'gpt-4o',
        sourceTool: 'api',
        inputTokens: 850,
        outputTokens: 110,
        contextTokens: 1900,
        promptHash: 'rag_prompt_v2',
        promptPreview: 'Classify doc intent tag',
      ),
      _SampleSpec(
        projectId: docsProject.id!,
        daysAgo: 3,
        provider: 'openai',
        model: 'gpt-4o',
        sourceTool: 'api',
        inputTokens: 6400,
        outputTokens: 1120,
        contextTokens: 22500,
        promptHash: 'rag_prompt_v2',
        promptPreview: 'Full docs index stuffed in system prompt',
      ),
      _SampleSpec(
        projectId: docsProject.id!,
        daysAgo: 2,
        provider: 'openai',
        model: 'gpt-4o-mini',
        sourceTool: 'api',
        inputTokens: 2800,
        outputTokens: 920,
        contextTokens: 1600,
        promptHash: 'rag_summary_v1',
        promptPreview: 'Extract headings & keywords',
      ),
      _SampleSpec(
        projectId: docsProject.id!,
        daysAgo: 1,
        provider: 'openai',
        model: 'gpt-4o',
        sourceTool: 'api',
        inputTokens: 3100,
        outputTokens: 750,
        contextTokens: 12400,
        promptHash: 'rag_prompt_v2',
        promptPreview: 'Multi-turn support chat synthesis',
      ),
      _SampleSpec(
        projectId: docsProject.id!,
        daysAgo: 0,
        provider: 'openai',
        model: 'gpt-4o-mini',
        sourceTool: 'api',
        inputTokens: 1700,
        outputTokens: 480,
        contextTokens: 1100,
        promptHash: 'rag_summary_v1',
        promptPreview: 'Generate release FAQ bullet points',
      ),

      // Codegen Agent CLI (Anthropic)
      _SampleSpec(
        projectId: agentProject.id!,
        daysAgo: 5,
        provider: 'anthropic',
        model: 'claude-3-5-haiku',
        sourceTool: 'claude_code',
        inputTokens: 2200,
        outputTokens: 670,
        contextTokens: 2400,
        promptHash: 'agent_loop_v3',
        promptPreview: 'Scan repository structure',
      ),
      _SampleSpec(
        projectId: agentProject.id!,
        daysAgo: 4,
        provider: 'anthropic',
        model: 'claude-sonnet-4',
        sourceTool: 'cursor',
        inputTokens: 4100,
        outputTokens: 1850,
        contextTokens: 8900,
        promptHash: 'agent_loop_v3',
        promptPreview: 'Refactor billing service module',
      ),
      _SampleSpec(
        projectId: agentProject.id!,
        daysAgo: 3,
        provider: 'anthropic',
        model: 'claude-sonnet-4',
        sourceTool: 'cursor',
        inputTokens: 4500,
        outputTokens: 1320,
        contextTokens: 14600,
        promptHash: 'agent_loop_v3',
        promptPreview: 'Repeated full-repo context in agent loop',
      ),
      _SampleSpec(
        projectId: agentProject.id!,
        daysAgo: 2,
        provider: 'anthropic',
        model: 'claude-sonnet-4',
        sourceTool: 'claude_code',
        inputTokens: 9800,
        outputTokens: 2100,
        contextTokens: 31500,
        promptHash: 'agent_loop_v3',
        promptPreview: 'Oversized lockfile + build output leaked in context',
      ),
      _SampleSpec(
        projectId: agentProject.id!,
        daysAgo: 1,
        provider: 'anthropic',
        model: 'claude-3-5-haiku',
        sourceTool: 'claude_code',
        inputTokens: 1900,
        outputTokens: 540,
        contextTokens: 1500,
        promptHash: 'lint_fix_v1',
        promptPreview: 'Fix analyzer warnings across endpoints',
      ),
      _SampleSpec(
        projectId: agentProject.id!,
        daysAgo: 0,
        provider: 'anthropic',
        model: 'claude-sonnet-4',
        sourceTool: 'cursor',
        inputTokens: 1200,
        outputTokens: 140,
        contextTokens: 2100,
        promptHash: 'agent_loop_v3',
        promptPreview: 'Format single Dart utility file',
      ),
    ];

    final historyByProject = <int, List<UsageEvent>>{};
    final allInserted = <UsageEvent>[];

    for (var i = 0; i < specs.length; i++) {
      final spec = specs[i];
      final prior = historyByProject.putIfAbsent(spec.projectId, () => []);
      final req = IngestUsageRequest(
        projectId: spec.projectId,
        sessionKey: 'sample-session-${spec.projectId}-${spec.daysAgo}',
        provider: spec.provider,
        model: spec.model,
        sourceTool: spec.sourceTool,
        inputTokens: spec.inputTokens,
        outputTokens: spec.outputTokens,
        contextTokens: spec.contextTokens,
        promptHash: spec.promptHash,
        promptPreview: spec.promptPreview,
      );
      final eval = UsageAnalyzer.evaluateWaste(
        request: req,
        recentProjectEvents: prior,
      );
      final cost = UsageAnalyzer.estimateCostUsd(
        model: spec.model,
        inputTokens: spec.inputTokens,
        outputTokens: spec.outputTokens,
        contextTokens: spec.contextTokens,
      );
      final event = await UsageEvent.db.insertRow(
        session,
        UsageEvent(
          projectId: spec.projectId,
          sessionKey: req.sessionKey,
          provider: spec.provider,
          model: spec.model,
          sourceTool: spec.sourceTool,
          inputTokens: spec.inputTokens,
          outputTokens: spec.outputTokens,
          contextTokens: spec.contextTokens,
          totalTokens:
              spec.inputTokens + spec.outputTokens + spec.contextTokens,
          estimatedCostUsd: cost,
          promptHash: spec.promptHash,
          promptPreview: spec.promptPreview,
          wasteScore: eval.wasteScore,
          wasteFlags: eval.wasteFlags,
          isSampleData: true,
          createdAt: now.subtract(
            Duration(days: spec.daysAgo, hours: (i * 3) % 12),
          ),
        ),
      );
      prior.add(event);
      allInserted.add(event);
    }

    final initialInsights = GeminiInsightsService.generateHeuristicInsights(
      projectId: null,
      events: allInserted,
      isSample: true,
    );
    for (final insight in initialInsights) {
      await OptimizationInsight.db.insertRow(session, insight);
    }
  }
}

class _SampleSpec {
  final int projectId;
  final int daysAgo;
  final String provider;
  final String model;
  final String sourceTool;
  final int inputTokens;
  final int outputTokens;
  final int contextTokens;
  final String promptHash;
  final String promptPreview;

  const _SampleSpec({
    required this.projectId,
    required this.daysAgo,
    required this.provider,
    required this.model,
    required this.sourceTool,
    required this.inputTokens,
    required this.outputTokens,
    required this.contextTokens,
    required this.promptHash,
    required this.promptPreview,
  });
}
