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
import 'project.dart' as _ifiazq2p;

/// Aggregated token and waste metrics for a single project.
abstract class ProjectStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProjectStats._({
    required this.project,
    required this.totalTokens,
    required this.estimatedSpendUsd,
    required this.requestCount,
    required this.wastePercent,
    required this.flaggedEventsCount,
  });

  factory ProjectStats({
    required _ifiazq2p.Project project,
    required int totalTokens,
    required double estimatedSpendUsd,
    required int requestCount,
    required double wastePercent,
    required int flaggedEventsCount,
  }) = _ProjectStatsImpl;

  factory ProjectStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProjectStats(
      project: _i0zyfaui.Protocol().deserialize<_ifiazq2p.Project>(
        jsonSerialization['project'],
      ),
      totalTokens: jsonSerialization['totalTokens'] as int,
      estimatedSpendUsd: (jsonSerialization['estimatedSpendUsd'] as num)
          .toDouble(),
      requestCount: jsonSerialization['requestCount'] as int,
      wastePercent: (jsonSerialization['wastePercent'] as num).toDouble(),
      flaggedEventsCount: jsonSerialization['flaggedEventsCount'] as int,
    );
  }

  _ifiazq2p.Project project;

  int totalTokens;

  double estimatedSpendUsd;

  int requestCount;

  double wastePercent;

  int flaggedEventsCount;

  /// Returns a shallow copy of this [ProjectStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProjectStats copyWith({
    _ifiazq2p.Project? project,
    int? totalTokens,
    double? estimatedSpendUsd,
    int? requestCount,
    double? wastePercent,
    int? flaggedEventsCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProjectStats',
      'project': project.toJson(),
      'totalTokens': totalTokens,
      'estimatedSpendUsd': estimatedSpendUsd,
      'requestCount': requestCount,
      'wastePercent': wastePercent,
      'flaggedEventsCount': flaggedEventsCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProjectStats',
      'project': project.toJsonForProtocol(),
      'totalTokens': totalTokens,
      'estimatedSpendUsd': estimatedSpendUsd,
      'requestCount': requestCount,
      'wastePercent': wastePercent,
      'flaggedEventsCount': flaggedEventsCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProjectStatsImpl extends ProjectStats {
  _ProjectStatsImpl({
    required _ifiazq2p.Project project,
    required int totalTokens,
    required double estimatedSpendUsd,
    required int requestCount,
    required double wastePercent,
    required int flaggedEventsCount,
  }) : super._(
         project: project,
         totalTokens: totalTokens,
         estimatedSpendUsd: estimatedSpendUsd,
         requestCount: requestCount,
         wastePercent: wastePercent,
         flaggedEventsCount: flaggedEventsCount,
       );

  /// Returns a shallow copy of this [ProjectStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProjectStats copyWith({
    _ifiazq2p.Project? project,
    int? totalTokens,
    double? estimatedSpendUsd,
    int? requestCount,
    double? wastePercent,
    int? flaggedEventsCount,
  }) {
    return ProjectStats(
      project: project ?? this.project.copyWith(),
      totalTokens: totalTokens ?? this.totalTokens,
      estimatedSpendUsd: estimatedSpendUsd ?? this.estimatedSpendUsd,
      requestCount: requestCount ?? this.requestCount,
      wastePercent: wastePercent ?? this.wastePercent,
      flaggedEventsCount: flaggedEventsCount ?? this.flaggedEventsCount,
    );
  }
}
