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

/// An actionable token optimization insight generated from telemetry patterns.
abstract class OptimizationInsight
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OptimizationInsight._({
    this.id,
    this.projectId,
    required this.title,
    required this.summary,
    required this.recommendation,
    required this.category,
    required this.severity,
    required this.estimatedSavingsTokens,
    required this.estimatedSavingsUsd,
    required this.source,
    required this.isSampleData,
    required this.createdAt,
  });

  factory OptimizationInsight({
    int? id,
    int? projectId,
    required String title,
    required String summary,
    required String recommendation,
    required String category,
    required String severity,
    required int estimatedSavingsTokens,
    required double estimatedSavingsUsd,
    required String source,
    required bool isSampleData,
    required DateTime createdAt,
  }) = _OptimizationInsightImpl;

  factory OptimizationInsight.fromJson(Map<String, dynamic> jsonSerialization) {
    return OptimizationInsight(
      id: jsonSerialization['id'] as int?,
      projectId: jsonSerialization['projectId'] as int?,
      title: jsonSerialization['title'] as String,
      summary: jsonSerialization['summary'] as String,
      recommendation: jsonSerialization['recommendation'] as String,
      category: jsonSerialization['category'] as String,
      severity: jsonSerialization['severity'] as String,
      estimatedSavingsTokens:
          jsonSerialization['estimatedSavingsTokens'] as int,
      estimatedSavingsUsd: (jsonSerialization['estimatedSavingsUsd'] as num)
          .toDouble(),
      source: jsonSerialization['source'] as String,
      isSampleData: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSampleData'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Optional project ID if this insight applies to a specific project.
  int? projectId;

  /// Concise title for the optimization finding.
  String title;

  /// Explanation of the detected consumption or waste pattern.
  String summary;

  /// Concrete engineering action to reduce token waste or cost.
  String recommendation;

  /// Category (repeated_context, context_bloat, model_rightsizing, spike_alert).
  String category;

  /// Severity level (high, medium, low).
  String severity;

  /// Estimated monthly or window token savings if addressed.
  int estimatedSavingsTokens;

  /// Estimated cost savings in USD if addressed.
  double estimatedSavingsUsd;

  /// Analyzer source: gemini or heuristic.
  String source;

  /// True when generated over sample telemetry.
  bool isSampleData;

  /// Timestamp when the insight was generated.
  DateTime createdAt;

  /// Returns a shallow copy of this [OptimizationInsight]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OptimizationInsight copyWith({
    int? id,
    int? projectId,
    String? title,
    String? summary,
    String? recommendation,
    String? category,
    String? severity,
    int? estimatedSavingsTokens,
    double? estimatedSavingsUsd,
    String? source,
    bool? isSampleData,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OptimizationInsight',
      if (id != null) 'id': id,
      if (projectId != null) 'projectId': projectId,
      'title': title,
      'summary': summary,
      'recommendation': recommendation,
      'category': category,
      'severity': severity,
      'estimatedSavingsTokens': estimatedSavingsTokens,
      'estimatedSavingsUsd': estimatedSavingsUsd,
      'source': source,
      'isSampleData': isSampleData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OptimizationInsight',
      if (id != null) 'id': id,
      if (projectId != null) 'projectId': projectId,
      'title': title,
      'summary': summary,
      'recommendation': recommendation,
      'category': category,
      'severity': severity,
      'estimatedSavingsTokens': estimatedSavingsTokens,
      'estimatedSavingsUsd': estimatedSavingsUsd,
      'source': source,
      'isSampleData': isSampleData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OptimizationInsightImpl extends OptimizationInsight {
  _OptimizationInsightImpl({
    int? id,
    int? projectId,
    required String title,
    required String summary,
    required String recommendation,
    required String category,
    required String severity,
    required int estimatedSavingsTokens,
    required double estimatedSavingsUsd,
    required String source,
    required bool isSampleData,
    required DateTime createdAt,
  }) : super._(
         id: id,
         projectId: projectId,
         title: title,
         summary: summary,
         recommendation: recommendation,
         category: category,
         severity: severity,
         estimatedSavingsTokens: estimatedSavingsTokens,
         estimatedSavingsUsd: estimatedSavingsUsd,
         source: source,
         isSampleData: isSampleData,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [OptimizationInsight]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OptimizationInsight copyWith({
    Object? id = _Undefined,
    Object? projectId = _Undefined,
    String? title,
    String? summary,
    String? recommendation,
    String? category,
    String? severity,
    int? estimatedSavingsTokens,
    double? estimatedSavingsUsd,
    String? source,
    bool? isSampleData,
    DateTime? createdAt,
  }) {
    return OptimizationInsight(
      id: id is int? ? id : this.id,
      projectId: projectId is int? ? projectId : this.projectId,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      recommendation: recommendation ?? this.recommendation,
      category: category ?? this.category,
      severity: severity ?? this.severity,
      estimatedSavingsTokens:
          estimatedSavingsTokens ?? this.estimatedSavingsTokens,
      estimatedSavingsUsd: estimatedSavingsUsd ?? this.estimatedSavingsUsd,
      source: source ?? this.source,
      isSampleData: isSampleData ?? this.isSampleData,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
