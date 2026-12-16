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

abstract class RideStatusEvent
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideStatusEvent._({
    this.id,
    required this.externalId,
    required this.bookingRowId,
    required this.bookingId,
    required this.status,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory RideStatusEvent({
    int? id,
    required String externalId,
    required int bookingRowId,
    required String bookingId,
    required String status,
    DateTime? createdAt,
  }) = _RideStatusEventImpl;

  factory RideStatusEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideStatusEvent(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      bookingRowId: jsonSerialization['bookingRowId'] as int,
      bookingId: jsonSerialization['bookingId'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RideStatusEventTable();

  static const db = RideStatusEventRepository._();

  @override
  int? id;

  String externalId;

  int bookingRowId;

  String bookingId;

  String status;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideStatusEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideStatusEvent copyWith({
    int? id,
    String? externalId,
    int? bookingRowId,
    String? bookingId,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideStatusEvent',
      if (id != null) 'id': id,
      'externalId': externalId,
      'bookingRowId': bookingRowId,
      'bookingId': bookingId,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideStatusEvent',
      if (id != null) 'id': id,
      'externalId': externalId,
      'bookingRowId': bookingRowId,
      'bookingId': bookingId,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  static RideStatusEventInclude include() {
    return RideStatusEventInclude._();
  }

  static RideStatusEventIncludeList includeList({
    _is.WhereExpressionBuilder<RideStatusEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideStatusEventTable>? orderBy,
    _is.OrderByListBuilder<RideStatusEventTable>? orderByList,
    RideStatusEventInclude? include,
  }) {
    return RideStatusEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideStatusEvent.t),
      orderByList: orderByList?.call(RideStatusEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideStatusEventImpl extends RideStatusEvent {
  _RideStatusEventImpl({
    int? id,
    required String externalId,
    required int bookingRowId,
    required String bookingId,
    required String status,
    DateTime? createdAt,
  }) : super._(
         id: id,
         externalId: externalId,
         bookingRowId: bookingRowId,
         bookingId: bookingId,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideStatusEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideStatusEvent copyWith({
    Object? id = _Undefined,
    String? externalId,
    int? bookingRowId,
    String? bookingId,
    String? status,
    DateTime? createdAt,
  }) {
    return RideStatusEvent(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      bookingRowId: bookingRowId ?? this.bookingRowId,
      bookingId: bookingId ?? this.bookingId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideStatusEventUpdateTable extends _is.UpdateTable<RideStatusEventTable> {
  RideStatusEventUpdateTable(super.table);

  _is.ColumnValue<String, String> externalId(String value) => _is.ColumnValue(
    table.externalId,
    value,
  );

  _is.ColumnValue<int, int> bookingRowId(int value) => _is.ColumnValue(
    table.bookingRowId,
    value,
  );

  _is.ColumnValue<String, String> bookingId(String value) => _is.ColumnValue(
    table.bookingId,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideStatusEventTable extends _is.Table<int?> {
  RideStatusEventTable({super.tableRelation})
    : super(tableName: 'ride_status_event') {
    updateTable = RideStatusEventUpdateTable(this);
    externalId = _is.ColumnString(
      'externalId',
      this,
    );
    bookingRowId = _is.ColumnInt(
      'bookingRowId',
      this,
    );
    bookingId = _is.ColumnString(
      'bookingId',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final RideStatusEventUpdateTable updateTable;

  late final _is.ColumnString externalId;

  late final _is.ColumnInt bookingRowId;

  late final _is.ColumnString bookingId;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    externalId,
    bookingRowId,
    bookingId,
    status,
    createdAt,
  ];
}

class RideStatusEventInclude extends _is.IncludeObject {
  RideStatusEventInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideStatusEvent.t;
}

class RideStatusEventIncludeList extends _is.IncludeList {
  RideStatusEventIncludeList._({
    _is.WhereExpressionBuilder<RideStatusEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideStatusEvent.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideStatusEvent.t;
}

class RideStatusEventRepository {
  const RideStatusEventRepository._();

  /// Returns a list of [RideStatusEvent]s matching the given query parameters.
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
  Future<List<RideStatusEvent>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideStatusEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideStatusEventTable>? orderBy,
    _is.OrderByListBuilder<RideStatusEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideStatusEvent>(
      where: where?.call(RideStatusEvent.t),
      orderBy: orderBy?.call(RideStatusEvent.t),
      orderByList: orderByList?.call(RideStatusEvent.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideStatusEvent]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideStatusEvent.t`.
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
  _ida.Stream<List<RideStatusEvent>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideStatusEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideStatusEventTable>? orderBy,
    _is.OrderByListBuilder<RideStatusEventTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideStatusEvent>(
      where: where?.call(RideStatusEvent.t),
      orderBy: orderBy?.call(RideStatusEvent.t),
      orderByList: orderByList?.call(RideStatusEvent.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideStatusEvent] matching the given query parameters.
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
  Future<RideStatusEvent?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideStatusEventTable>? where,
    int? offset,
    _is.OrderByBuilder<RideStatusEventTable>? orderBy,
    _is.OrderByListBuilder<RideStatusEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideStatusEvent>(
      where: where?.call(RideStatusEvent.t),
      orderBy: orderBy?.call(RideStatusEvent.t),
      orderByList: orderByList?.call(RideStatusEvent.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideStatusEvent] by its [id] or null if no such row exists.
  Future<RideStatusEvent?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideStatusEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideStatusEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [RideStatusEvent]s will have their `id` fields set.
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
  Future<List<RideStatusEvent>> insert(
    _is.DatabaseSession session,
    List<RideStatusEvent> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideStatusEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideStatusEvent] and returns the inserted row.
  ///
  /// The returned [RideStatusEvent] will have its `id` field set.
  Future<RideStatusEvent> insertRow(
    _is.DatabaseSession session,
    RideStatusEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideStatusEvent>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideStatusEvent]s in the list and returns the resulting rows.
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
  /// The returned [RideStatusEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideStatusEvent>> upsert(
    _is.DatabaseSession session,
    List<RideStatusEvent> rows, {
    required _is.ColumnSelections<RideStatusEventTable> conflictColumns,
    _is.ColumnSelections<RideStatusEventTable>? updateColumns,
    _is.WhereExpressionBuilder<RideStatusEventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideStatusEvent>(
      rows,
      conflictColumns: conflictColumns(RideStatusEvent.t),
      updateColumns: updateColumns?.call(RideStatusEvent.t),
      updateWhere: updateWhere?.call(RideStatusEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideStatusEvent] and returns the resulting row.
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
  /// The returned [RideStatusEvent] will have its `id` field set.
  Future<RideStatusEvent?> upsertRow(
    _is.DatabaseSession session,
    RideStatusEvent row, {
    required _is.ColumnSelections<RideStatusEventTable> conflictColumns,
    _is.ColumnSelections<RideStatusEventTable>? updateColumns,
    _is.WhereExpressionBuilder<RideStatusEventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideStatusEvent>(
      row,
      conflictColumns: conflictColumns(RideStatusEvent.t),
      updateColumns: updateColumns?.call(RideStatusEvent.t),
      updateWhere: updateWhere?.call(RideStatusEvent.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideStatusEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideStatusEvent>> update(
    _is.DatabaseSession session,
    List<RideStatusEvent> rows, {
    _is.ColumnSelections<RideStatusEventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideStatusEvent>(
      rows,
      columns: columns?.call(RideStatusEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideStatusEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideStatusEvent> updateRow(
    _is.DatabaseSession session,
    RideStatusEvent row, {
    _is.ColumnSelections<RideStatusEventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideStatusEvent>(
      row,
      columns: columns?.call(RideStatusEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideStatusEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideStatusEvent?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideStatusEventUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideStatusEvent>(
      id,
      columnValues: columnValues(RideStatusEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideStatusEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideStatusEvent>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideStatusEventUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RideStatusEventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideStatusEventTable>? orderBy,
    _is.OrderByListBuilder<RideStatusEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideStatusEvent>(
      columnValues: columnValues(RideStatusEvent.t.updateTable),
      where: where(RideStatusEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideStatusEvent.t),
      orderByList: orderByList?.call(RideStatusEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideStatusEvent]s in the list and returns the deleted rows.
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
  Future<List<RideStatusEvent>> delete(
    _is.DatabaseSession session,
    List<RideStatusEvent> rows, {
    _is.OrderByBuilder<RideStatusEventTable>? orderBy,
    _is.OrderByListBuilder<RideStatusEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideStatusEvent>(
      rows,
      orderBy: orderBy?.call(RideStatusEvent.t),
      orderByList: orderByList?.call(RideStatusEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideStatusEvent].
  Future<RideStatusEvent> deleteRow(
    _is.DatabaseSession session,
    RideStatusEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideStatusEvent>(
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
  Future<List<RideStatusEvent>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideStatusEventTable> where,
    _is.OrderByBuilder<RideStatusEventTable>? orderBy,
    _is.OrderByListBuilder<RideStatusEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideStatusEvent>(
      where: where(RideStatusEvent.t),
      orderBy: orderBy?.call(RideStatusEvent.t),
      orderByList: orderByList?.call(RideStatusEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideStatusEventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideStatusEvent>(
      where: where?.call(RideStatusEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideStatusEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideStatusEventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideStatusEvent>(
      where: where(RideStatusEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
