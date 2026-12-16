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

/// Input payload for ingesting an AI usage telemetry event.
abstract class IngestUsageRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IngestUsageRequest._({
    required this.projectId,
    this.sessionKey,
    required this.provider,
    required this.model,
    required this.sourceTool,
    required this.inputTokens,
    required this.outputTokens,
    required this.contextTokens,
    this.promptHash,
    this.promptPreview,
    this.estimatedCostUsd,
  });

  factory IngestUsageRequest({
    required int projectId,
    String? sessionKey,
    required String provider,
    required String model,
    required String sourceTool,
    required int inputTokens,
    required int outputTokens,
    required int contextTokens,
    String? promptHash,
    String? promptPreview,
    double? estimatedCostUsd,
  }) = _IngestUsageRequestImpl;

  factory IngestUsageRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return IngestUsageRequest(
      projectId: jsonSerialization['projectId'] as int,
      sessionKey: jsonSerialization['sessionKey'] as String?,
      provider: jsonSerialization['provider'] as String,
      model: jsonSerialization['model'] as String,
      sourceTool: jsonSerialization['sourceTool'] as String,
      inputTokens: jsonSerialization['inputTokens'] as int,
      outputTokens: jsonSerialization['outputTokens'] as int,
      contextTokens: jsonSerialization['contextTokens'] as int,
      promptHash: jsonSerialization['promptHash'] as String?,
      promptPreview: jsonSerialization['promptPreview'] as String?,
      estimatedCostUsd: (jsonSerialization['estimatedCostUsd'] as num?)
          ?.toDouble(),
    );
  }

  /// Target project ID.
  int projectId;

  /// Optional session identifier.
  String? sessionKey;

  /// AI provider (google, openai, anthropic, etc.).
  String provider;

  /// Model identifier.
  String model;

  /// Originating tool (vscode, cursor, claude_code, api, sdk, manual).
  String sourceTool;

  /// Input prompt tokens.
  int inputTokens;

  /// Output completion tokens.
  int outputTokens;

  /// System prompt + history context tokens.
  int contextTokens;

  /// Optional hash representing the system/context payload for repetition detection.
  String? promptHash;

  /// Optional short description of the prompt/task.
  String? promptPreview;

  /// Optional explicit cost in USD; computed from model pricing when omitted.
  double? estimatedCostUsd;

  /// Returns a shallow copy of this [IngestUsageRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IngestUsageRequest copyWith({
    int? projectId,
    String? sessionKey,
    String? provider,
    String? model,
    String? sourceTool,
    int? inputTokens,
    int? outputTokens,
    int? contextTokens,
    String? promptHash,
    String? promptPreview,
    double? estimatedCostUsd,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IngestUsageRequest',
      'projectId': projectId,
      if (sessionKey != null) 'sessionKey': sessionKey,
      'provider': provider,
      'model': model,
      'sourceTool': sourceTool,
      'inputTokens': inputTokens,
      'outputTokens': outputTokens,
      'contextTokens': contextTokens,
      if (promptHash != null) 'promptHash': promptHash,
      if (promptPreview != null) 'promptPreview': promptPreview,
      if (estimatedCostUsd != null) 'estimatedCostUsd': estimatedCostUsd,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IngestUsageRequest',
      'projectId': projectId,
      if (sessionKey != null) 'sessionKey': sessionKey,
      'provider': provider,
      'model': model,
      'sourceTool': sourceTool,
      'inputTokens': inputTokens,
      'outputTokens': outputTokens,
      'contextTokens': contextTokens,
      if (promptHash != null) 'promptHash': promptHash,
      if (promptPreview != null) 'promptPreview': promptPreview,
      if (estimatedCostUsd != null) 'estimatedCostUsd': estimatedCostUsd,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IngestUsageRequestImpl extends IngestUsageRequest {
  _IngestUsageRequestImpl({
    required int projectId,
    String? sessionKey,
    required String provider,
    required String model,
    required String sourceTool,
    required int inputTokens,
    required int outputTokens,
    required int contextTokens,
    String? promptHash,
    String? promptPreview,
    double? estimatedCostUsd,
  }) : super._(
         projectId: projectId,
         sessionKey: sessionKey,
         provider: provider,
         model: model,
         sourceTool: sourceTool,
         inputTokens: inputTokens,
         outputTokens: outputTokens,
         contextTokens: contextTokens,
         promptHash: promptHash,
         promptPreview: promptPreview,
         estimatedCostUsd: estimatedCostUsd,
       );

  /// Returns a shallow copy of this [IngestUsageRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IngestUsageRequest copyWith({
    int? projectId,
    Object? sessionKey = _Undefined,
    String? provider,
    String? model,
    String? sourceTool,
    int? inputTokens,
    int? outputTokens,
    int? contextTokens,
    Object? promptHash = _Undefined,
    Object? promptPreview = _Undefined,
    Object? estimatedCostUsd = _Undefined,
  }) {
    return IngestUsageRequest(
      projectId: projectId ?? this.projectId,
      sessionKey: sessionKey is String? ? sessionKey : this.sessionKey,
      provider: provider ?? this.provider,
      model: model ?? this.model,
      sourceTool: sourceTool ?? this.sourceTool,
      inputTokens: inputTokens ?? this.inputTokens,
      outputTokens: outputTokens ?? this.outputTokens,
      contextTokens: contextTokens ?? this.contextTokens,
      promptHash: promptHash is String? ? promptHash : this.promptHash,
      promptPreview: promptPreview is String?
          ? promptPreview
          : this.promptPreview,
      estimatedCostUsd: estimatedCostUsd is double?
          ? estimatedCostUsd
          : this.estimatedCostUsd,
    );
  }
}
