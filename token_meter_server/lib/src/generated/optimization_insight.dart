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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

/// An actionable token optimization insight generated from telemetry patterns.
abstract class OptimizationInsight
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      isSampleData: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isSampleData'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = OptimizationInsightTable();

  static const db = OptimizationInsightRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [OptimizationInsight]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static OptimizationInsightInclude include() {
    return OptimizationInsightInclude._();
  }

  static OptimizationInsightIncludeList includeList({
    _is.WhereExpressionBuilder<OptimizationInsightTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OptimizationInsightTable>? orderBy,
    _is.OrderByListBuilder<OptimizationInsightTable>? orderByList,
    OptimizationInsightInclude? include,
  }) {
    return OptimizationInsightIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OptimizationInsight.t),
      orderByList: orderByList?.call(OptimizationInsight.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class OptimizationInsightUpdateTable
    extends _is.UpdateTable<OptimizationInsightTable> {
  OptimizationInsightUpdateTable(super.table);

  _is.ColumnValue<int, int> projectId(int? value) => _is.ColumnValue(
    table.projectId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<String, String> recommendation(String value) =>
      _is.ColumnValue(
        table.recommendation,
        value,
      );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> severity(String value) => _is.ColumnValue(
    table.severity,
    value,
  );

  _is.ColumnValue<int, int> estimatedSavingsTokens(int value) =>
      _is.ColumnValue(
        table.estimatedSavingsTokens,
        value,
      );

  _is.ColumnValue<double, double> estimatedSavingsUsd(double value) =>
      _is.ColumnValue(
        table.estimatedSavingsUsd,
        value,
      );

  _is.ColumnValue<String, String> source(String value) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<bool, bool> isSampleData(bool value) => _is.ColumnValue(
    table.isSampleData,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class OptimizationInsightTable extends _is.Table<int?> {
  OptimizationInsightTable({super.tableRelation})
    : super(tableName: 'optimization_insights') {
    updateTable = OptimizationInsightUpdateTable(this);
    projectId = _is.ColumnInt(
      'projectId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    recommendation = _is.ColumnString(
      'recommendation',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    severity = _is.ColumnString(
      'severity',
      this,
    );
    estimatedSavingsTokens = _is.ColumnInt(
      'estimatedSavingsTokens',
      this,
    );
    estimatedSavingsUsd = _is.ColumnDouble(
      'estimatedSavingsUsd',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
    );
    isSampleData = _is.ColumnBool(
      'isSampleData',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final OptimizationInsightUpdateTable updateTable;

  /// Optional project ID if this insight applies to a specific project.
  late final _is.ColumnInt projectId;

  /// Concise title for the optimization finding.
  late final _is.ColumnString title;

  /// Explanation of the detected consumption or waste pattern.
  late final _is.ColumnString summary;

  /// Concrete engineering action to reduce token waste or cost.
  late final _is.ColumnString recommendation;

  /// Category (repeated_context, context_bloat, model_rightsizing, spike_alert).
  late final _is.ColumnString category;

  /// Severity level (high, medium, low).
  late final _is.ColumnString severity;

  /// Estimated monthly or window token savings if addressed.
  late final _is.ColumnInt estimatedSavingsTokens;

  /// Estimated cost savings in USD if addressed.
  late final _is.ColumnDouble estimatedSavingsUsd;

  /// Analyzer source: gemini or heuristic.
  late final _is.ColumnString source;

  /// True when generated over sample telemetry.
  late final _is.ColumnBool isSampleData;

  /// Timestamp when the insight was generated.
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    projectId,
    title,
    summary,
    recommendation,
    category,
    severity,
    estimatedSavingsTokens,
    estimatedSavingsUsd,
    source,
    isSampleData,
    createdAt,
  ];
}

class OptimizationInsightInclude extends _is.IncludeObject {
  OptimizationInsightInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => OptimizationInsight.t;
}

class OptimizationInsightIncludeList extends _is.IncludeList {
  OptimizationInsightIncludeList._({
    _is.WhereExpressionBuilder<OptimizationInsightTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OptimizationInsight.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => OptimizationInsight.t;
}

class OptimizationInsightRepository {
  const OptimizationInsightRepository._();

  /// Returns a list of [OptimizationInsight]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<OptimizationInsight>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OptimizationInsightTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OptimizationInsightTable>? orderBy,
    _is.OrderByListBuilder<OptimizationInsightTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OptimizationInsight>(
      where: where?.call(OptimizationInsight.t),
      orderBy: orderBy?.call(OptimizationInsight.t),
      orderByList: orderByList?.call(OptimizationInsight.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [OptimizationInsight]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `OptimizationInsight.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<OptimizationInsight>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OptimizationInsightTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OptimizationInsightTable>? orderBy,
    _is.OrderByListBuilder<OptimizationInsightTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<OptimizationInsight>(
      where: where?.call(OptimizationInsight.t),
      orderBy: orderBy?.call(OptimizationInsight.t),
      orderByList: orderByList?.call(OptimizationInsight.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [OptimizationInsight] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<OptimizationInsight?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OptimizationInsightTable>? where,
    int? offset,
    _is.OrderByBuilder<OptimizationInsightTable>? orderBy,
    _is.OrderByListBuilder<OptimizationInsightTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OptimizationInsight>(
      where: where?.call(OptimizationInsight.t),
      orderBy: orderBy?.call(OptimizationInsight.t),
      orderByList: orderByList?.call(OptimizationInsight.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OptimizationInsight] by its [id] or null if no such row exists.
  Future<OptimizationInsight?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OptimizationInsight>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OptimizationInsight]s in the list and returns the inserted rows.
  ///
  /// The returned [OptimizationInsight]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OptimizationInsight>> insert(
    _is.DatabaseSession session,
    List<OptimizationInsight> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OptimizationInsight>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OptimizationInsight] and returns the inserted row.
  ///
  /// The returned [OptimizationInsight] will have its `id` field set.
  Future<OptimizationInsight> insertRow(
    _is.DatabaseSession session,
    OptimizationInsight row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OptimizationInsight>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OptimizationInsight]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [OptimizationInsight]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OptimizationInsight>> upsert(
    _is.DatabaseSession session,
    List<OptimizationInsight> rows, {
    required _is.ColumnSelections<OptimizationInsightTable> conflictColumns,
    _is.ColumnSelections<OptimizationInsightTable>? updateColumns,
    _is.WhereExpressionBuilder<OptimizationInsightTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OptimizationInsight>(
      rows,
      conflictColumns: conflictColumns(OptimizationInsight.t),
      updateColumns: updateColumns?.call(OptimizationInsight.t),
      updateWhere: updateWhere?.call(OptimizationInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OptimizationInsight] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [OptimizationInsight] will have its `id` field set.
  Future<OptimizationInsight?> upsertRow(
    _is.DatabaseSession session,
    OptimizationInsight row, {
    required _is.ColumnSelections<OptimizationInsightTable> conflictColumns,
    _is.ColumnSelections<OptimizationInsightTable>? updateColumns,
    _is.WhereExpressionBuilder<OptimizationInsightTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OptimizationInsight>(
      row,
      conflictColumns: conflictColumns(OptimizationInsight.t),
      updateColumns: updateColumns?.call(OptimizationInsight.t),
      updateWhere: updateWhere?.call(OptimizationInsight.t),
      transaction: transaction,
    );
  }

  /// Updates all [OptimizationInsight]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OptimizationInsight>> update(
    _is.DatabaseSession session,
    List<OptimizationInsight> rows, {
    _is.ColumnSelections<OptimizationInsightTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OptimizationInsight>(
      rows,
      columns: columns?.call(OptimizationInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OptimizationInsight]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OptimizationInsight> updateRow(
    _is.DatabaseSession session,
    OptimizationInsight row, {
    _is.ColumnSelections<OptimizationInsightTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OptimizationInsight>(
      row,
      columns: columns?.call(OptimizationInsight.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OptimizationInsight] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OptimizationInsight?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OptimizationInsightUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OptimizationInsight>(
      id,
      columnValues: columnValues(OptimizationInsight.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OptimizationInsight]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OptimizationInsight>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OptimizationInsightUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<OptimizationInsightTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OptimizationInsightTable>? orderBy,
    _is.OrderByListBuilder<OptimizationInsightTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OptimizationInsight>(
      columnValues: columnValues(OptimizationInsight.t.updateTable),
      where: where(OptimizationInsight.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OptimizationInsight.t),
      orderByList: orderByList?.call(OptimizationInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OptimizationInsight]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OptimizationInsight>> delete(
    _is.DatabaseSession session,
    List<OptimizationInsight> rows, {
    _is.OrderByBuilder<OptimizationInsightTable>? orderBy,
    _is.OrderByListBuilder<OptimizationInsightTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OptimizationInsight>(
      rows,
      orderBy: orderBy?.call(OptimizationInsight.t),
      orderByList: orderByList?.call(OptimizationInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OptimizationInsight].
  Future<OptimizationInsight> deleteRow(
    _is.DatabaseSession session,
    OptimizationInsight row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OptimizationInsight>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OptimizationInsight>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OptimizationInsightTable> where,
    _is.OrderByBuilder<OptimizationInsightTable>? orderBy,
    _is.OrderByListBuilder<OptimizationInsightTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OptimizationInsight>(
      where: where(OptimizationInsight.t),
      orderBy: orderBy?.call(OptimizationInsight.t),
      orderByList: orderByList?.call(OptimizationInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OptimizationInsightTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OptimizationInsight>(
      where: where?.call(OptimizationInsight.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OptimizationInsight] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OptimizationInsightTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OptimizationInsight>(
      where: where(OptimizationInsight.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
