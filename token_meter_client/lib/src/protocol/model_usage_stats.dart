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

/// Aggregated usage metrics grouped by provider and model.
abstract class ModelUsageStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ModelUsageStats._({
    required this.provider,
    required this.model,
    required this.totalTokens,
    required this.costUsd,
    required this.requests,
    required this.avgWasteScore,
  });

  factory ModelUsageStats({
    required String provider,
    required String model,
    required int totalTokens,
    required double costUsd,
    required int requests,
    required double avgWasteScore,
  }) = _ModelUsageStatsImpl;

  factory ModelUsageStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModelUsageStats(
      provider: jsonSerialization['provider'] as String,
      model: jsonSerialization['model'] as String,
      totalTokens: jsonSerialization['totalTokens'] as int,
      costUsd: (jsonSerialization['costUsd'] as num).toDouble(),
      requests: jsonSerialization['requests'] as int,
      avgWasteScore: (jsonSerialization['avgWasteScore'] as num).toDouble(),
    );
  }

  String provider;

  String model;

  int totalTokens;

  double costUsd;

  int requests;

  double avgWasteScore;

  /// Returns a shallow copy of this [ModelUsageStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ModelUsageStats copyWith({
    String? provider,
    String? model,
    int? totalTokens,
    double? costUsd,
    int? requests,
    double? avgWasteScore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModelUsageStats',
      'provider': provider,
      'model': model,
      'totalTokens': totalTokens,
      'costUsd': costUsd,
      'requests': requests,
      'avgWasteScore': avgWasteScore,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModelUsageStats',
      'provider': provider,
      'model': model,
      'totalTokens': totalTokens,
      'costUsd': costUsd,
      'requests': requests,
      'avgWasteScore': avgWasteScore,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ModelUsageStatsImpl extends ModelUsageStats {
  _ModelUsageStatsImpl({
    required String provider,
    required String model,
    required int totalTokens,
    required double costUsd,
    required int requests,
    required double avgWasteScore,
  }) : super._(
         provider: provider,
         model: model,
         totalTokens: totalTokens,
         costUsd: costUsd,
         requests: requests,
         avgWasteScore: avgWasteScore,
       );

  /// Returns a shallow copy of this [ModelUsageStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ModelUsageStats copyWith({
    String? provider,
    String? model,
    int? totalTokens,
    double? costUsd,
    int? requests,
    double? avgWasteScore,
  }) {
    return ModelUsageStats(
      provider: provider ?? this.provider,
      model: model ?? this.model,
      totalTokens: totalTokens ?? this.totalTokens,
      costUsd: costUsd ?? this.costUsd,
      requests: requests ?? this.requests,
      avgWasteScore: avgWasteScore ?? this.avgWasteScore,
    );
  }
}
