// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:token_meter_client/token_meter_client.dart';

import '../theme/token_meter_theme.dart';

/// Usage event log, model cost breakdown, waste filter, and API ingestion guide.
class UsageHistoryView extends StatefulWidget {
  final List<UsageEvent> events;
  final List<ModelUsageStats> modelBreakdown;
  final Map<int, String> projectNamesById;
  final int? activeProjectId;
  final VoidCallback onOpenLogModal;

  const UsageHistoryView({
    super.key,
    required this.events,
    required this.modelBreakdown,
    required this.projectNamesById,
    required this.activeProjectId,
    required this.onOpenLogModal,
  });

  @override
  State<UsageHistoryView> createState() => _UsageHistoryViewState();
}

class _UsageHistoryViewState extends State<UsageHistoryView> {
  bool _onlyFlagged = false;
  bool _showApiSnippet = false;

  @override
  Widget build(BuildContext context) {
    final filtered = _onlyFlagged
        ? widget.events.where((e) => e.wasteFlags.isNotEmpty).toList()
        : widget.events;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ModelBreakdownCard(models: widget.modelBreakdown),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: TokenMeterTheme.cardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 10,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Telemetry Event Stream & Waste Flags',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: TokenMeterTheme.textPrimary,
                        ),
                      ),
                      Text(
                        'Inspect individual AI calls, context overhead, and triggered waste rules',
                        style: TextStyle(
                          fontSize: 12,
                          color: TokenMeterTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilterChip(
                        selected: _onlyFlagged,
                        label: const Text('Flagged Waste Only'),
                        onSelected: (v) => setState(() => _onlyFlagged = v),
                        selectedColor: TokenMeterTheme.accentAmber.withValues(
                          alpha: 0.2,
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: () =>
                            setState(() => _showApiSnippet = !_showApiSnippet),
                        icon: const Icon(Icons.code_rounded, size: 16),
                        label: Text(
                          _showApiSnippet
                              ? 'Hide API Snippet'
                              : 'Ingest via API',
                        ),
                      ),
                      FilledButton.icon(
                        onPressed: widget.onOpenLogModal,
                        style: FilledButton.styleFrom(
                          backgroundColor: TokenMeterTheme.accentEmerald,
                          foregroundColor: TokenMeterTheme.bgCanvas,
                        ),
                        icon: const Icon(Icons.add_rounded, size: 16),
                        label: const Text('Log Event'),
                      ),
                    ],
                  ),
                ],
              ),
              if (_showApiSnippet) ...[
                const SizedBox(height: 14),
                _CurlSnippetBox(projectId: widget.activeProjectId ?? 1),
              ],
              const SizedBox(height: 16),
              if (filtered.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Center(
                    child: Text(
                      'No matching usage events.',
                      style: TextStyle(color: TokenMeterTheme.textMuted),
                    ),
                  ),
                )
              else
                Column(
                  children: filtered
                      .map(
                        (e) => _EventRow(
                          event: e,
                          projectName:
                              widget.projectNamesById[e.projectId] ??
                              'Project #${e.projectId}',
                        ),
                      )
                      .toList(),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ModelBreakdownCard extends StatelessWidget {
  final List<ModelUsageStats> models;

  const _ModelBreakdownCard({required this.models});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: TokenMeterTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Model & Provider Breakdown',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: TokenMeterTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          if (models.isEmpty)
            const Text(
              'No model telemetry yet.',
              style: TextStyle(color: TokenMeterTheme.textMuted),
            )
          else
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: models
                  .map(
                    (m) => Container(
                      width: 225,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: TokenMeterTheme.bgElevated,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: TokenMeterTheme.borderSubtle),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            m.model,
                            style: TokenMeterTheme.mono(
                              fontSize: 13,
                              color: TokenMeterTheme.textPrimary,
                            ),
                          ),
                          Text(
                            '${m.provider.toUpperCase()} · ${m.requests} req',
                            style: const TextStyle(
                              fontSize: 11,
                              color: TokenMeterTheme.textMuted,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                formatTokens(m.totalTokens),
                                style: TokenMeterTheme.mono(
                                  fontSize: 13,
                                  color: TokenMeterTheme.accentCyan,
                                ),
                              ),
                              Text(
                                formatUsd(m.costUsd),
                                style: TokenMeterTheme.mono(
                                  fontSize: 13,
                                  color: TokenMeterTheme.accentEmerald,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }
}

class _EventRow extends StatelessWidget {
  final UsageEvent event;
  final String projectName;

  const _EventRow({required this.event, required this.projectName});

  @override
  Widget build(BuildContext context) {
    final hasFlags = event.wasteFlags.isNotEmpty;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: TokenMeterTheme.bgElevated,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: hasFlags
              ? TokenMeterTheme.accentAmber.withValues(alpha: 0.45)
              : TokenMeterTheme.borderSubtle,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 6,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    event.model,
                    style: TokenMeterTheme.mono(
                      fontSize: 13,
                      color: TokenMeterTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '· $projectName · ${event.sourceTool}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: TokenMeterTheme.textSecondary,
                    ),
                  ),
                ],
              ),
              Text(
                '${formatTokens(event.totalTokens)} tok · ${formatUsd(event.estimatedCostUsd)}',
                style: TokenMeterTheme.mono(
                  fontSize: 12.5,
                  color: TokenMeterTheme.accentEmerald,
                ),
              ),
            ],
          ),
          if (event.promptPreview != null &&
              event.promptPreview!.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              event.promptPreview!,
              style: const TextStyle(
                fontSize: 12.5,
                color: TokenMeterTheme.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'in ${formatTokens(event.inputTokens)} | out ${formatTokens(event.outputTokens)} | ctx ${formatTokens(event.contextTokens)}',
                style: TokenMeterTheme.mono(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: TokenMeterTheme.textMuted,
                ),
              ),
              if (event.isSampleData)
                _TinyChip(
                  label: 'SAMPLE',
                  color: TokenMeterTheme.textMuted,
                ),
              ...event.wasteFlags.map(
                (flag) => _TinyChip(
                  label: formatWasteFlag(flag),
                  color: TokenMeterTheme.accentAmber,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TinyChip extends StatelessWidget {
  final String label;
  final Color color;

  const _TinyChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: TokenMeterTheme.mono(
          fontSize: 10,
          color: color,
        ),
      ),
    );
  }
}

class _CurlSnippetBox extends StatelessWidget {
  final int projectId;

  const _CurlSnippetBox({required this.projectId});

  @override
  Widget build(BuildContext context) {
    final snippet = '''
curl -X POST http://localhost:8080/usage/ingestUsageEvent \\
  -H "Content-Type: application/json" \\
  -d '{"request":{"projectId":$projectId,"provider":"google","model":"gemini-2.5-pro","sourceTool":"vscode","inputTokens":1800,"outputTokens":420,"contextTokens":6400,"promptHash":"sys_prompt_v1","promptPreview":"Refactor endpoint handler"}}' ''';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: TokenMeterTheme.bgCanvas,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: TokenMeterTheme.borderSubtle),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SelectableText(
              snippet.trim(),
              style: TokenMeterTheme.mono(
                fontSize: 11.5,
                fontWeight: FontWeight.w400,
                color: TokenMeterTheme.accentCyan,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Copy cURL command',
            icon: const Icon(Icons.copy_rounded, size: 16),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: snippet.trim()));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Copied Serverpod ingestion cURL snippet'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
