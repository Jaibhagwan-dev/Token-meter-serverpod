// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:token_meter_client/token_meter_client.dart';

import '../theme/token_meter_theme.dart';

/// Project-wise analytics cards plus a modal to create new tracked projects.
class ProjectsView extends StatelessWidget {
  final List<ProjectStats> projects;
  final ValueChanged<int> onSelectProject;
  final Future<void> Function({
    required String name,
    String? description,
    required String defaultProvider,
    double? monthlyBudgetUsd,
  })
  onCreateProject;

  const ProjectsView({
    super.key,
    required this.projects,
    required this.onSelectProject,
    required this.onCreateProject,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Project-Wise Consumption',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: TokenMeterTheme.textPrimary,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Compare spend, token volume, and waste rate across codebases',
                  style: TextStyle(
                    fontSize: 13,
                    color: TokenMeterTheme.textMuted,
                  ),
                ),
              ],
            ),
            FilledButton.icon(
              onPressed: () => _openCreateDialog(context),
              style: FilledButton.styleFrom(
                backgroundColor: TokenMeterTheme.accentEmerald,
                foregroundColor: TokenMeterTheme.bgCanvas,
              ),
              icon: const Icon(Icons.add_rounded, size: 18),
              label: const Text('New Project'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (projects.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: TokenMeterTheme.cardDecoration(),
            child: const Center(
              child: Text(
                'No projects yet. Create your first project to begin tracking tokens.',
                style: TextStyle(color: TokenMeterTheme.textMuted),
              ),
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final cols = width >= 920
                  ? 3
                  : width >= 580
                  ? 2
                  : 1;
              const spacing = 14.0;
              final cardWidth = (width - spacing * (cols - 1)) / cols;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: projects
                    .map(
                      (stat) => SizedBox(
                        width: cardWidth,
                        child: _ProjectCard(
                          stat: stat,
                          onInspect: () => onSelectProject(stat.project.id!),
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
      ],
    );
  }

  Future<void> _openCreateDialog(BuildContext context) async {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final budgetCtrl = TextEditingController(text: '30');
    var provider = 'google';

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setLocalState) => AlertDialog(
          title: const Text('Create Tracked Project'),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Project Name',
                    hintText: 'e.g. Support Agent API',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Description (optional)',
                    hintText: 'What AI workloads run here?',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: provider,
                        decoration: const InputDecoration(
                          labelText: 'Default Provider',
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'google',
                            child: Text('Google Gemini'),
                          ),
                          DropdownMenuItem(
                            value: 'openai',
                            child: Text('OpenAI'),
                          ),
                          DropdownMenuItem(
                            value: 'anthropic',
                            child: Text('Anthropic'),
                          ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setLocalState(() => provider = val);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: budgetCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Monthly Budget (USD)',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (nameCtrl.text.trim().isEmpty) return;
                Navigator.of(context).pop(true);
              },
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );

    if (confirmed == true && nameCtrl.text.trim().isNotEmpty) {
      await onCreateProject(
        name: nameCtrl.text.trim(),
        description: descCtrl.text.trim().isEmpty ? null : descCtrl.text.trim(),
        defaultProvider: provider,
        monthlyBudgetUsd: double.tryParse(budgetCtrl.text.trim()),
      );
    }
  }
}

class _ProjectCard extends StatelessWidget {
  final ProjectStats stat;
  final VoidCallback onInspect;

  const _ProjectCard({required this.stat, required this.onInspect});

  @override
  Widget build(BuildContext context) {
    final project = stat.project;
    final budget = project.monthlyBudgetUsd;
    final budgetRatio = (budget != null && budget > 0)
        ? (stat.estimatedSpendUsd / budget).clamp(0.0, 1.0)
        : null;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: TokenMeterTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  project.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: TokenMeterTheme.textPrimary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: TokenMeterTheme.bgElevated,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: TokenMeterTheme.borderSubtle),
                ),
                child: Text(
                  project.defaultProvider.toUpperCase(),
                  style: TokenMeterTheme.mono(
                    fontSize: 10,
                    color: TokenMeterTheme.accentCyan,
                  ),
                ),
              ),
            ],
          ),
          if (project.description != null &&
              project.description!.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              project.description!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                color: TokenMeterTheme.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _MiniStat(
                label: 'Tokens',
                value: formatTokens(stat.totalTokens),
              ),
              _MiniStat(
                label: 'Spend',
                value: formatUsd(stat.estimatedSpendUsd),
              ),
              _MiniStat(
                label: 'Waste',
                value: '${stat.wastePercent.toStringAsFixed(1)}%',
                color: stat.wastePercent >= 15
                    ? TokenMeterTheme.accentAmber
                    : TokenMeterTheme.accentEmerald,
              ),
            ],
          ),
          if (budgetRatio != null) ...[
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Budget utilization',
                  style: TextStyle(
                    fontSize: 11,
                    color: TokenMeterTheme.textMuted,
                  ),
                ),
                Text(
                  '${formatUsd(stat.estimatedSpendUsd)} / ${formatUsd(budget!)}',
                  style: TokenMeterTheme.mono(
                    fontSize: 11,
                    color: TokenMeterTheme.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: budgetRatio,
                minHeight: 6,
                backgroundColor: TokenMeterTheme.bgElevated,
                color: budgetRatio > 0.85
                    ? TokenMeterTheme.accentRose
                    : TokenMeterTheme.accentEmerald,
              ),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${stat.requestCount} requests · ${stat.flaggedEventsCount} flagged',
                style: const TextStyle(
                  fontSize: 12,
                  color: TokenMeterTheme.textMuted,
                ),
              ),
              TextButton(
                onPressed: onInspect,
                child: const Text('Inspect →'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MiniStat({
    required this.label,
    required this.value,
    this.color = TokenMeterTheme.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: TokenMeterTheme.textMuted,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TokenMeterTheme.mono(fontSize: 15, color: color),
        ),
      ],
    );
  }
}
