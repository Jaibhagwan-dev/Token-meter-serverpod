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
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:token_meter_server/src/generated/optimization_insight.dart'
    as _ijo4wud9;
import 'package:token_meter_server/src/generated/project.dart' as _irur90td;
import 'package:token_meter_server/src/generated/usage_event.dart' as _idyzlc9u;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ie5fgk23.DailyUsagePoint>,
          _is.getType<_ijes90i9.DashboardSummary>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ivtv8ivt.IngestUsageRequest>,
          _is.getType<_ip6nlkik.ModelUsageStats>,
          _is.getType<_ih5zc27y.OptimizationInsight>,
          _is.getType<_ifiazq2p.Project>,
          _is.getType<_iuh704pd.ProjectStats>,
          _is.getType<_ir8bqq8i.UsageEvent>,
          _is.getType<_ie5fgk23.DailyUsagePoint?>,
          _is.getType<_ijes90i9.DashboardSummary?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ivtv8ivt.IngestUsageRequest?>,
          _is.getType<_ip6nlkik.ModelUsageStats?>,
          _is.getType<_ih5zc27y.OptimizationInsight?>,
          _is.getType<_ifiazq2p.Project?>,
          _is.getType<_iuh704pd.ProjectStats?>,
          _is.getType<_ir8bqq8i.UsageEvent?>,
          _is.getType<List<_iuh704pd.ProjectStats>>,
          _is.getType<List<_ie5fgk23.DailyUsagePoint>>,
          _is.getType<List<_ip6nlkik.ModelUsageStats>>,
          _is.getType<List<_ir8bqq8i.UsageEvent>>,
          _is.getType<List<_ih5zc27y.OptimizationInsight>>,
          _is.getType<List<String>>,
          _is.getType<List<_ijo4wud9.OptimizationInsight>>,
          _is.getType<List<_irur90td.Project>>,
          _is.getType<List<_idyzlc9u.UsageEvent>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'optimization_insights',
      dartName: 'OptimizationInsight',
      schema: 'public',
      module: 'token_meter',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'projectId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recommendation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'severity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedSavingsTokens',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedSavingsUsd',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isSampleData',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'optimization_insights_fk_0',
          columns: ['projectId'],
          referenceTable: 'projects',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'insight_project_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'projectId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'projects',
      dartName: 'Project',
      schema: 'public',
      module: 'token_meter',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'defaultProvider',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'monthlyBudgetUsd',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'project_slug_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'usage_events',
      dartName: 'UsageEvent',
      schema: 'public',
      module: 'token_meter',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'projectId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sessionKey',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'provider',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'model',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceTool',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'inputTokens',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'outputTokens',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'contextTokens',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'totalTokens',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedCostUsd',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'promptHash',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'promptPreview',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'wasteScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'wasteFlags',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'isSampleData',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'usage_events_fk_0',
          columns: ['projectId'],
          referenceTable: 'projects',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'usage_event_project_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'projectId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'usage_event_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'usage_event_prompt_hash_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'projectId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'promptHash',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_ie5fgk23.DailyUsagePoint?>()) {
      return (data != null ? _ie5fgk23.DailyUsagePoint.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ijes90i9.DashboardSummary?>()) {
      return (data != null ? _ijes90i9.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivtv8ivt.IngestUsageRequest?>()) {
      return (data != null ? _ivtv8ivt.IngestUsageRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ip6nlkik.ModelUsageStats?>()) {
      return (data != null ? _ip6nlkik.ModelUsageStats.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ih5zc27y.OptimizationInsight?>()) {
      return (data != null
              ? _ih5zc27y.OptimizationInsight.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifiazq2p.Project?>()) {
      return (data != null ? _ifiazq2p.Project.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuh704pd.ProjectStats?>()) {
      return (data != null ? _iuh704pd.ProjectStats.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir8bqq8i.UsageEvent?>()) {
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
    if (t == List<_ijo4wud9.OptimizationInsight>) {
      return (data as List)
              .map((e) => deserialize<_ijo4wud9.OptimizationInsight>(e))
              .toList()
          as T;
    }
    if (t == List<_irur90td.Project>) {
      return (data as List)
              .map((e) => deserialize<_irur90td.Project>(e))
              .toList()
          as T;
    }
    if (t == List<_idyzlc9u.UsageEvent>) {
      return (data as List)
              .map((e) => deserialize<_idyzlc9u.UsageEvent>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('token_meter', this);
    _iacs.Protocol().registerHostProtocol('token_meter', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ih5zc27y.OptimizationInsight:
        return _ih5zc27y.OptimizationInsight.t;
      case _ifiazq2p.Project:
        return _ifiazq2p.Project.t;
      case _ir8bqq8i.UsageEvent:
        return _ir8bqq8i.UsageEvent.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
