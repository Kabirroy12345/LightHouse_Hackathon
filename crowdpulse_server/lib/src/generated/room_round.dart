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

abstract class RoomRound
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RoomRound._({
    this.id,
    required this.roomId,
    required this.prompt,
    String? roundType,
    required this.optionsJson,
    this.correctOptionIndex,
    String? status,
    int? durationSeconds,
    DateTime? startedAt,
    required this.endsAt,
  }) : roundType = roundType ?? 'quiz',
       status = status ?? 'active',
       durationSeconds = durationSeconds ?? 20,
       startedAt = startedAt ?? DateTime.now();

  factory RoomRound({
    int? id,
    required int roomId,
    required String prompt,
    String? roundType,
    required String optionsJson,
    int? correctOptionIndex,
    String? status,
    int? durationSeconds,
    DateTime? startedAt,
    required DateTime endsAt,
  }) = _RoomRoundImpl;

  factory RoomRound.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomRound(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      prompt: jsonSerialization['prompt'] as String,
      roundType: jsonSerialization['roundType'] as String?,
      optionsJson: jsonSerialization['optionsJson'] as String,
      correctOptionIndex: jsonSerialization['correctOptionIndex'] as int?,
      status: jsonSerialization['status'] as String?,
      durationSeconds: jsonSerialization['durationSeconds'] as int?,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endsAt: _is.DateTimeJsonExtension.fromJson(jsonSerialization['endsAt']),
    );
  }

  static final t = RoomRoundTable();

  static const db = RoomRoundRepository._();

  @override
  int? id;

  int roomId;

  String prompt;

  String roundType;

  String optionsJson;

  int? correctOptionIndex;

  String status;

  int durationSeconds;

  DateTime startedAt;

  DateTime endsAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RoomRound]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoomRound copyWith({
    int? id,
    int? roomId,
    String? prompt,
    String? roundType,
    String? optionsJson,
    int? correctOptionIndex,
    String? status,
    int? durationSeconds,
    DateTime? startedAt,
    DateTime? endsAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomRound',
      if (id != null) 'id': id,
      'roomId': roomId,
      'prompt': prompt,
      'roundType': roundType,
      'optionsJson': optionsJson,
      if (correctOptionIndex != null) 'correctOptionIndex': correctOptionIndex,
      'status': status,
      'durationSeconds': durationSeconds,
      'startedAt': startedAt.toJson(),
      'endsAt': endsAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomRound',
      if (id != null) 'id': id,
      'roomId': roomId,
      'prompt': prompt,
      'roundType': roundType,
      'optionsJson': optionsJson,
      if (correctOptionIndex != null) 'correctOptionIndex': correctOptionIndex,
      'status': status,
      'durationSeconds': durationSeconds,
      'startedAt': startedAt.toJson(),
      'endsAt': endsAt.toJson(),
    };
  }

  static RoomRoundInclude include() {
    return RoomRoundInclude._();
  }

  static RoomRoundIncludeList includeList({
    _is.WhereExpressionBuilder<RoomRoundTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomRoundTable>? orderBy,
    _is.OrderByListBuilder<RoomRoundTable>? orderByList,
    RoomRoundInclude? include,
  }) {
    return RoomRoundIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoomRound.t),
      orderByList: orderByList?.call(RoomRound.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomRoundImpl extends RoomRound {
  _RoomRoundImpl({
    int? id,
    required int roomId,
    required String prompt,
    String? roundType,
    required String optionsJson,
    int? correctOptionIndex,
    String? status,
    int? durationSeconds,
    DateTime? startedAt,
    required DateTime endsAt,
  }) : super._(
         id: id,
         roomId: roomId,
         prompt: prompt,
         roundType: roundType,
         optionsJson: optionsJson,
         correctOptionIndex: correctOptionIndex,
         status: status,
         durationSeconds: durationSeconds,
         startedAt: startedAt,
         endsAt: endsAt,
       );

  /// Returns a shallow copy of this [RoomRound]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoomRound copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? prompt,
    String? roundType,
    String? optionsJson,
    Object? correctOptionIndex = _Undefined,
    String? status,
    int? durationSeconds,
    DateTime? startedAt,
    DateTime? endsAt,
  }) {
    return RoomRound(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      prompt: prompt ?? this.prompt,
      roundType: roundType ?? this.roundType,
      optionsJson: optionsJson ?? this.optionsJson,
      correctOptionIndex: correctOptionIndex is int?
          ? correctOptionIndex
          : this.correctOptionIndex,
      status: status ?? this.status,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      startedAt: startedAt ?? this.startedAt,
      endsAt: endsAt ?? this.endsAt,
    );
  }
}

