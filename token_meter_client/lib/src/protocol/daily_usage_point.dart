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

/// Daily aggregated token breakdown point for trend charts.
abstract class DailyUsagePoint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DailyUsagePoint._({
    required this.dateLabel,
    required this.inputTokens,
    required this.outputTokens,
    required this.contextTokens,
    required this.costUsd,
    required this.requests,
  });

  factory DailyUsagePoint({
    required String dateLabel,
    required int inputTokens,
    required int outputTokens,
    required int contextTokens,
    required double costUsd,
    required int requests,
  }) = _DailyUsagePointImpl;

  factory DailyUsagePoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return DailyUsagePoint(
      dateLabel: jsonSerialization['dateLabel'] as String,
      inputTokens: jsonSerialization['inputTokens'] as int,
      outputTokens: jsonSerialization['outputTokens'] as int,
      contextTokens: jsonSerialization['contextTokens'] as int,
      costUsd: (jsonSerialization['costUsd'] as num).toDouble(),
      requests: jsonSerialization['requests'] as int,
    );
  }

  String dateLabel;

  int inputTokens;

  int outputTokens;

  int contextTokens;

  double costUsd;

  int requests;

  /// Returns a shallow copy of this [DailyUsagePoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DailyUsagePoint copyWith({
    String? dateLabel,
    int? inputTokens,
    int? outputTokens,
    int? contextTokens,
    double? costUsd,
    int? requests,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DailyUsagePoint',
      'dateLabel': dateLabel,
      'inputTokens': inputTokens,
      'outputTokens': outputTokens,
      'contextTokens': contextTokens,
      'costUsd': costUsd,
      'requests': requests,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DailyUsagePoint',
      'dateLabel': dateLabel,
      'inputTokens': inputTokens,
      'outputTokens': outputTokens,
      'contextTokens': contextTokens,
      'costUsd': costUsd,
      'requests': requests,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DailyUsagePointImpl extends DailyUsagePoint {
  _DailyUsagePointImpl({
    required String dateLabel,
    required int inputTokens,
    required int outputTokens,
    required int contextTokens,
    required double costUsd,
    required int requests,
  }) : super._(
         dateLabel: dateLabel,
         inputTokens: inputTokens,
         outputTokens: outputTokens,
         contextTokens: contextTokens,
         costUsd: costUsd,
         requests: requests,
       );

  /// Returns a shallow copy of this [DailyUsagePoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DailyUsagePoint copyWith({
    String? dateLabel,
    int? inputTokens,
    int? outputTokens,
    int? contextTokens,
    double? costUsd,
    int? requests,
  }) {
    return DailyUsagePoint(
      dateLabel: dateLabel ?? this.dateLabel,
      inputTokens: inputTokens ?? this.inputTokens,
      outputTokens: outputTokens ?? this.outputTokens,
      contextTokens: contextTokens ?? this.contextTokens,
      costUsd: costUsd ?? this.costUsd,
      requests: requests ?? this.requests,
    );
  }
}
