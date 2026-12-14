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

abstract class RoundVote
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RoundVote._({
    this.id,
    required this.roundId,
    required this.participantId,
    required this.optionIndex,
    int? pointsAwarded,
    DateTime? votedAt,
  }) : pointsAwarded = pointsAwarded ?? 0,
       votedAt = votedAt ?? DateTime.now();

  factory RoundVote({
    int? id,
    required int roundId,
    required int participantId,
    required int optionIndex,
    int? pointsAwarded,
    DateTime? votedAt,
  }) = _RoundVoteImpl;

  factory RoundVote.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoundVote(
      id: jsonSerialization['id'] as int?,
      roundId: jsonSerialization['roundId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      optionIndex: jsonSerialization['optionIndex'] as int,
      pointsAwarded: jsonSerialization['pointsAwarded'] as int?,
      votedAt: jsonSerialization['votedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['votedAt']),
    );
  }

  static final t = RoundVoteTable();

  static const db = RoundVoteRepository._();

  @override
  int? id;

  int roundId;

  int participantId;

  int optionIndex;

  int pointsAwarded;

  DateTime votedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RoundVote]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoundVote copyWith({
    int? id,
    int? roundId,
    int? participantId,
    int? optionIndex,
    int? pointsAwarded,
    DateTime? votedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoundVote',
      if (id != null) 'id': id,
      'roundId': roundId,
      'participantId': participantId,
      'optionIndex': optionIndex,
      'pointsAwarded': pointsAwarded,
      'votedAt': votedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoundVote',
      if (id != null) 'id': id,
      'roundId': roundId,
      'participantId': participantId,
      'optionIndex': optionIndex,
      'pointsAwarded': pointsAwarded,
      'votedAt': votedAt.toJson(),
    };
  }

  static RoundVoteInclude include() {
    return RoundVoteInclude._();
  }

  static RoundVoteIncludeList includeList({
    _is.WhereExpressionBuilder<RoundVoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoundVoteTable>? orderBy,
    _is.OrderByListBuilder<RoundVoteTable>? orderByList,
    RoundVoteInclude? include,
  }) {
    return RoundVoteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoundVote.t),
      orderByList: orderByList?.call(RoundVote.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoundVoteImpl extends RoundVote {
  _RoundVoteImpl({
    int? id,
    required int roundId,
    required int participantId,
    required int optionIndex,
    int? pointsAwarded,
    DateTime? votedAt,
  }) : super._(
         id: id,
         roundId: roundId,
         participantId: participantId,
         optionIndex: optionIndex,
         pointsAwarded: pointsAwarded,
         votedAt: votedAt,
       );

  /// Returns a shallow copy of this [RoundVote]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoundVote copyWith({
    Object? id = _Undefined,
    int? roundId,
    int? participantId,
    int? optionIndex,
    int? pointsAwarded,
    DateTime? votedAt,
  }) {
    return RoundVote(
      id: id is int? ? id : this.id,
      roundId: roundId ?? this.roundId,
      participantId: participantId ?? this.participantId,
      optionIndex: optionIndex ?? this.optionIndex,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      votedAt: votedAt ?? this.votedAt,
    );
  }
}

class RoundVoteUpdateTable extends _is.UpdateTable<RoundVoteTable> {
  RoundVoteUpdateTable(super.table);

  _is.ColumnValue<int, int> roundId(int value) => _is.ColumnValue(
    table.roundId,
    value,
  );

  _is.ColumnValue<int, int> participantId(int value) => _is.ColumnValue(
    table.participantId,
    value,
  );

  _is.ColumnValue<int, int> optionIndex(int value) => _is.ColumnValue(
    table.optionIndex,
    value,
  );

  _is.ColumnValue<int, int> pointsAwarded(int value) => _is.ColumnValue(
    table.pointsAwarded,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> votedAt(DateTime value) =>
      _is.ColumnValue(
        table.votedAt,
        value,
      );
}

class RoundVoteTable extends _is.Table<int?> {
  RoundVoteTable({super.tableRelation}) : super(tableName: 'crowd_round_vote') {
    updateTable = RoundVoteUpdateTable(this);
    roundId = _is.ColumnInt(
      'roundId',
      this,
    );
    participantId = _is.ColumnInt(
      'participantId',
      this,
    );
    optionIndex = _is.ColumnInt(
      'optionIndex',
      this,
    );
    pointsAwarded = _is.ColumnInt(
      'pointsAwarded',
      this,
      hasDefault: true,
    );
    votedAt = _is.ColumnDateTime(
      'votedAt',
      this,
      hasDefault: true,
    );
  }

  late final RoundVoteUpdateTable updateTable;

  late final _is.ColumnInt roundId;

  late final _is.ColumnInt participantId;

  late final _is.ColumnInt optionIndex;

  late final _is.ColumnInt pointsAwarded;

  late final _is.ColumnDateTime votedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roundId,
    participantId,
    optionIndex,
    pointsAwarded,
    votedAt,
  ];
}

class RoundVoteInclude extends _is.IncludeObject {
  RoundVoteInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RoundVote.t;
}