class RoomRoundUpdateTable extends _is.UpdateTable<RoomRoundTable> {
  RoomRoundUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<String, String> prompt(String value) => _is.ColumnValue(
    table.prompt,
    value,
  );

  _is.ColumnValue<String, String> roundType(String value) => _is.ColumnValue(
    table.roundType,
    value,
  );

  _is.ColumnValue<String, String> optionsJson(String value) => _is.ColumnValue(
    table.optionsJson,
    value,
  );

  _is.ColumnValue<int, int> correctOptionIndex(int? value) => _is.ColumnValue(
    table.correctOptionIndex,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> durationSeconds(int value) => _is.ColumnValue(
    table.durationSeconds,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> endsAt(DateTime value) => _is.ColumnValue(
    table.endsAt,
    value,
  );
}

class RoomRoundTable extends _is.Table<int?> {
  RoomRoundTable({super.tableRelation}) : super(tableName: 'crowd_round') {
    updateTable = RoomRoundUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    prompt = _is.ColumnString(
      'prompt',
      this,
    );
    roundType = _is.ColumnString(
      'roundType',
      this,
      hasDefault: true,
    );
    optionsJson = _is.ColumnString(
      'optionsJson',
      this,
    );
    correctOptionIndex = _is.ColumnInt(
      'correctOptionIndex',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    durationSeconds = _is.ColumnInt(
      'durationSeconds',
      this,
      hasDefault: true,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
      hasDefault: true,
    );
    endsAt = _is.ColumnDateTime(
      'endsAt',
      this,
    );
  }

  late final RoomRoundUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnString prompt;

  late final _is.ColumnString roundType;

  late final _is.ColumnString optionsJson;

  late final _is.ColumnInt correctOptionIndex;

  late final _is.ColumnString status;

  late final _is.ColumnInt durationSeconds;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime endsAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    prompt,
    roundType,
    optionsJson,
    correctOptionIndex,
    status,
    durationSeconds,
    startedAt,
    endsAt,
  ];
}

class RoomRoundInclude extends _is.IncludeObject {
  RoomRoundInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RoomRound.t;
}

class RoomRoundIncludeList extends _is.IncludeList {
  RoomRoundIncludeList._({
    _is.WhereExpressionBuilder<RoomRoundTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RoomRound.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RoomRound.t;
}

class RoomRoundRepository {
  const RoomRoundRepository._();

  /// Returns a list of [RoomRound]s matching the given query parameters.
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
  Future<List<RoomRound>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomRoundTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomRoundTable>? orderBy,
    _is.OrderByListBuilder<RoomRoundTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RoomRound>(
      where: where?.call(RoomRound.t),
      orderBy: orderBy?.call(RoomRound.t),
      orderByList: orderByList?.call(RoomRound.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RoomRound]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RoomRound.t`.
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
  _ida.Stream<List<RoomRound>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomRoundTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomRoundTable>? orderBy,
    _is.OrderByListBuilder<RoomRoundTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RoomRound>(
      where: where?.call(RoomRound.t),
      orderBy: orderBy?.call(RoomRound.t),
      orderByList: orderByList?.call(RoomRound.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RoomRound] matching the given query parameters.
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
  Future<RoomRound?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomRoundTable>? where,
    int? offset,
    _is.OrderByBuilder<RoomRoundTable>? orderBy,
    _is.OrderByListBuilder<RoomRoundTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RoomRound>(
      where: where?.call(RoomRound.t),
      orderBy: orderBy?.call(RoomRound.t),
      orderByList: orderByList?.call(RoomRound.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RoomRound] by its [id] or null if no such row exists.
  Future<RoomRound?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RoomRound>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RoomRound]s in the list and returns the inserted rows.
  ///
  /// The returned [RoomRound]s will have their `id` fields set.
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
  Future<List<RoomRound>> insert(
    _is.DatabaseSession session,
    List<RoomRound> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RoomRound>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RoomRound] and returns the inserted row.
  ///
  /// The returned [RoomRound] will have its `id` field set.
  Future<RoomRound> insertRow(
    _is.DatabaseSession session,
    RoomRound row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RoomRound>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RoomRound]s in the list and returns the resulting rows.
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
  /// The returned [RoomRound]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoomRound>> upsert(
    _is.DatabaseSession session,
    List<RoomRound> rows, {
    required _is.ColumnSelections<RoomRoundTable> conflictColumns,
    _is.ColumnSelections<RoomRoundTable>? updateColumns,
    _is.WhereExpressionBuilder<RoomRoundTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RoomRound>(
      rows,
      conflictColumns: conflictColumns(RoomRound.t),
      updateColumns: updateColumns?.call(RoomRound.t),
      updateWhere: updateWhere?.call(RoomRound.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RoomRound] and returns the resulting row.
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
  /// The returned [RoomRound] will have its `id` field set.
  Future<RoomRound?> upsertRow(
    _is.DatabaseSession session,
    RoomRound row, {
    required _is.ColumnSelections<RoomRoundTable> conflictColumns,
    _is.ColumnSelections<RoomRoundTable>? updateColumns,
    _is.WhereExpressionBuilder<RoomRoundTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RoomRound>(
      row,
      conflictColumns: conflictColumns(RoomRound.t),
      updateColumns: updateColumns?.call(RoomRound.t),
      updateWhere: updateWhere?.call(RoomRound.t),
      transaction: transaction,
    );
  }

  /// Updates all [RoomRound]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoomRound>> update(
    _is.DatabaseSession session,
    List<RoomRound> rows, {
    _is.ColumnSelections<RoomRoundTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RoomRound>(
      rows,
      columns: columns?.call(RoomRound.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RoomRound]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RoomRound> updateRow(
    _is.DatabaseSession session,
    RoomRound row, {
    _is.ColumnSelections<RoomRoundTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RoomRound>(
      row,
      columns: columns?.call(RoomRound.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoomRound] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RoomRound?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RoomRoundUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RoomRound>(
      id,
      columnValues: columnValues(RoomRound.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RoomRound]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoomRound>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RoomRoundUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RoomRoundTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomRoundTable>? orderBy,
    _is.OrderByListBuilder<RoomRoundTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RoomRound>(
      columnValues: columnValues(RoomRound.t.updateTable),
      where: where(RoomRound.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoomRound.t),
      orderByList: orderByList?.call(RoomRound.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RoomRound]s in the list and returns the deleted rows.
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
  Future<List<RoomRound>> delete(
    _is.DatabaseSession session,
    List<RoomRound> rows, {
    _is.OrderByBuilder<RoomRoundTable>? orderBy,
    _is.OrderByListBuilder<RoomRoundTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RoomRound>(
      rows,
      orderBy: orderBy?.call(RoomRound.t),
      orderByList: orderByList?.call(RoomRound.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RoomRound].
  Future<RoomRound> deleteRow(
    _is.DatabaseSession session,
    RoomRound row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RoomRound>(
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
  Future<List<RoomRound>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoomRoundTable> where,
    _is.OrderByBuilder<RoomRoundTable>? orderBy,
    _is.OrderByListBuilder<RoomRoundTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RoomRound>(
      where: where(RoomRound.t),
      orderBy: orderBy?.call(RoomRound.t),
      orderByList: orderByList?.call(RoomRound.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomRoundTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RoomRound>(
      where: where?.call(RoomRound.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RoomRound] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoomRoundTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RoomRound>(
      where: where(RoomRound.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
