import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:token_meter_client/token_meter_client.dart';

import '../theme/token_meter_theme.dart';

/// Interactive daily stacked bar chart for input, output, and context tokens.
class DailyTrendChart extends StatefulWidget {
  final List<DailyUsagePoint> points;

  const DailyTrendChart({super.key, required this.points});

  @override
  State<DailyTrendChart> createState() => _DailyTrendChartState();
}

class _DailyTrendChartState extends State<DailyTrendChart> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final points = widget.points;
    final activeIndex =
        (_selectedIndex != null && _selectedIndex! < points.length)
        ? _selectedIndex!
        : (points.isNotEmpty ? points.length - 1 : null);

    var maxTokens = 1;
    for (final p in points) {
      final sum = p.inputTokens + p.outputTokens + p.contextTokens;
      if (sum > maxTokens) maxTokens = sum;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: TokenMeterTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Daily Consumption Trend',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: TokenMeterTheme.textPrimary,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Tap a day bar to inspect token & spend breakdown',
                    style: TextStyle(
                      fontSize: 12,
                      color: TokenMeterTheme.textMuted,
                    ),
                  ),
                ],
              ),
              if (activeIndex != null)
                _SelectedDayPill(point: points[activeIndex]),
            ],
          ),
          const SizedBox(height: 20),
          if (points.isEmpty)
            const SizedBox(
              height: 150,
              child: Center(
                child: Text(
                  'No usage events in the selected time range.',
                  style: TextStyle(color: TokenMeterTheme.textMuted),
                ),
              ),
            )
          else
            SizedBox(
              height: 168,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(points.length, (index) {
                  final p = points[index];
                  final total =
                      p.inputTokens + p.outputTokens + p.contextTokens;
                  final ratio = total / maxTokens;
                  final isSelected = index == activeIndex;
                  const maxBarHeight = 122.0;
                  final barHeight = math.max(8.0, ratio * maxBarHeight);

                  final ctxHeight = total > 0
                      ? barHeight * (p.contextTokens / total)
                      : 0.0;
                  final outHeight = total > 0
                      ? barHeight * (p.outputTokens / total)
                      : 0.0;
                  final inHeight = math.max(
                    0.0,
                    barHeight - ctxHeight - outHeight,
                  );

                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedIndex = index),
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              width: 24,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                border: isSelected
                                    ? Border.all(
                                        color: TokenMeterTheme.textPrimary,
                                        width: 1.5,
                                      )
                                    : null,
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (ctxHeight > 0)
                                    Container(
                                      height: ctxHeight,
                                      color: TokenMeterTheme.accentAmber,
                                    ),
                                  if (outHeight > 0)
                                    Container(
                                      height: outHeight,
                                      color: TokenMeterTheme.accentEmerald,
                                    ),
                                  if (inHeight > 0)
                                    Container(
                                      height: inHeight,
                                      color: TokenMeterTheme.accentCyan,
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              p.dateLabel,
                              style: TokenMeterTheme.mono(
                                fontSize: 10,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w400,
                                color: isSelected
                                    ? TokenMeterTheme.textPrimary
                                    : TokenMeterTheme.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
        ],
      ),
    );
  }
}

class _SelectedDayPill extends StatelessWidget {
  final DailyUsagePoint point;

  const _SelectedDayPill({required this.point});

  @override
  Widget build(BuildContext context) {
    final total = point.inputTokens + point.outputTokens + point.contextTokens;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: TokenMeterTheme.bgElevated,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: TokenMeterTheme.borderSubtle),
      ),
      child: Text(
        '${point.dateLabel} · ${formatTokens(total)} · ${formatUsd(point.costUsd)} (${point.requests} req)',
        style: TokenMeterTheme.mono(
          fontSize: 11,
          color: TokenMeterTheme.textSecondary,
        ),
      ),
    );
  }
}
