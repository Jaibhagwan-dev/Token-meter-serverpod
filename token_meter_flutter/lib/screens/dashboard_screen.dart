// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:token_meter_client/token_meter_client.dart';

import '../client.dart';
import '../theme/token_meter_theme.dart';
import '../widgets/daily_trend_chart.dart';
import '../widgets/ingest_event_dialog.dart';
import '../widgets/insights_panel.dart';
import '../widgets/kpi_row.dart';
import '../widgets/projects_view.dart';
import '../widgets/usage_breakdown_card.dart';
import '../widgets/usage_history_view.dart';

enum _NavTab { overview, projects, usage }

/// Main Token Meter dashboard screen.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  _NavTab _activeTab = _NavTab.overview;
  int? _selectedProjectId;
  int _days = 14;
  DashboardSummary? _summary;
  bool _loading = true;
  bool _analyzing = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    setState(() {
      _loading = true;
      _errorMessage = null;
    });
    try {
      final summary = await client.usage.getDashboardSummary(
        projectId: _selectedProjectId,
        days: _days,
      );
      if (!mounted) return;
      setState(() {
        _summary = summary;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _runAnalysis() async {
    setState(() => _analyzing = true);
    try {
      await client.insights.analyzeAndGenerateInsights(
        projectId: _selectedProjectId,
      );
      await _loadDashboard();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Updated AI optimization insights from telemetry.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Analysis error: $e')));
    } finally {
      if (mounted) {
        setState(() => _analyzing = false);
      }
    }
  }

  Future<void> _ingestEvent(IngestUsageRequest req) async {
    try {
      final created = await client.usage.ingestUsageEvent(req);
      await _loadDashboard();
      if (!mounted) return;
      final flagMsg = created.wasteFlags.isEmpty
          ? 'No waste flags triggered.'
          : 'Flags: ${created.wasteFlags.map(formatWasteFlag).join(', ')}';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Logged ${formatTokens(created.totalTokens)} tokens (${formatUsd(created.estimatedCostUsd)}). $flagMsg',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to log event: $e')));
    }
  }

  Future<void> _createProject({
    required String name,
    String? description,
    required String defaultProvider,
    double? monthlyBudgetUsd,
  }) async {
    try {
      final created = await client.project.createProject(
        name: name,
        description: description,
        defaultProvider: defaultProvider,
        monthlyBudgetUsd: monthlyBudgetUsd,
      );
      _selectedProjectId = created.id;
      await _loadDashboard();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Project creation failed: $e')));
    }
  }

  Future<void> _toggleSampleData(bool hasSample) async {
    try {
      if (hasSample) {
        await client.usage.clearSampleData();
      } else {
        await client.usage.seedSampleData();
      }
      await _loadDashboard();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed: $e')));
    }
  }

  void _openIngestModal() {
    final projects = _summary?.projects.map((p) => p.project).toList() ?? [];
    if (projects.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Create a project first in the Projects tab.'),
        ),
      );
      return;
    }
    showDialog<void>(
      context: context,
      builder: (context) => IngestEventDialog(
        projects: projects,
        initialProjectId: _selectedProjectId,
        onSubmit: _ingestEvent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final summary = _summary;
    final projects = summary?.projects ?? const <ProjectStats>[];
    final projectNamesById = {
      for (final p in projects)
        if (p.project.id != null) p.project.id!: p.project.name,
    };

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1240),
            child: Column(
              children: [
                _TopHeader(
                  summary: summary,
                  selectedProjectId: _selectedProjectId,
                  days: _days,
                  activeTab: _activeTab,
                  onTabChanged: (tab) => setState(() => _activeTab = tab),
                  onProjectChanged: (id) {
                    setState(() => _selectedProjectId = id);
                    _loadDashboard();
                  },
                  onDaysChanged: (days) {
                    setState(() => _days = days);
                    _loadDashboard();
                  },
                  onRefresh: _loadDashboard,
                  onLogEvent: _openIngestModal,
                  onToggleSampleData: summary != null
                      ? () => _toggleSampleData(summary.isSampleData)
                      : null,
                ),
                const Divider(height: 1, color: TokenMeterTheme.borderSubtle),
                Expanded(
                  child: _loading && summary == null
                      ? const Center(child: CircularProgressIndicator())
                      : _errorMessage != null && summary == null
                      ? _ErrorState(
                          message: _errorMessage!,
                          onRetry: _loadDashboard,
                        )
                      : RefreshIndicator(
                          onRefresh: _loadDashboard,
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(20),
                            child: switch (_activeTab) {
                              _NavTab.overview => _OverviewBody(
                                summary: summary!,
                                analyzing: _analyzing,
                                onRunAnalysis: _runAnalysis,
                              ),
                              _NavTab.projects => ProjectsView(
                                projects: summary!.projects,
                                onSelectProject: (id) {
                                  setState(() {
                                    _selectedProjectId = id;
                                    _activeTab = _NavTab.overview;
                                  });
                                  _loadDashboard();
                                },
                                onCreateProject: _createProject,
                              ),
                              _NavTab.usage => UsageHistoryView(
                                events: summary!.recentEvents,
                                modelBreakdown: summary.modelBreakdown,
                                projectNamesById: projectNamesById,
                                activeProjectId: _selectedProjectId,
                                onOpenLogModal: _openIngestModal,
                              ),
                            },
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopHeader extends StatelessWidget {
  final DashboardSummary? summary;
  final int? selectedProjectId;
  final int days;
  final _NavTab activeTab;
  final ValueChanged<_NavTab> onTabChanged;
  final ValueChanged<int?> onProjectChanged;
  final ValueChanged<int> onDaysChanged;
  final VoidCallback onRefresh;
  final VoidCallback onLogEvent;
  final VoidCallback? onToggleSampleData;

  const _TopHeader({
    required this.summary,
    required this.selectedProjectId,
    required this.days,
    required this.activeTab,
    required this.onTabChanged,
    required this.onProjectChanged,
    required this.onDaysChanged,
    required this.onRefresh,
    required this.onLogEvent,
    required this.onToggleSampleData,
  });

  @override
  Widget build(BuildContext context) {
    final projects = summary?.projects.map((p) => p.project).toList() ?? [];
    final isSample = summary?.isSampleData ?? false;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 14,
            runSpacing: 12,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          TokenMeterTheme.accentEmerald,
                          TokenMeterTheme.accentCyan,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.speed_rounded,
                      size: 20,
                      color: TokenMeterTheme.bgCanvas,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'Token Meter',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                              color: TokenMeterTheme.textPrimary,
                            ),
                          ),
                          const SizedBox(width: 10),
                          if (summary != null)
                            InkWell(
                              onTap: onToggleSampleData,
                              borderRadius: BorderRadius.circular(6),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      (isSample
                                              ? TokenMeterTheme.accentAmber
                                              : TokenMeterTheme.accentEmerald)
                                          .withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color:
                                        (isSample
                                                ? TokenMeterTheme.accentAmber
                                                : TokenMeterTheme.accentEmerald)
                                            .withValues(alpha: 0.4),
                                  ),
                                ),
                                child: Text(
                                  isSample
                                      ? 'SAMPLE DATA · CLICK TO CLEAR'
                                      : 'LIVE TELEMETRY · SEED SAMPLE',
                                  style: TokenMeterTheme.mono(
                                    fontSize: 10,
                                    color: isSample
                                        ? TokenMeterTheme.accentAmber
                                        : TokenMeterTheme.accentEmerald,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const Text(
                        'AI Usage Intelligence · Understand consumption. Find waste. Optimize spend.',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: TokenMeterTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  SizedBox(
                    width: 195,
                    child: DropdownButtonFormField<int?>(
                      initialValue:
                          projects.any((p) => p.id == selectedProjectId)
                          ? selectedProjectId
                          : null,
                      isDense: true,
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                      items: [
                        const DropdownMenuItem<int?>(
                          value: null,
                          child: Text('All Projects'),
                        ),
                        ...projects.map(
                          (p) => DropdownMenuItem<int?>(
                            value: p.id,
                            child: Text(
                              p.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                      onChanged: onProjectChanged,
                    ),
                  ),
                  SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 7, label: Text('7d')),
                      ButtonSegment(value: 14, label: Text('14d')),
                      ButtonSegment(value: 30, label: Text('30d')),
                    ],
                    selected: {days},
                    onSelectionChanged: (set) => onDaysChanged(set.first),
                  ),
                  IconButton(
                    tooltip: 'Refresh telemetry',
                    onPressed: onRefresh,
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                  FilledButton.icon(
                    onPressed: onLogEvent,
                    style: FilledButton.styleFrom(
                      backgroundColor: TokenMeterTheme.accentEmerald,
                      foregroundColor: TokenMeterTheme.bgCanvas,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                    ),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Log Usage'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: [
              _TabPill(
                label: 'Overview',
                icon: Icons.dashboard_rounded,
                selected: activeTab == _NavTab.overview,
                onTap: () => onTabChanged(_NavTab.overview),
              ),
              _TabPill(
                label: 'Projects (${projects.length})',
                icon: Icons.folder_copy_outlined,
                selected: activeTab == _NavTab.projects,
                onTap: () => onTabChanged(_NavTab.projects),
              ),
              _TabPill(
                label: 'Usage & Waste (${summary?.requestCount ?? 0})',
                icon: Icons.receipt_long_rounded,
                selected: activeTab == _NavTab.usage,
                onTap: () => onTabChanged(_NavTab.usage),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _TabPill({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? TokenMeterTheme.accentEmerald.withValues(alpha: 0.14)
              : TokenMeterTheme.bgSurface,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(
            color: selected
                ? TokenMeterTheme.accentEmerald
                : TokenMeterTheme.borderSubtle,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: selected
                  ? TokenMeterTheme.accentEmerald
                  : TokenMeterTheme.textSecondary,
            ),
            const SizedBox(width: 7),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: selected
                    ? TokenMeterTheme.textPrimary
                    : TokenMeterTheme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OverviewBody extends StatelessWidget {
  final DashboardSummary summary;
  final bool analyzing;
  final VoidCallback onRunAnalysis;

  const _OverviewBody({
    required this.summary,
    required this.analyzing,
    required this.onRunAnalysis,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        KpiRow(summary: summary),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth >= 900) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 5,
                    child: UsageBreakdownCard(summary: summary),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 7,
                    child: DailyTrendChart(points: summary.dailyTrend),
                  ),
                ],
              );
            }
            return Column(
              children: [
                UsageBreakdownCard(summary: summary),
                const SizedBox(height: 16),
                DailyTrendChart(points: summary.dailyTrend),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        InsightsPanel(
          insights: summary.insights,
          isAnalyzing: analyzing,
          onRunAnalysis: onRunAnalysis,
        ),
      ],
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 480),
          padding: const EdgeInsets.all(22),
          decoration: TokenMeterTheme.cardDecoration(
            borderColor: TokenMeterTheme.accentRose.withValues(alpha: 0.45),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                size: 36,
                color: TokenMeterTheme.accentRose,
              ),
              const SizedBox(height: 12),
              const Text(
                'Unable to reach Serverpod backend',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: TokenMeterTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: TokenMeterTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded, size: 16),
                label: const Text('Retry Connection'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