class RoundVoteIncludeList extends _is.IncludeList {
  RoundVoteIncludeList._({
    _is.WhereExpressionBuilder<RoundVoteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RoundVote.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RoundVote.t;
}

class RoundVoteRepository {
  const RoundVoteRepository._();

  /// Returns a list of [RoundVote]s matching the given query parameters.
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
  Future<List<RoundVote>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoundVoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoundVoteTable>? orderBy,
    _is.OrderByListBuilder<RoundVoteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RoundVote>(
      where: where?.call(RoundVote.t),
      orderBy: orderBy?.call(RoundVote.t),
      orderByList: orderByList?.call(RoundVote.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RoundVote]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RoundVote.t`.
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
  _ida.Stream<List<RoundVote>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoundVoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoundVoteTable>? orderBy,
    _is.OrderByListBuilder<RoundVoteTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RoundVote>(
      where: where?.call(RoundVote.t),
      orderBy: orderBy?.call(RoundVote.t),
      orderByList: orderByList?.call(RoundVote.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RoundVote] matching the given query parameters.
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
  Future<RoundVote?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoundVoteTable>? where,
    int? offset,
    _is.OrderByBuilder<RoundVoteTable>? orderBy,
    _is.OrderByListBuilder<RoundVoteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RoundVote>(
      where: where?.call(RoundVote.t),
      orderBy: orderBy?.call(RoundVote.t),
      orderByList: orderByList?.call(RoundVote.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RoundVote] by its [id] or null if no such row exists.
  Future<RoundVote?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RoundVote>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RoundVote]s in the list and returns the inserted rows.
  ///
  /// The returned [RoundVote]s will have their `id` fields set.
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
  Future<List<RoundVote>> insert(
    _is.DatabaseSession session,
    List<RoundVote> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RoundVote>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RoundVote] and returns the inserted row.
  ///
  /// The returned [RoundVote] will have its `id` field set.
  Future<RoundVote> insertRow(
    _is.DatabaseSession session,
    RoundVote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RoundVote>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RoundVote]s in the list and returns the resulting rows.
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
  /// The returned [RoundVote]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoundVote>> upsert(
    _is.DatabaseSession session,
    List<RoundVote> rows, {
    required _is.ColumnSelections<RoundVoteTable> conflictColumns,
    _is.ColumnSelections<RoundVoteTable>? updateColumns,
    _is.WhereExpressionBuilder<RoundVoteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RoundVote>(
      rows,
      conflictColumns: conflictColumns(RoundVote.t),
      updateColumns: updateColumns?.call(RoundVote.t),
      updateWhere: updateWhere?.call(RoundVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RoundVote] and returns the resulting row.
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
  /// The returned [RoundVote] will have its `id` field set.
  Future<RoundVote?> upsertRow(
    _is.DatabaseSession session,
    RoundVote row, {
    required _is.ColumnSelections<RoundVoteTable> conflictColumns,
    _is.ColumnSelections<RoundVoteTable>? updateColumns,
    _is.WhereExpressionBuilder<RoundVoteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RoundVote>(
      row,
      conflictColumns: conflictColumns(RoundVote.t),
      updateColumns: updateColumns?.call(RoundVote.t),
      updateWhere: updateWhere?.call(RoundVote.t),
      transaction: transaction,
    );
  }

  /// Updates all [RoundVote]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoundVote>> update(
    _is.DatabaseSession session,
    List<RoundVote> rows, {
    _is.ColumnSelections<RoundVoteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RoundVote>(
      rows,
      columns: columns?.call(RoundVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RoundVote]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RoundVote> updateRow(
    _is.DatabaseSession session,
    RoundVote row, {
    _is.ColumnSelections<RoundVoteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RoundVote>(
      row,
      columns: columns?.call(RoundVote.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoundVote] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RoundVote?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RoundVoteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RoundVote>(
      id,
      columnValues: columnValues(RoundVote.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RoundVote]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoundVote>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RoundVoteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RoundVoteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoundVoteTable>? orderBy,
    _is.OrderByListBuilder<RoundVoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RoundVote>(
      columnValues: columnValues(RoundVote.t.updateTable),
      where: where(RoundVote.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoundVote.t),
      orderByList: orderByList?.call(RoundVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RoundVote]s in the list and returns the deleted rows.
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
  Future<List<RoundVote>> delete(
    _is.DatabaseSession session,
    List<RoundVote> rows, {
    _is.OrderByBuilder<RoundVoteTable>? orderBy,
    _is.OrderByListBuilder<RoundVoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RoundVote>(
      rows,
      orderBy: orderBy?.call(RoundVote.t),
      orderByList: orderByList?.call(RoundVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RoundVote].
  Future<RoundVote> deleteRow(
    _is.DatabaseSession session,
    RoundVote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RoundVote>(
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
  Future<List<RoundVote>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoundVoteTable> where,
    _is.OrderByBuilder<RoundVoteTable>? orderBy,
    _is.OrderByListBuilder<RoundVoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RoundVote>(
      where: where(RoundVote.t),
      orderBy: orderBy?.call(RoundVote.t),
      orderByList: orderByList?.call(RoundVote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoundVoteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RoundVote>(
      where: where?.call(RoundVote.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RoundVote] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoundVoteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RoundVote>(
      where: where(RoundVote.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
