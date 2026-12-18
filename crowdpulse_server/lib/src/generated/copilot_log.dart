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

abstract class CopilotLog
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CopilotLog._({
    this.id,
    required this.roomId,
    required this.goalPrompt,
    required this.observedSummary,
    required this.toolsUsed,
    required this.reasoning,
    required this.actionType,
    this.generatedPrompt,
    this.voiceCue,
    required this.provider,
    bool? autoExecuted,
    DateTime? createdAt,
  }) : autoExecuted = autoExecuted ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory CopilotLog({
    int? id,
    required int roomId,
    required String goalPrompt,
    required String observedSummary,
    required String toolsUsed,
    required String reasoning,
    required String actionType,
    String? generatedPrompt,
    String? voiceCue,
    required String provider,
    bool? autoExecuted,
    DateTime? createdAt,
  }) = _CopilotLogImpl;

  factory CopilotLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return CopilotLog(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      goalPrompt: jsonSerialization['goalPrompt'] as String,
      observedSummary: jsonSerialization['observedSummary'] as String,
      toolsUsed: jsonSerialization['toolsUsed'] as String,
      reasoning: jsonSerialization['reasoning'] as String,
      actionType: jsonSerialization['actionType'] as String,
      generatedPrompt: jsonSerialization['generatedPrompt'] as String?,
      voiceCue: jsonSerialization['voiceCue'] as String?,
      provider: jsonSerialization['provider'] as String,
      autoExecuted: jsonSerialization['autoExecuted'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['autoExecuted']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CopilotLogTable();

  static const db = CopilotLogRepository._();

  @override
  int? id;

  int roomId;

  String goalPrompt;

  String observedSummary;

  String toolsUsed;

  String reasoning;

  String actionType;

  String? generatedPrompt;

  String? voiceCue;

  String provider;

  bool autoExecuted;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CopilotLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CopilotLog copyWith({
    int? id,
    int? roomId,
    String? goalPrompt,
    String? observedSummary,
    String? toolsUsed,
    String? reasoning,
    String? actionType,
    String? generatedPrompt,
    String? voiceCue,
    String? provider,
    bool? autoExecuted,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CopilotLog',
      if (id != null) 'id': id,
      'roomId': roomId,
      'goalPrompt': goalPrompt,
      'observedSummary': observedSummary,
      'toolsUsed': toolsUsed,
      'reasoning': reasoning,
      'actionType': actionType,
      if (generatedPrompt != null) 'generatedPrompt': generatedPrompt,
      if (voiceCue != null) 'voiceCue': voiceCue,
      'provider': provider,
      'autoExecuted': autoExecuted,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CopilotLog',
      if (id != null) 'id': id,
      'roomId': roomId,
      'goalPrompt': goalPrompt,
      'observedSummary': observedSummary,
      'toolsUsed': toolsUsed,
      'reasoning': reasoning,
      'actionType': actionType,
      if (generatedPrompt != null) 'generatedPrompt': generatedPrompt,
      if (voiceCue != null) 'voiceCue': voiceCue,
      'provider': provider,
      'autoExecuted': autoExecuted,
      'createdAt': createdAt.toJson(),
    };
  }

  static CopilotLogInclude include() {
    return CopilotLogInclude._();
  }

  static CopilotLogIncludeList includeList({
    _is.WhereExpressionBuilder<CopilotLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CopilotLogTable>? orderBy,
    _is.OrderByListBuilder<CopilotLogTable>? orderByList,
    CopilotLogInclude? include,
  }) {
    return CopilotLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CopilotLog.t),
      orderByList: orderByList?.call(CopilotLog.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CopilotLogImpl extends CopilotLog {
  _CopilotLogImpl({
    int? id,
    required int roomId,
    required String goalPrompt,
    required String observedSummary,
    required String toolsUsed,
    required String reasoning,
    required String actionType,
    String? generatedPrompt,
    String? voiceCue,
    required String provider,
    bool? autoExecuted,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         goalPrompt: goalPrompt,
         observedSummary: observedSummary,
         toolsUsed: toolsUsed,
         reasoning: reasoning,
         actionType: actionType,
         generatedPrompt: generatedPrompt,
         voiceCue: voiceCue,
         provider: provider,
         autoExecuted: autoExecuted,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CopilotLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CopilotLog copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? goalPrompt,
    String? observedSummary,
    String? toolsUsed,
    String? reasoning,
    String? actionType,
    Object? generatedPrompt = _Undefined,
    Object? voiceCue = _Undefined,
    String? provider,
    bool? autoExecuted,
    DateTime? createdAt,
  }) {
    return CopilotLog(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      goalPrompt: goalPrompt ?? this.goalPrompt,
      observedSummary: observedSummary ?? this.observedSummary,
      toolsUsed: toolsUsed ?? this.toolsUsed,
      reasoning: reasoning ?? this.reasoning,
      actionType: actionType ?? this.actionType,
      generatedPrompt: generatedPrompt is String?
          ? generatedPrompt
          : this.generatedPrompt,
      voiceCue: voiceCue is String? ? voiceCue : this.voiceCue,
      provider: provider ?? this.provider,
      autoExecuted: autoExecuted ?? this.autoExecuted,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CopilotLogUpdateTable extends _is.UpdateTable<CopilotLogTable> {
  CopilotLogUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<String, String> goalPrompt(String value) => _is.ColumnValue(
    table.goalPrompt,
    value,
  );

  _is.ColumnValue<String, String> observedSummary(String value) =>
      _is.ColumnValue(
        table.observedSummary,
        value,
      );

  _is.ColumnValue<String, String> toolsUsed(String value) => _is.ColumnValue(
    table.toolsUsed,
    value,
  );

  _is.ColumnValue<String, String> reasoning(String value) => _is.ColumnValue(
    table.reasoning,
    value,
  );

  _is.ColumnValue<String, String> actionType(String value) => _is.ColumnValue(
    table.actionType,
    value,
  );

  _is.ColumnValue<String, String> generatedPrompt(String? value) =>
      _is.ColumnValue(
        table.generatedPrompt,
        value,
      );

  _is.ColumnValue<String, String> voiceCue(String? value) => _is.ColumnValue(
    table.voiceCue,
    value,
  );

  _is.ColumnValue<String, String> provider(String value) => _is.ColumnValue(
    table.provider,
    value,
  );

  _is.ColumnValue<bool, bool> autoExecuted(bool value) => _is.ColumnValue(
    table.autoExecuted,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CopilotLogTable extends _is.Table<int?> {
  CopilotLogTable({super.tableRelation})
    : super(tableName: 'crowd_copilot_log') {
    updateTable = CopilotLogUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    goalPrompt = _is.ColumnString(
      'goalPrompt',
      this,
    );
    observedSummary = _is.ColumnString(
      'observedSummary',
      this,
    );
    toolsUsed = _is.ColumnString(
      'toolsUsed',
      this,
    );
    reasoning = _is.ColumnString(
      'reasoning',
      this,
    );
    actionType = _is.ColumnString(
      'actionType',
      this,
    );
    generatedPrompt = _is.ColumnString(
      'generatedPrompt',
      this,
    );
    voiceCue = _is.ColumnString(
      'voiceCue',
      this,
    );
    provider = _is.ColumnString(
      'provider',
      this,
    );
    autoExecuted = _is.ColumnBool(
      'autoExecuted',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CopilotLogUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnString goalPrompt;

  late final _is.ColumnString observedSummary;

  late final _is.ColumnString toolsUsed;

  late final _is.ColumnString reasoning;

  late final _is.ColumnString actionType;

  late final _is.ColumnString generatedPrompt;

  late final _is.ColumnString voiceCue;

  late final _is.ColumnString provider;

  late final _is.ColumnBool autoExecuted;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    goalPrompt,
    observedSummary,
    toolsUsed,
    reasoning,
    actionType,
    generatedPrompt,
    voiceCue,
    provider,
    autoExecuted,
    createdAt,
  ];
}

class CopilotLogInclude extends _is.IncludeObject {
  CopilotLogInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CopilotLog.t;
}

class CopilotLogIncludeList extends _is.IncludeList {
  CopilotLogIncludeList._({
    _is.WhereExpressionBuilder<CopilotLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CopilotLog.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CopilotLog.t;
}

class CopilotLogRepository {
  const CopilotLogRepository._();

  /// Returns a list of [CopilotLog]s matching the given query parameters.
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
  Future<List<CopilotLog>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CopilotLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CopilotLogTable>? orderBy,
    _is.OrderByListBuilder<CopilotLogTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CopilotLog>(
      where: where?.call(CopilotLog.t),
      orderBy: orderBy?.call(CopilotLog.t),
      orderByList: orderByList?.call(CopilotLog.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CopilotLog]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CopilotLog.t`.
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
  _ida.Stream<List<CopilotLog>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CopilotLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CopilotLogTable>? orderBy,
    _is.OrderByListBuilder<CopilotLogTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CopilotLog>(
      where: where?.call(CopilotLog.t),
      orderBy: orderBy?.call(CopilotLog.t),
      orderByList: orderByList?.call(CopilotLog.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CopilotLog] matching the given query parameters.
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
  Future<CopilotLog?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CopilotLogTable>? where,
    int? offset,
    _is.OrderByBuilder<CopilotLogTable>? orderBy,
    _is.OrderByListBuilder<CopilotLogTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CopilotLog>(
      where: where?.call(CopilotLog.t),
      orderBy: orderBy?.call(CopilotLog.t),
      orderByList: orderByList?.call(CopilotLog.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CopilotLog] by its [id] or null if no such row exists.
  Future<CopilotLog?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CopilotLog>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CopilotLog]s in the list and returns the inserted rows.
  ///
  /// The returned [CopilotLog]s will have their `id` fields set.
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
  Future<List<CopilotLog>> insert(
    _is.DatabaseSession session,
    List<CopilotLog> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CopilotLog>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CopilotLog] and returns the inserted row.
  ///
  /// The returned [CopilotLog] will have its `id` field set.
  Future<CopilotLog> insertRow(
    _is.DatabaseSession session,
    CopilotLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CopilotLog>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CopilotLog]s in the list and returns the resulting rows.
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
  /// The returned [CopilotLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CopilotLog>> upsert(
    _is.DatabaseSession session,
    List<CopilotLog> rows, {
    required _is.ColumnSelections<CopilotLogTable> conflictColumns,
    _is.ColumnSelections<CopilotLogTable>? updateColumns,
    _is.WhereExpressionBuilder<CopilotLogTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CopilotLog>(
      rows,
      conflictColumns: conflictColumns(CopilotLog.t),
      updateColumns: updateColumns?.call(CopilotLog.t),
      updateWhere: updateWhere?.call(CopilotLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CopilotLog] and returns the resulting row.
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
  /// The returned [CopilotLog] will have its `id` field set.
  Future<CopilotLog?> upsertRow(
    _is.DatabaseSession session,
    CopilotLog row, {
    required _is.ColumnSelections<CopilotLogTable> conflictColumns,
    _is.ColumnSelections<CopilotLogTable>? updateColumns,
    _is.WhereExpressionBuilder<CopilotLogTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CopilotLog>(
      row,
      conflictColumns: conflictColumns(CopilotLog.t),
      updateColumns: updateColumns?.call(CopilotLog.t),
      updateWhere: updateWhere?.call(CopilotLog.t),
      transaction: transaction,
    );
  }

  /// Updates all [CopilotLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CopilotLog>> update(
    _is.DatabaseSession session,
    List<CopilotLog> rows, {
    _is.ColumnSelections<CopilotLogTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CopilotLog>(
      rows,
      columns: columns?.call(CopilotLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CopilotLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CopilotLog> updateRow(
    _is.DatabaseSession session,
    CopilotLog row, {
    _is.ColumnSelections<CopilotLogTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CopilotLog>(
      row,
      columns: columns?.call(CopilotLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CopilotLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CopilotLog?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CopilotLogUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CopilotLog>(
      id,
      columnValues: columnValues(CopilotLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CopilotLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CopilotLog>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CopilotLogUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CopilotLogTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CopilotLogTable>? orderBy,
    _is.OrderByListBuilder<CopilotLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CopilotLog>(
      columnValues: columnValues(CopilotLog.t.updateTable),
      where: where(CopilotLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CopilotLog.t),
      orderByList: orderByList?.call(CopilotLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CopilotLog]s in the list and returns the deleted rows.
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
  Future<List<CopilotLog>> delete(
    _is.DatabaseSession session,
    List<CopilotLog> rows, {
    _is.OrderByBuilder<CopilotLogTable>? orderBy,
    _is.OrderByListBuilder<CopilotLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CopilotLog>(
      rows,
      orderBy: orderBy?.call(CopilotLog.t),
      orderByList: orderByList?.call(CopilotLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CopilotLog].
  Future<CopilotLog> deleteRow(
    _is.DatabaseSession session,
    CopilotLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CopilotLog>(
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
  Future<List<CopilotLog>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CopilotLogTable> where,
    _is.OrderByBuilder<CopilotLogTable>? orderBy,
    _is.OrderByListBuilder<CopilotLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CopilotLog>(
      where: where(CopilotLog.t),
      orderBy: orderBy?.call(CopilotLog.t),
      orderByList: orderByList?.call(CopilotLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CopilotLogTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CopilotLog>(
      where: where?.call(CopilotLog.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CopilotLog] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CopilotLogTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CopilotLog>(
      where: where(CopilotLog.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
