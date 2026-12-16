// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:token_meter_client/token_meter_client.dart';

import '../theme/token_meter_theme.dart';

/// Visualizes token split across Input, Output, and Context/History.
class UsageBreakdownCard extends StatelessWidget {
  final DashboardSummary summary;

  const UsageBreakdownCard({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    final segments = [
      _Segment(
        label: 'Input tokens',
        percent: summary.inputSharePercent,
        tokens: summary.totalInputTokens,
        color: TokenMeterTheme.accentCyan,
        hint: 'User prompts & task instructions',
      ),
      _Segment(
        label: 'Output tokens',
        percent: summary.outputSharePercent,
        tokens: summary.totalOutputTokens,
        color: TokenMeterTheme.accentEmerald,
        hint: 'Generated responses & code',
      ),
      _Segment(
        label: 'Context / history',
        percent: summary.contextSharePercent,
        tokens: summary.totalContextTokens,
        color: TokenMeterTheme.accentAmber,
        hint: 'System prompts, files & thread history',
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: TokenMeterTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Usage Breakdown',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: TokenMeterTheme.textPrimary,
                ),
              ),
              Text(
                'Where tokens are going',
                style: TextStyle(
                  fontSize: 12,
                  color: TokenMeterTheme.textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              height: 14,
              child: summary.totalTokens == 0
                  ? Container(color: TokenMeterTheme.bgElevated)
                  : Row(
                      children: segments
                          .where((s) => s.percent > 0)
                          .map(
                            (s) => Expanded(
                              flex: (s.percent * 10).round().clamp(1, 1000),
                              child: Container(color: s.color),
                            ),
                          )
                          .toList(),
                    ),
            ),
          ),
          const SizedBox(height: 18),
          ...segments.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: s.color,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.label,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: TokenMeterTheme.textPrimary,
                          ),
                        ),
                        Text(
                          s.hint,
                          style: const TextStyle(
                            fontSize: 11,
                            color: TokenMeterTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${s.percent.toStringAsFixed(1)}%',
                        style: TokenMeterTheme.mono(
                          fontSize: 14,
                          color: s.color,
                        ),
                      ),
                      Text(
                        formatTokens(s.tokens),
                        style: TokenMeterTheme.mono(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: TokenMeterTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Segment {
  final String label;
  final double percent;
  final int tokens;
  final Color color;
  final String hint;

  const _Segment({
    required this.label,
    required this.percent,
    required this.tokens,
    required this.color,
    required this.hint,
  });
}
