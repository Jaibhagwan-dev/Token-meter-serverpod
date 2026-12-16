/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:token_meter_client/src/protocol/optimization_insight.dart'
    as _i4ehzrr8;
import 'package:token_meter_client/src/protocol/project.dart' as _igypumhg;
import 'package:token_meter_client/src/protocol/usage_event.dart' as _i3zxhshq;
import 'daily_usage_point.dart' as _ie5fgk23;
import 'dashboard_summary.dart' as _ijes90i9;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'ingest_usage_request.dart' as _ivtv8ivt;
import 'model_usage_stats.dart' as _ip6nlkik;
import 'optimization_insight.dart' as _ih5zc27y;
import 'project.dart' as _ifiazq2p;
import 'project_stats.dart' as _iuh704pd;
import 'usage_event.dart' as _ir8bqq8i;
export 'daily_usage_point.dart';
export 'dashboard_summary.dart';
export 'greetings/greeting.dart';
export 'ingest_usage_request.dart';
export 'model_usage_stats.dart';
export 'optimization_insight.dart';
export 'project.dart';
export 'project_stats.dart';
export 'usage_event.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ie5fgk23.DailyUsagePoint>,
          _isc.getType<_ijes90i9.DashboardSummary>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ivtv8ivt.IngestUsageRequest>,
          _isc.getType<_ip6nlkik.ModelUsageStats>,
          _isc.getType<_ih5zc27y.OptimizationInsight>,
          _isc.getType<_ifiazq2p.Project>,
          _isc.getType<_iuh704pd.ProjectStats>,
          _isc.getType<_ir8bqq8i.UsageEvent>,
          _isc.getType<_ie5fgk23.DailyUsagePoint?>,
          _isc.getType<_ijes90i9.DashboardSummary?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ivtv8ivt.IngestUsageRequest?>,
          _isc.getType<_ip6nlkik.ModelUsageStats?>,
          _isc.getType<_ih5zc27y.OptimizationInsight?>,
          _isc.getType<_ifiazq2p.Project?>,
          _isc.getType<_iuh704pd.ProjectStats?>,
          _isc.getType<_ir8bqq8i.UsageEvent?>,
          _isc.getType<List<_iuh704pd.ProjectStats>>,
          _isc.getType<List<_ie5fgk23.DailyUsagePoint>>,
          _isc.getType<List<_ip6nlkik.ModelUsageStats>>,
          _isc.getType<List<_ir8bqq8i.UsageEvent>>,
          _isc.getType<List<_ih5zc27y.OptimizationInsight>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_i4ehzrr8.OptimizationInsight>>,
          _isc.getType<List<_igypumhg.Project>>,
          _isc.getType<List<_i3zxhshq.UsageEvent>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'DailyUsagePoint',
          'DashboardSummary',
          'Greeting',
          'IngestUsageRequest',
          'ModelUsageStats',
          'OptimizationInsight',
          'Project',
          'ProjectStats',
          'UsageEvent',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ie5fgk23.DailyUsagePoint) {
      return _ie5fgk23.DailyUsagePoint.fromJson(data) as T;
    }
    if (t == _ijes90i9.DashboardSummary) {
      return _ijes90i9.DashboardSummary.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ivtv8ivt.IngestUsageRequest) {
      return _ivtv8ivt.IngestUsageRequest.fromJson(data) as T;
    }
    if (t == _ip6nlkik.ModelUsageStats) {
      return _ip6nlkik.ModelUsageStats.fromJson(data) as T;
    }
    if (t == _ih5zc27y.OptimizationInsight) {
      return _ih5zc27y.OptimizationInsight.fromJson(data) as T;
    }
    if (t == _ifiazq2p.Project) {
      return _ifiazq2p.Project.fromJson(data) as T;
    }
    if (t == _iuh704pd.ProjectStats) {
      return _iuh704pd.ProjectStats.fromJson(data) as T;
    }
    if (t == _ir8bqq8i.UsageEvent) {
      return _ir8bqq8i.UsageEvent.fromJson(data) as T;
    }
    if (t == _isc.getType<_ie5fgk23.DailyUsagePoint?>()) {
      return (data != null ? _ie5fgk23.DailyUsagePoint.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ijes90i9.DashboardSummary?>()) {
      return (data != null ? _ijes90i9.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivtv8ivt.IngestUsageRequest?>()) {
      return (data != null ? _ivtv8ivt.IngestUsageRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ip6nlkik.ModelUsageStats?>()) {
      return (data != null ? _ip6nlkik.ModelUsageStats.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ih5zc27y.OptimizationInsight?>()) {
      return (data != null
              ? _ih5zc27y.OptimizationInsight.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ifiazq2p.Project?>()) {
      return (data != null ? _ifiazq2p.Project.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuh704pd.ProjectStats?>()) {
      return (data != null ? _iuh704pd.ProjectStats.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir8bqq8i.UsageEvent?>()) {
      return (data != null ? _ir8bqq8i.UsageEvent.fromJson(data) : null) as T;
    }
    if (t == List<_iuh704pd.ProjectStats>) {
      return (data as List)
              .map((e) => deserialize<_iuh704pd.ProjectStats>(e))
              .toList()
          as T;
    }
    if (t == List<_ie5fgk23.DailyUsagePoint>) {
      return (data as List)
              .map((e) => deserialize<_ie5fgk23.DailyUsagePoint>(e))
              .toList()
          as T;
    }
    if (t == List<_ip6nlkik.ModelUsageStats>) {
      return (data as List)
              .map((e) => deserialize<_ip6nlkik.ModelUsageStats>(e))
              .toList()
          as T;
    }
    if (t == List<_ir8bqq8i.UsageEvent>) {
      return (data as List)
              .map((e) => deserialize<_ir8bqq8i.UsageEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_ih5zc27y.OptimizationInsight>) {
      return (data as List)
              .map((e) => deserialize<_ih5zc27y.OptimizationInsight>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i4ehzrr8.OptimizationInsight>) {
      return (data as List)
              .map((e) => deserialize<_i4ehzrr8.OptimizationInsight>(e))
              .toList()
          as T;
    }
    if (t == List<_igypumhg.Project>) {
      return (data as List)
              .map((e) => deserialize<_igypumhg.Project>(e))
              .toList()
          as T;
    }
    if (t == List<_i3zxhshq.UsageEvent>) {
      return (data as List)
              .map((e) => deserialize<_i3zxhshq.UsageEvent>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ie5fgk23.DailyUsagePoint => 'DailyUsagePoint',
      _ijes90i9.DashboardSummary => 'DashboardSummary',
      _izw8z7ou.Greeting => 'Greeting',
      _ivtv8ivt.IngestUsageRequest => 'IngestUsageRequest',
      _ip6nlkik.ModelUsageStats => 'ModelUsageStats',
      _ih5zc27y.OptimizationInsight => 'OptimizationInsight',
      _ifiazq2p.Project => 'Project',
      _iuh704pd.ProjectStats => 'ProjectStats',
      _ir8bqq8i.UsageEvent => 'UsageEvent',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('token_meter.', '');
    }

    switch (data) {
      case _ie5fgk23.DailyUsagePoint():
        return 'DailyUsagePoint';
      case _ijes90i9.DashboardSummary():
        return 'DashboardSummary';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ivtv8ivt.IngestUsageRequest():
        return 'IngestUsageRequest';
      case _ip6nlkik.ModelUsageStats():
        return 'ModelUsageStats';
      case _ih5zc27y.OptimizationInsight():
        return 'OptimizationInsight';
      case _ifiazq2p.Project():
        return 'Project';
      case _iuh704pd.ProjectStats():
        return 'ProjectStats';
      case _ir8bqq8i.UsageEvent():
        return 'UsageEvent';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'DailyUsagePoint') {
      return deserialize<_ie5fgk23.DailyUsagePoint>(data['data']);
    }
    if (dataClassName == 'DashboardSummary') {
      return deserialize<_ijes90i9.DashboardSummary>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'IngestUsageRequest') {
      return deserialize<_ivtv8ivt.IngestUsageRequest>(data['data']);
    }
    if (dataClassName == 'ModelUsageStats') {
      return deserialize<_ip6nlkik.ModelUsageStats>(data['data']);
    }
    if (dataClassName == 'OptimizationInsight') {
      return deserialize<_ih5zc27y.OptimizationInsight>(data['data']);
    }
    if (dataClassName == 'Project') {
      return deserialize<_ifiazq2p.Project>(data['data']);
    }
    if (dataClassName == 'ProjectStats') {
      return deserialize<_iuh704pd.ProjectStats>(data['data']);
    }
    if (dataClassName == 'UsageEvent') {
      return deserialize<_ir8bqq8i.UsageEvent>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('token_meter', this);
    _iacc.Protocol().registerHostProtocol('token_meter', this);
  }

  @override
  String getModuleName() => 'token_meter';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
