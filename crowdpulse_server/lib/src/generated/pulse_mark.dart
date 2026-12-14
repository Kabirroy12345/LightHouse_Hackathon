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

abstract class PulseMark
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PulseMark._({
    this.id,
    required this.roomId,
    required this.participantId,
    required this.participantName,
    required this.colorHex,
    String? kind,
    required this.x,
    required this.y,
    this.endX,
    this.endY,
    DateTime? createdAt,
  }) : kind = kind ?? 'ripple',
       createdAt = createdAt ?? DateTime.now();

  factory PulseMark({
    int? id,
    required int roomId,
    required int participantId,
    required String participantName,
    required String colorHex,
    String? kind,
    required double x,
    required double y,
    double? endX,
    double? endY,
    DateTime? createdAt,
  }) = _PulseMarkImpl;

  factory PulseMark.fromJson(Map<String, dynamic> jsonSerialization) {
    return PulseMark(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      participantName: jsonSerialization['participantName'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      kind: jsonSerialization['kind'] as String?,
      x: (jsonSerialization['x'] as num).toDouble(),
      y: (jsonSerialization['y'] as num).toDouble(),
      endX: (jsonSerialization['endX'] as num?)?.toDouble(),
      endY: (jsonSerialization['endY'] as num?)?.toDouble(),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = PulseMarkTable();

  static const db = PulseMarkRepository._();

  @override
  int? id;

  int roomId;

  int participantId;

  String participantName;

  String colorHex;

  String kind;

  double x;

  double y;

  double? endX;

  double? endY;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PulseMark]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PulseMark copyWith({
    int? id,
    int? roomId,
    int? participantId,
    String? participantName,
    String? colorHex,
    String? kind,
    double? x,
    double? y,
    double? endX,
    double? endY,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PulseMark',
      if (id != null) 'id': id,
      'roomId': roomId,
      'participantId': participantId,
      'participantName': participantName,
      'colorHex': colorHex,
      'kind': kind,
      'x': x,
      'y': y,
      if (endX != null) 'endX': endX,
      if (endY != null) 'endY': endY,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PulseMark',
      if (id != null) 'id': id,
      'roomId': roomId,
      'participantId': participantId,
      'participantName': participantName,
      'colorHex': colorHex,
      'kind': kind,
      'x': x,
      'y': y,
      if (endX != null) 'endX': endX,
      if (endY != null) 'endY': endY,
      'createdAt': createdAt.toJson(),
    };
  }

  static PulseMarkInclude include() {
    return PulseMarkInclude._();
  }

  static PulseMarkIncludeList includeList({
    _is.WhereExpressionBuilder<PulseMarkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PulseMarkTable>? orderBy,
    _is.OrderByListBuilder<PulseMarkTable>? orderByList,
    PulseMarkInclude? include,
  }) {
    return PulseMarkIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PulseMark.t),
      orderByList: orderByList?.call(PulseMark.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PulseMarkImpl extends PulseMark {
  _PulseMarkImpl({
    int? id,
    required int roomId,
    required int participantId,
    required String participantName,
    required String colorHex,
    String? kind,
    required double x,
    required double y,
    double? endX,
    double? endY,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         participantId: participantId,
         participantName: participantName,
         colorHex: colorHex,
         kind: kind,
         x: x,
         y: y,
         endX: endX,
         endY: endY,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PulseMark]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PulseMark copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? participantId,
    String? participantName,
    String? colorHex,
    String? kind,
    double? x,
    double? y,
    Object? endX = _Undefined,
    Object? endY = _Undefined,
    DateTime? createdAt,
  }) {
    return PulseMark(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      participantId: participantId ?? this.participantId,
      participantName: participantName ?? this.participantName,
      colorHex: colorHex ?? this.colorHex,
      kind: kind ?? this.kind,
      x: x ?? this.x,
      y: y ?? this.y,
      endX: endX is double? ? endX : this.endX,
      endY: endY is double? ? endY : this.endY,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class PulseMarkUpdateTable extends _is.UpdateTable<PulseMarkTable> {
  PulseMarkUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<int, int> participantId(int value) => _is.ColumnValue(
    table.participantId,
    value,
  );

  _is.ColumnValue<String, String> participantName(String value) =>
      _is.ColumnValue(
        table.participantName,
        value,
      );

  _is.ColumnValue<String, String> colorHex(String value) => _is.ColumnValue(
    table.colorHex,
    value,
  );

  _is.ColumnValue<String, String> kind(String value) => _is.ColumnValue(
    table.kind,
    value,
  );

  _is.ColumnValue<double, double> x(double value) => _is.ColumnValue(
    table.x,
    value,
  );

  _is.ColumnValue<double, double> y(double value) => _is.ColumnValue(
    table.y,
    value,
  );

  _is.ColumnValue<double, double> endX(double? value) => _is.ColumnValue(
    table.endX,
    value,
  );

  _is.ColumnValue<double, double> endY(double? value) => _is.ColumnValue(
    table.endY,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class PulseMarkTable extends _is.Table<int?> {
  PulseMarkTable({super.tableRelation}) : super(tableName: 'crowd_pulse_mark') {
    updateTable = PulseMarkUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    participantId = _is.ColumnInt(
      'participantId',
      this,
    );
    participantName = _is.ColumnString(
      'participantName',
      this,
    );
    colorHex = _is.ColumnString(
      'colorHex',
      this,
    );
    kind = _is.ColumnString(
      'kind',
      this,
      hasDefault: true,
    );
    x = _is.ColumnDouble(
      'x',
      this,
    );
    y = _is.ColumnDouble(
      'y',
      this,
    );
    endX = _is.ColumnDouble(
      'endX',
      this,
    );
    endY = _is.ColumnDouble(
      'endY',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final PulseMarkUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnInt participantId;

  late final _is.ColumnString participantName;

  late final _is.ColumnString colorHex;

  late final _is.ColumnString kind;

  late final _is.ColumnDouble x;

  late final _is.ColumnDouble y;

  late final _is.ColumnDouble endX;

  late final _is.ColumnDouble endY;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    participantId,
    participantName,
    colorHex,
    kind,
    x,
    y,
    endX,
    endY,
    createdAt,
  ];
}

class PulseMarkInclude extends _is.IncludeObject {
  PulseMarkInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PulseMark.t;
}

class PulseMarkIncludeList extends _is.IncludeList {
  PulseMarkIncludeList._({
    _is.WhereExpressionBuilder<PulseMarkTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PulseMark.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PulseMark.t;
}

class PulseMarkRepository {
  const PulseMarkRepository._();

  /// Returns a list of [PulseMark]s matching the given query parameters.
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
  Future<List<PulseMark>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PulseMarkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PulseMarkTable>? orderBy,
    _is.OrderByListBuilder<PulseMarkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PulseMark>(
      where: where?.call(PulseMark.t),
      orderBy: orderBy?.call(PulseMark.t),
      orderByList: orderByList?.call(PulseMark.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PulseMark]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PulseMark.t`.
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
  _ida.Stream<List<PulseMark>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PulseMarkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PulseMarkTable>? orderBy,
    _is.OrderByListBuilder<PulseMarkTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PulseMark>(
      where: where?.call(PulseMark.t),
      orderBy: orderBy?.call(PulseMark.t),
      orderByList: orderByList?.call(PulseMark.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PulseMark] matching the given query parameters.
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
  Future<PulseMark?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PulseMarkTable>? where,
    int? offset,
    _is.OrderByBuilder<PulseMarkTable>? orderBy,
    _is.OrderByListBuilder<PulseMarkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PulseMark>(
      where: where?.call(PulseMark.t),
      orderBy: orderBy?.call(PulseMark.t),
      orderByList: orderByList?.call(PulseMark.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PulseMark] by its [id] or null if no such row exists.
  Future<PulseMark?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PulseMark>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PulseMark]s in the list and returns the inserted rows.
  ///
  /// The returned [PulseMark]s will have their `id` fields set.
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
  Future<List<PulseMark>> insert(
    _is.DatabaseSession session,
    List<PulseMark> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PulseMark>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PulseMark] and returns the inserted row.
  ///
  /// The returned [PulseMark] will have its `id` field set.
  Future<PulseMark> insertRow(
    _is.DatabaseSession session,
    PulseMark row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PulseMark>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PulseMark]s in the list and returns the resulting rows.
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
  /// The returned [PulseMark]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PulseMark>> upsert(
    _is.DatabaseSession session,
    List<PulseMark> rows, {
    required _is.ColumnSelections<PulseMarkTable> conflictColumns,
    _is.ColumnSelections<PulseMarkTable>? updateColumns,
    _is.WhereExpressionBuilder<PulseMarkTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PulseMark>(
      rows,
      conflictColumns: conflictColumns(PulseMark.t),
      updateColumns: updateColumns?.call(PulseMark.t),
      updateWhere: updateWhere?.call(PulseMark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PulseMark] and returns the resulting row.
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
  /// The returned [PulseMark] will have its `id` field set.
  Future<PulseMark?> upsertRow(
    _is.DatabaseSession session,
    PulseMark row, {
    required _is.ColumnSelections<PulseMarkTable> conflictColumns,
    _is.ColumnSelections<PulseMarkTable>? updateColumns,
    _is.WhereExpressionBuilder<PulseMarkTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PulseMark>(
      row,
      conflictColumns: conflictColumns(PulseMark.t),
      updateColumns: updateColumns?.call(PulseMark.t),
      updateWhere: updateWhere?.call(PulseMark.t),
      transaction: transaction,
    );
  }

  /// Updates all [PulseMark]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PulseMark>> update(
    _is.DatabaseSession session,
    List<PulseMark> rows, {
    _is.ColumnSelections<PulseMarkTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PulseMark>(
      rows,
      columns: columns?.call(PulseMark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PulseMark]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PulseMark> updateRow(
    _is.DatabaseSession session,
    PulseMark row, {
    _is.ColumnSelections<PulseMarkTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PulseMark>(
      row,
      columns: columns?.call(PulseMark.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PulseMark] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PulseMark?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PulseMarkUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PulseMark>(
      id,
      columnValues: columnValues(PulseMark.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PulseMark]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PulseMark>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PulseMarkUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PulseMarkTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PulseMarkTable>? orderBy,
    _is.OrderByListBuilder<PulseMarkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PulseMark>(
      columnValues: columnValues(PulseMark.t.updateTable),
      where: where(PulseMark.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PulseMark.t),
      orderByList: orderByList?.call(PulseMark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PulseMark]s in the list and returns the deleted rows.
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
  Future<List<PulseMark>> delete(
    _is.DatabaseSession session,
    List<PulseMark> rows, {
    _is.OrderByBuilder<PulseMarkTable>? orderBy,
    _is.OrderByListBuilder<PulseMarkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PulseMark>(
      rows,
      orderBy: orderBy?.call(PulseMark.t),
      orderByList: orderByList?.call(PulseMark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PulseMark].
  Future<PulseMark> deleteRow(
    _is.DatabaseSession session,
    PulseMark row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PulseMark>(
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
  Future<List<PulseMark>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PulseMarkTable> where,
    _is.OrderByBuilder<PulseMarkTable>? orderBy,
    _is.OrderByListBuilder<PulseMarkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PulseMark>(
      where: where(PulseMark.t),
      orderBy: orderBy?.call(PulseMark.t),
      orderByList: orderByList?.call(PulseMark.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PulseMarkTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PulseMark>(
      where: where?.call(PulseMark.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PulseMark] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PulseMarkTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PulseMark>(
      where: where(PulseMark.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
