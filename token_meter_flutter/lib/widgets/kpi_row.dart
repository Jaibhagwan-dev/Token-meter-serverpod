// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:token_meter_client/token_meter_client.dart';

import '../theme/token_meter_theme.dart';

/// Four headline KPI cards matching the Token Meter overview spec.
class KpiRow extends StatelessWidget {
  final DashboardSummary summary;

  const KpiRow({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    final cards = [
      _KpiCardData(
        label: 'Total Tokens',
        value: formatTokens(summary.totalTokens),
        subtitle:
            '${formatTokens(summary.totalInputTokens)} in · ${formatTokens(summary.totalOutputTokens)} out',
        icon: Icons.bolt_rounded,
        accent: TokenMeterTheme.accentCyan,
      ),
      _KpiCardData(
        label: 'Estimated Spend',
        value: formatUsd(summary.estimatedSpendUsd),
        subtitle: summary.requestCount > 0
            ? '${formatUsd(summary.estimatedSpendUsd / summary.requestCount)} avg / request'
            : 'No requests yet',
        icon: Icons.attach_money_rounded,
        accent: TokenMeterTheme.accentEmerald,
      ),
      _KpiCardData(
        label: 'Requests',
        value: '${summary.requestCount}',
        subtitle: '${summary.flaggedRequestCount} flagged for waste',
        icon: Icons.sync_alt_rounded,
        accent: TokenMeterTheme.accentViolet,
      ),
      _KpiCardData(
        label: 'Potential Waste',
        value: '${summary.potentialWastePercent.toStringAsFixed(1)}%',
        subtitle: 'Est. ${formatUsd(summary.potentialSavingsUsd)} recoverable',
        icon: Icons.warning_amber_rounded,
        accent: summary.potentialWastePercent >= 15
            ? TokenMeterTheme.accentAmber
            : TokenMeterTheme.accentEmerald,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 960
            ? 4
            : width >= 560
            ? 2
            : 1;
        const spacing = 14.0;
        final itemWidth = (width - spacing * (columns - 1)) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: cards
              .map(
                (card) => SizedBox(
                  width: itemWidth,
                  child: _KpiCard(data: card),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _KpiCardData {
  final String label;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color accent;

  const _KpiCardData({
    required this.label,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.accent,
  });
}

class _KpiCard extends StatelessWidget {
  final _KpiCardData data;

  const _KpiCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: TokenMeterTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                data.label,
                style: const TextStyle(
                  color: TokenMeterTheme.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: data.accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(data.icon, size: 16, color: data.accent),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            data.value,
            style: TokenMeterTheme.mono(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: TokenMeterTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            data.subtitle,
            style: const TextStyle(
              color: TokenMeterTheme.textMuted,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
