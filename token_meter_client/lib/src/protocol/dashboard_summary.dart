/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:token_meter_client/src/protocol/protocol.dart' as _i0zyfaui;
import 'daily_usage_point.dart' as _ie5fgk23;
import 'model_usage_stats.dart' as _ip6nlkik;
import 'optimization_insight.dart' as _ih5zc27y;
import 'project_stats.dart' as _iuh704pd;
import 'usage_event.dart' as _ir8bqq8i;

/// Aggregated dashboard response powering the Token Meter overview.
abstract class DashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSummary._({
    required this.totalTokens,
    required this.totalInputTokens,
    required this.totalOutputTokens,
    required this.totalContextTokens,
    required this.estimatedSpendUsd,
    required this.requestCount,
    required this.flaggedRequestCount,
    required this.potentialWastePercent,
    required this.potentialSavingsUsd,
    required this.inputSharePercent,
    required this.outputSharePercent,
    required this.contextSharePercent,
    required this.isSampleData,
    required this.projects,
    required this.dailyTrend,
    required this.modelBreakdown,
    required this.recentEvents,
    required this.insights,
  });

  factory DashboardSummary({
    required int totalTokens,
    required int totalInputTokens,
    required int totalOutputTokens,
    required int totalContextTokens,
    required double estimatedSpendUsd,
    required int requestCount,
    required int flaggedRequestCount,
    required double potentialWastePercent,
    required double potentialSavingsUsd,
    required double inputSharePercent,
    required double outputSharePercent,
    required double contextSharePercent,
    required bool isSampleData,
    required List<_iuh704pd.ProjectStats> projects,
    required List<_ie5fgk23.DailyUsagePoint> dailyTrend,
    required List<_ip6nlkik.ModelUsageStats> modelBreakdown,
    required List<_ir8bqq8i.UsageEvent> recentEvents,
    required List<_ih5zc27y.OptimizationInsight> insights,
  }) = _DashboardSummaryImpl;

  factory DashboardSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSummary(
      totalTokens: jsonSerialization['totalTokens'] as int,
      totalInputTokens: jsonSerialization['totalInputTokens'] as int,
      totalOutputTokens: jsonSerialization['totalOutputTokens'] as int,
      totalContextTokens: jsonSerialization['totalContextTokens'] as int,
      estimatedSpendUsd: (jsonSerialization['estimatedSpendUsd'] as num)
          .toDouble(),
      requestCount: jsonSerialization['requestCount'] as int,
      flaggedRequestCount: jsonSerialization['flaggedRequestCount'] as int,
      potentialWastePercent: (jsonSerialization['potentialWastePercent'] as num)
          .toDouble(),
      potentialSavingsUsd: (jsonSerialization['potentialSavingsUsd'] as num)
          .toDouble(),
      inputSharePercent: (jsonSerialization['inputSharePercent'] as num)
          .toDouble(),
      outputSharePercent: (jsonSerialization['outputSharePercent'] as num)
          .toDouble(),
      contextSharePercent: (jsonSerialization['contextSharePercent'] as num)
          .toDouble(),
      isSampleData: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSampleData'],
      ),
      projects: _i0zyfaui.Protocol().deserialize<List<_iuh704pd.ProjectStats>>(
        jsonSerialization['projects'],
      ),
      dailyTrend: _i0zyfaui.Protocol()
          .deserialize<List<_ie5fgk23.DailyUsagePoint>>(
            jsonSerialization['dailyTrend'],
          ),
      modelBreakdown: _i0zyfaui.Protocol()
          .deserialize<List<_ip6nlkik.ModelUsageStats>>(
            jsonSerialization['modelBreakdown'],
          ),
      recentEvents: _i0zyfaui.Protocol()
          .deserialize<List<_ir8bqq8i.UsageEvent>>(
            jsonSerialization['recentEvents'],
          ),
      insights: _i0zyfaui.Protocol()
          .deserialize<List<_ih5zc27y.OptimizationInsight>>(
            jsonSerialization['insights'],
          ),
    );
  }

  int totalTokens;

  int totalInputTokens;

  int totalOutputTokens;

  int totalContextTokens;

  double estimatedSpendUsd;

  int requestCount;

  int flaggedRequestCount;

  double potentialWastePercent;

  double potentialSavingsUsd;

  double inputSharePercent;

  double outputSharePercent;

  double contextSharePercent;

  bool isSampleData;

  List<_iuh704pd.ProjectStats> projects;

  List<_ie5fgk23.DailyUsagePoint> dailyTrend;

  List<_ip6nlkik.ModelUsageStats> modelBreakdown;

  List<_ir8bqq8i.UsageEvent> recentEvents;

  List<_ih5zc27y.OptimizationInsight> insights;

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSummary copyWith({
    int? totalTokens,
    int? totalInputTokens,
    int? totalOutputTokens,
    int? totalContextTokens,
    double? estimatedSpendUsd,
    int? requestCount,
    int? flaggedRequestCount,
    double? potentialWastePercent,
    double? potentialSavingsUsd,
    double? inputSharePercent,
    double? outputSharePercent,
    double? contextSharePercent,
    bool? isSampleData,
    List<_iuh704pd.ProjectStats>? projects,
    List<_ie5fgk23.DailyUsagePoint>? dailyTrend,
    List<_ip6nlkik.ModelUsageStats>? modelBreakdown,
    List<_ir8bqq8i.UsageEvent>? recentEvents,
    List<_ih5zc27y.OptimizationInsight>? insights,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSummary',
      'totalTokens': totalTokens,
      'totalInputTokens': totalInputTokens,
      'totalOutputTokens': totalOutputTokens,
      'totalContextTokens': totalContextTokens,
      'estimatedSpendUsd': estimatedSpendUsd,
      'requestCount': requestCount,
      'flaggedRequestCount': flaggedRequestCount,
      'potentialWastePercent': potentialWastePercent,
      'potentialSavingsUsd': potentialSavingsUsd,
      'inputSharePercent': inputSharePercent,
      'outputSharePercent': outputSharePercent,
      'contextSharePercent': contextSharePercent,
      'isSampleData': isSampleData,
      'projects': projects.toJson(valueToJson: (v) => v.toJson()),
      'dailyTrend': dailyTrend.toJson(valueToJson: (v) => v.toJson()),
      'modelBreakdown': modelBreakdown.toJson(valueToJson: (v) => v.toJson()),
      'recentEvents': recentEvents.toJson(valueToJson: (v) => v.toJson()),
      'insights': insights.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSummary',
      'totalTokens': totalTokens,
      'totalInputTokens': totalInputTokens,
      'totalOutputTokens': totalOutputTokens,
      'totalContextTokens': totalContextTokens,
      'estimatedSpendUsd': estimatedSpendUsd,
      'requestCount': requestCount,
      'flaggedRequestCount': flaggedRequestCount,
      'potentialWastePercent': potentialWastePercent,
      'potentialSavingsUsd': potentialSavingsUsd,
      'inputSharePercent': inputSharePercent,
      'outputSharePercent': outputSharePercent,
      'contextSharePercent': contextSharePercent,
      'isSampleData': isSampleData,
      'projects': projects.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'dailyTrend': dailyTrend.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'modelBreakdown': modelBreakdown.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentEvents': recentEvents.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'insights': insights.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DashboardSummaryImpl extends DashboardSummary {
  _DashboardSummaryImpl({
    required int totalTokens,
    required int totalInputTokens,
    required int totalOutputTokens,
    required int totalContextTokens,
    required double estimatedSpendUsd,
    required int requestCount,
    required int flaggedRequestCount,
    required double potentialWastePercent,
    required double potentialSavingsUsd,
    required double inputSharePercent,
    required double outputSharePercent,
    required double contextSharePercent,
    required bool isSampleData,
    required List<_iuh704pd.ProjectStats> projects,
    required List<_ie5fgk23.DailyUsagePoint> dailyTrend,
    required List<_ip6nlkik.ModelUsageStats> modelBreakdown,
    required List<_ir8bqq8i.UsageEvent> recentEvents,
    required List<_ih5zc27y.OptimizationInsight> insights,
  }) : super._(
         totalTokens: totalTokens,
         totalInputTokens: totalInputTokens,
         totalOutputTokens: totalOutputTokens,
         totalContextTokens: totalContextTokens,
         estimatedSpendUsd: estimatedSpendUsd,
         requestCount: requestCount,
         flaggedRequestCount: flaggedRequestCount,
         potentialWastePercent: potentialWastePercent,
         potentialSavingsUsd: potentialSavingsUsd,
         inputSharePercent: inputSharePercent,
         outputSharePercent: outputSharePercent,
         contextSharePercent: contextSharePercent,
         isSampleData: isSampleData,
         projects: projects,
         dailyTrend: dailyTrend,
         modelBreakdown: modelBreakdown,
         recentEvents: recentEvents,
         insights: insights,
       );

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSummary copyWith({
    int? totalTokens,
    int? totalInputTokens,
    int? totalOutputTokens,
    int? totalContextTokens,
    double? estimatedSpendUsd,
    int? requestCount,
    int? flaggedRequestCount,
    double? potentialWastePercent,
    double? potentialSavingsUsd,
    double? inputSharePercent,
    double? outputSharePercent,
    double? contextSharePercent,
    bool? isSampleData,
    List<_iuh704pd.ProjectStats>? projects,
    List<_ie5fgk23.DailyUsagePoint>? dailyTrend,
    List<_ip6nlkik.ModelUsageStats>? modelBreakdown,
    List<_ir8bqq8i.UsageEvent>? recentEvents,
    List<_ih5zc27y.OptimizationInsight>? insights,
  }) {
    return DashboardSummary(
      totalTokens: totalTokens ?? this.totalTokens,
      totalInputTokens: totalInputTokens ?? this.totalInputTokens,
      totalOutputTokens: totalOutputTokens ?? this.totalOutputTokens,
      totalContextTokens: totalContextTokens ?? this.totalContextTokens,
      estimatedSpendUsd: estimatedSpendUsd ?? this.estimatedSpendUsd,
      requestCount: requestCount ?? this.requestCount,
      flaggedRequestCount: flaggedRequestCount ?? this.flaggedRequestCount,
      potentialWastePercent:
          potentialWastePercent ?? this.potentialWastePercent,
      potentialSavingsUsd: potentialSavingsUsd ?? this.potentialSavingsUsd,
      inputSharePercent: inputSharePercent ?? this.inputSharePercent,
      outputSharePercent: outputSharePercent ?? this.outputSharePercent,
      contextSharePercent: contextSharePercent ?? this.contextSharePercent,
      isSampleData: isSampleData ?? this.isSampleData,
      projects: projects ?? this.projects.map((e0) => e0.copyWith()).toList(),
      dailyTrend:
          dailyTrend ?? this.dailyTrend.map((e0) => e0.copyWith()).toList(),
      modelBreakdown:
          modelBreakdown ??
          this.modelBreakdown.map((e0) => e0.copyWith()).toList(),
      recentEvents:
          recentEvents ?? this.recentEvents.map((e0) => e0.copyWith()).toList(),
      insights: insights ?? this.insights.map((e0) => e0.copyWith()).toList(),
    );
  }
}
