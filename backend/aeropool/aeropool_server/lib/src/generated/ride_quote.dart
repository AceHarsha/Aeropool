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

abstract class RideQuote
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideQuote._({
    this.id,
    required this.externalId,
    required this.pickupLocationName,
    required this.dropLocationName,
    required this.distanceKm,
    required this.estimatesJson,
    required this.expiresAt,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory RideQuote({
    int? id,
    required String externalId,
    required String pickupLocationName,
    required String dropLocationName,
    required double distanceKm,
    required String estimatesJson,
    required DateTime expiresAt,
    DateTime? createdAt,
  }) = _RideQuoteImpl;

  factory RideQuote.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideQuote(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      pickupLocationName: jsonSerialization['pickupLocationName'] as String,
      dropLocationName: jsonSerialization['dropLocationName'] as String,
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      estimatesJson: jsonSerialization['estimatesJson'] as String,
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RideQuoteTable();

  static const db = RideQuoteRepository._();

  @override
  int? id;

  String externalId;

  String pickupLocationName;

  String dropLocationName;

  double distanceKm;

  String estimatesJson;

  DateTime expiresAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideQuote]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideQuote copyWith({
    int? id,
    String? externalId,
    String? pickupLocationName,
    String? dropLocationName,
    double? distanceKm,
    String? estimatesJson,
    DateTime? expiresAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideQuote',
      if (id != null) 'id': id,
      'externalId': externalId,
      'pickupLocationName': pickupLocationName,
      'dropLocationName': dropLocationName,
      'distanceKm': distanceKm,
      'estimatesJson': estimatesJson,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideQuote',
      if (id != null) 'id': id,
      'externalId': externalId,
      'pickupLocationName': pickupLocationName,
      'dropLocationName': dropLocationName,
      'distanceKm': distanceKm,
      'estimatesJson': estimatesJson,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static RideQuoteInclude include() {
    return RideQuoteInclude._();
  }

  static RideQuoteIncludeList includeList({
    _is.WhereExpressionBuilder<RideQuoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideQuoteTable>? orderBy,
    _is.OrderByListBuilder<RideQuoteTable>? orderByList,
    RideQuoteInclude? include,
  }) {
    return RideQuoteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideQuote.t),
      orderByList: orderByList?.call(RideQuote.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideQuoteImpl extends RideQuote {
  _RideQuoteImpl({
    int? id,
    required String externalId,
    required String pickupLocationName,
    required String dropLocationName,
    required double distanceKm,
    required String estimatesJson,
    required DateTime expiresAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         externalId: externalId,
         pickupLocationName: pickupLocationName,
         dropLocationName: dropLocationName,
         distanceKm: distanceKm,
         estimatesJson: estimatesJson,
         expiresAt: expiresAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideQuote]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideQuote copyWith({
    Object? id = _Undefined,
    String? externalId,
    String? pickupLocationName,
    String? dropLocationName,
    double? distanceKm,
    String? estimatesJson,
    DateTime? expiresAt,
    DateTime? createdAt,
  }) {
    return RideQuote(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      pickupLocationName: pickupLocationName ?? this.pickupLocationName,
      dropLocationName: dropLocationName ?? this.dropLocationName,
      distanceKm: distanceKm ?? this.distanceKm,
      estimatesJson: estimatesJson ?? this.estimatesJson,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideQuoteUpdateTable extends _is.UpdateTable<RideQuoteTable> {
  RideQuoteUpdateTable(super.table);

  _is.ColumnValue<String, String> externalId(String value) => _is.ColumnValue(
    table.externalId,
    value,
  );

  _is.ColumnValue<String, String> pickupLocationName(String value) =>
      _is.ColumnValue(
        table.pickupLocationName,
        value,
      );

  _is.ColumnValue<String, String> dropLocationName(String value) =>
      _is.ColumnValue(
        table.dropLocationName,
        value,
      );

  _is.ColumnValue<double, double> distanceKm(double value) => _is.ColumnValue(
    table.distanceKm,
    value,
  );

  _is.ColumnValue<String, String> estimatesJson(String value) =>
      _is.ColumnValue(
        table.estimatesJson,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideQuoteTable extends _is.Table<int?> {
  RideQuoteTable({super.tableRelation}) : super(tableName: 'ride_quote') {
    updateTable = RideQuoteUpdateTable(this);
    externalId = _is.ColumnString(
      'externalId',
      this,
    );
    pickupLocationName = _is.ColumnString(
      'pickupLocationName',
      this,
    );
    dropLocationName = _is.ColumnString(
      'dropLocationName',
      this,
    );
    distanceKm = _is.ColumnDouble(
      'distanceKm',
      this,
    );
    estimatesJson = _is.ColumnString(
      'estimatesJson',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final RideQuoteUpdateTable updateTable;

  late final _is.ColumnString externalId;

  late final _is.ColumnString pickupLocationName;

  late final _is.ColumnString dropLocationName;

  late final _is.ColumnDouble distanceKm;

  late final _is.ColumnString estimatesJson;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    externalId,
    pickupLocationName,
    dropLocationName,
    distanceKm,
    estimatesJson,
    expiresAt,
    createdAt,
  ];
}

class RideQuoteInclude extends _is.IncludeObject {
  RideQuoteInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideQuote.t;
}

class RideQuoteIncludeList extends _is.IncludeList {
  RideQuoteIncludeList._({
    _is.WhereExpressionBuilder<RideQuoteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideQuote.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideQuote.t;
}

class RideQuoteRepository {
  const RideQuoteRepository._();

  /// Returns a list of [RideQuote]s matching the given query parameters.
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
  Future<List<RideQuote>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideQuoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideQuoteTable>? orderBy,
    _is.OrderByListBuilder<RideQuoteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideQuote>(
      where: where?.call(RideQuote.t),
      orderBy: orderBy?.call(RideQuote.t),
      orderByList: orderByList?.call(RideQuote.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideQuote]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideQuote.t`.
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
  _ida.Stream<List<RideQuote>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideQuoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideQuoteTable>? orderBy,
    _is.OrderByListBuilder<RideQuoteTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideQuote>(
      where: where?.call(RideQuote.t),
      orderBy: orderBy?.call(RideQuote.t),
      orderByList: orderByList?.call(RideQuote.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideQuote] matching the given query parameters.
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
  Future<RideQuote?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideQuoteTable>? where,
    int? offset,
    _is.OrderByBuilder<RideQuoteTable>? orderBy,
    _is.OrderByListBuilder<RideQuoteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideQuote>(
      where: where?.call(RideQuote.t),
      orderBy: orderBy?.call(RideQuote.t),
      orderByList: orderByList?.call(RideQuote.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideQuote] by its [id] or null if no such row exists.
  Future<RideQuote?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideQuote>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideQuote]s in the list and returns the inserted rows.
  ///
  /// The returned [RideQuote]s will have their `id` fields set.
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
  Future<List<RideQuote>> insert(
    _is.DatabaseSession session,
    List<RideQuote> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideQuote>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideQuote] and returns the inserted row.
  ///
  /// The returned [RideQuote] will have its `id` field set.
  Future<RideQuote> insertRow(
    _is.DatabaseSession session,
    RideQuote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideQuote>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideQuote]s in the list and returns the resulting rows.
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
  /// The returned [RideQuote]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideQuote>> upsert(
    _is.DatabaseSession session,
    List<RideQuote> rows, {
    required _is.ColumnSelections<RideQuoteTable> conflictColumns,
    _is.ColumnSelections<RideQuoteTable>? updateColumns,
    _is.WhereExpressionBuilder<RideQuoteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideQuote>(
      rows,
      conflictColumns: conflictColumns(RideQuote.t),
      updateColumns: updateColumns?.call(RideQuote.t),
      updateWhere: updateWhere?.call(RideQuote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideQuote] and returns the resulting row.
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
  /// The returned [RideQuote] will have its `id` field set.
  Future<RideQuote?> upsertRow(
    _is.DatabaseSession session,
    RideQuote row, {
    required _is.ColumnSelections<RideQuoteTable> conflictColumns,
    _is.ColumnSelections<RideQuoteTable>? updateColumns,
    _is.WhereExpressionBuilder<RideQuoteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideQuote>(
      row,
      conflictColumns: conflictColumns(RideQuote.t),
      updateColumns: updateColumns?.call(RideQuote.t),
      updateWhere: updateWhere?.call(RideQuote.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideQuote]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideQuote>> update(
    _is.DatabaseSession session,
    List<RideQuote> rows, {
    _is.ColumnSelections<RideQuoteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideQuote>(
      rows,
      columns: columns?.call(RideQuote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideQuote]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideQuote> updateRow(
    _is.DatabaseSession session,
    RideQuote row, {
    _is.ColumnSelections<RideQuoteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideQuote>(
      row,
      columns: columns?.call(RideQuote.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideQuote] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideQuote?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideQuoteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideQuote>(
      id,
      columnValues: columnValues(RideQuote.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideQuote]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideQuote>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideQuoteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideQuoteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideQuoteTable>? orderBy,
    _is.OrderByListBuilder<RideQuoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideQuote>(
      columnValues: columnValues(RideQuote.t.updateTable),
      where: where(RideQuote.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideQuote.t),
      orderByList: orderByList?.call(RideQuote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideQuote]s in the list and returns the deleted rows.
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
  Future<List<RideQuote>> delete(
    _is.DatabaseSession session,
    List<RideQuote> rows, {
    _is.OrderByBuilder<RideQuoteTable>? orderBy,
    _is.OrderByListBuilder<RideQuoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideQuote>(
      rows,
      orderBy: orderBy?.call(RideQuote.t),
      orderByList: orderByList?.call(RideQuote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideQuote].
  Future<RideQuote> deleteRow(
    _is.DatabaseSession session,
    RideQuote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideQuote>(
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
  Future<List<RideQuote>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideQuoteTable> where,
    _is.OrderByBuilder<RideQuoteTable>? orderBy,
    _is.OrderByListBuilder<RideQuoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideQuote>(
      where: where(RideQuote.t),
      orderBy: orderBy?.call(RideQuote.t),
      orderByList: orderByList?.call(RideQuote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideQuoteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideQuote>(
      where: where?.call(RideQuote.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideQuote] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideQuoteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideQuote>(
      where: where(RideQuote.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
