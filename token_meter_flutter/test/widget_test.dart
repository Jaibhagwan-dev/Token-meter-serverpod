// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:token_meter/theme/token_meter_theme.dart';
import 'package:token_meter/widgets/insights_panel.dart';
import 'package:token_meter/widgets/kpi_row.dart';
import 'package:token_meter/widgets/usage_breakdown_card.dart';
import 'package:token_meter_client/token_meter_client.dart';

void main() {
  test('formatting helpers format tokens and USD values accurately', () {
    expect(formatTokens(850), '850');
    expect(formatTokens(42600), '42.6K');
    expect(formatTokens(1280000), '1.28M');
    expect(formatUsd(0), r'$0.00');
    expect(formatUsd(0.0042), r'$0.0042');
    expect(formatUsd(12.84), r'$12.84');
  });

  testWidgets('KPI row, breakdown card, and insights panel render metrics', (
    tester,
  ) async {
    final now = DateTime.utc(2026, 12, 16);
    final summary = DashboardSummary(
      totalTokens: 1280000,
      totalInputTokens: 832000,
      totalOutputTokens: 307200,
      totalContextTokens: 140800,
      estimatedSpendUsd: 12.84,
      requestCount: 846,
      flaggedRequestCount: 42,
      potentialWastePercent: 18.4,
      potentialSavingsUsd: 2.36,
      inputSharePercent: 65.0,
      outputSharePercent: 24.0,
      contextSharePercent: 11.0,
      isSampleData: true,
      projects: const [],
      dailyTrend: const [],
      modelBreakdown: const [],
      recentEvents: const [],
      insights: [
        OptimizationInsight(
          title: 'Repeated context across requests',
          summary: 'Same context prefix sent repeatedly.',
          recommendation: 'Enable prompt caching.',
          category: 'repeated_context',
          severity: 'high',
          estimatedSavingsTokens: 120000,
          estimatedSavingsUsd: 1.45,
          source: 'heuristic',
          isSampleData: true,
          createdAt: now,
        ),
      ],
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark(),
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                KpiRow(summary: summary),
                UsageBreakdownCard(summary: summary),
                InsightsPanel(
                  insights: summary.insights,
                  isAnalyzing: false,
                  onRunAnalysis: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.text('1.28M'), findsOneWidget);
    expect(find.text(r'$12.84'), findsOneWidget);
    expect(find.text('846'), findsOneWidget);
    expect(find.text('18.4%'), findsOneWidget);
    expect(find.text('65.0%'), findsOneWidget);
    expect(find.text('24.0%'), findsOneWidget);
    expect(find.text('11.0%'), findsOneWidget);
    expect(find.text('Repeated context across requests'), findsOneWidget);
  });
}
