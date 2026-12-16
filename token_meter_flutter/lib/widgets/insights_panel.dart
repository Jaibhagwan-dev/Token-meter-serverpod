// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:token_meter_client/token_meter_client.dart';

import '../theme/token_meter_theme.dart';

/// Displays AI-generated or heuristic optimization insights with an action to
/// re-run analysis on demand.
class InsightsPanel extends StatelessWidget {
  final List<OptimizationInsight> insights;
  final bool isAnalyzing;
  final VoidCallback onRunAnalysis;

  const InsightsPanel({
    super.key,
    required this.insights,
    required this.isAnalyzing,
    required this.onRunAnalysis,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: TokenMeterTheme.accentViolet.withValues(
                        alpha: 0.16,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.auto_awesome_rounded,
                      size: 16,
                      color: TokenMeterTheme.accentViolet,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Optimization Insights',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: TokenMeterTheme.textPrimary,
                        ),
                      ),
                      Text(
                        'Powered by Google Gemini with telemetry heuristic fallback',
                        style: TextStyle(
                          fontSize: 12,
                          color: TokenMeterTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              FilledButton.icon(
                onPressed: isAnalyzing ? null : onRunAnalysis,
                style: FilledButton.styleFrom(
                  backgroundColor: TokenMeterTheme.accentViolet,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                ),
                icon: isAnalyzing
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.psychology_rounded, size: 16),
                label: Text(
                  isAnalyzing ? 'Analyzing...' : 'Refresh Insights',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (insights.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 18),
              child: Text(
                'No optimization insights yet. Click "Refresh Insights" after logging usage events.',
                style: TextStyle(color: TokenMeterTheme.textMuted),
              ),
            )
          else
            Column(
              children: insights
                  .map((insight) => _InsightTile(insight: insight))
                  .toList(),
            ),
        ],
      ),
    );
  }
}

class _InsightTile extends StatelessWidget {
  final OptimizationInsight insight;

  const _InsightTile({required this.insight});

  @override
  Widget build(BuildContext context) {
    final severityColor = switch (insight.severity) {
      'high' => TokenMeterTheme.accentRose,
      'medium' => TokenMeterTheme.accentAmber,
      _ => TokenMeterTheme.accentEmerald,
    };

    final isGemini = insight.source == 'gemini';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: TokenMeterTheme.bgElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: TokenMeterTheme.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _Badge(
                label: insight.severity.toUpperCase(),
                color: severityColor,
              ),
              _Badge(
                label: isGemini ? 'GEMINI AI' : 'HEURISTIC',
                color: isGemini
                    ? TokenMeterTheme.accentViolet
                    : TokenMeterTheme.accentCyan,
              ),
              if (insight.estimatedSavingsTokens > 0)
                _Badge(
                  label:
                      'Save ~${formatTokens(insight.estimatedSavingsTokens)} (${formatUsd(insight.estimatedSavingsUsd)})',
                  color: TokenMeterTheme.accentEmerald,
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            insight.title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: TokenMeterTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            insight.summary,
            style: const TextStyle(
              fontSize: 13,
              color: TokenMeterTheme.textSecondary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.tips_and_updates_outlined,
                size: 15,
                color: TokenMeterTheme.accentEmerald,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  insight.recommendation,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: TokenMeterTheme.textPrimary,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;

  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: TokenMeterTheme.mono(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
