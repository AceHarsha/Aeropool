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

abstract class RideVehicle
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideVehicle._({
    this.id,
    required this.code,
    required this.name,
    required this.capacity,
    required this.baseFarePaise,
    required this.perKmPaise,
    int? platformFeePaise,
    required this.waitMinutes,
  }) : platformFeePaise = platformFeePaise ?? 0;

  factory RideVehicle({
    int? id,
    required String code,
    required String name,
    required int capacity,
    required int baseFarePaise,
    required int perKmPaise,
    int? platformFeePaise,
    required int waitMinutes,
  }) = _RideVehicleImpl;

  factory RideVehicle.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideVehicle(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      capacity: jsonSerialization['capacity'] as int,
      baseFarePaise: jsonSerialization['baseFarePaise'] as int,
      perKmPaise: jsonSerialization['perKmPaise'] as int,
      platformFeePaise: jsonSerialization['platformFeePaise'] as int?,
      waitMinutes: jsonSerialization['waitMinutes'] as int,
    );
  }

  static final t = RideVehicleTable();

  static const db = RideVehicleRepository._();

  @override
  int? id;

  String code;

  String name;

  int capacity;

  int baseFarePaise;

  int perKmPaise;

  int platformFeePaise;

  int waitMinutes;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideVehicle]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideVehicle copyWith({
    int? id,
    String? code,
    String? name,
    int? capacity,
    int? baseFarePaise,
    int? perKmPaise,
    int? platformFeePaise,
    int? waitMinutes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideVehicle',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'capacity': capacity,
      'baseFarePaise': baseFarePaise,
      'perKmPaise': perKmPaise,
      'platformFeePaise': platformFeePaise,
      'waitMinutes': waitMinutes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideVehicle',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'capacity': capacity,
      'baseFarePaise': baseFarePaise,
      'perKmPaise': perKmPaise,
      'platformFeePaise': platformFeePaise,
      'waitMinutes': waitMinutes,
    };
  }

  static RideVehicleInclude include() {
    return RideVehicleInclude._();
  }

  static RideVehicleIncludeList includeList({
    _is.WhereExpressionBuilder<RideVehicleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideVehicleTable>? orderBy,
    _is.OrderByListBuilder<RideVehicleTable>? orderByList,
    RideVehicleInclude? include,
  }) {
    return RideVehicleIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideVehicle.t),
      orderByList: orderByList?.call(RideVehicle.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideVehicleImpl extends RideVehicle {
  _RideVehicleImpl({
    int? id,
    required String code,
    required String name,
    required int capacity,
    required int baseFarePaise,
    required int perKmPaise,
    int? platformFeePaise,
    required int waitMinutes,
  }) : super._(
         id: id,
         code: code,
         name: name,
         capacity: capacity,
         baseFarePaise: baseFarePaise,
         perKmPaise: perKmPaise,
         platformFeePaise: platformFeePaise,
         waitMinutes: waitMinutes,
       );

  /// Returns a shallow copy of this [RideVehicle]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideVehicle copyWith({
    Object? id = _Undefined,
    String? code,
    String? name,
    int? capacity,
    int? baseFarePaise,
    int? perKmPaise,
    int? platformFeePaise,
    int? waitMinutes,
  }) {
    return RideVehicle(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      capacity: capacity ?? this.capacity,
      baseFarePaise: baseFarePaise ?? this.baseFarePaise,
      perKmPaise: perKmPaise ?? this.perKmPaise,
      platformFeePaise: platformFeePaise ?? this.platformFeePaise,
      waitMinutes: waitMinutes ?? this.waitMinutes,
    );
  }
}

class RideVehicleUpdateTable extends _is.UpdateTable<RideVehicleTable> {
  RideVehicleUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<int, int> capacity(int value) => _is.ColumnValue(
    table.capacity,
    value,
  );

  _is.ColumnValue<int, int> baseFarePaise(int value) => _is.ColumnValue(
    table.baseFarePaise,
    value,
  );

  _is.ColumnValue<int, int> perKmPaise(int value) => _is.ColumnValue(
    table.perKmPaise,
    value,
  );

  _is.ColumnValue<int, int> platformFeePaise(int value) => _is.ColumnValue(
    table.platformFeePaise,
    value,
  );

  _is.ColumnValue<int, int> waitMinutes(int value) => _is.ColumnValue(
    table.waitMinutes,
    value,
  );
}

class RideVehicleTable extends _is.Table<int?> {
  RideVehicleTable({super.tableRelation}) : super(tableName: 'ride_vehicle') {
    updateTable = RideVehicleUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    capacity = _is.ColumnInt(
      'capacity',
      this,
    );
    baseFarePaise = _is.ColumnInt(
      'baseFarePaise',
      this,
    );
    perKmPaise = _is.ColumnInt(
      'perKmPaise',
      this,
    );
    platformFeePaise = _is.ColumnInt(
      'platformFeePaise',
      this,
      hasDefault: true,
    );
    waitMinutes = _is.ColumnInt(
      'waitMinutes',
      this,
    );
  }

  late final RideVehicleUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnString name;

  late final _is.ColumnInt capacity;

  late final _is.ColumnInt baseFarePaise;

  late final _is.ColumnInt perKmPaise;

  late final _is.ColumnInt platformFeePaise;

  late final _is.ColumnInt waitMinutes;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    name,
    capacity,
    baseFarePaise,
    perKmPaise,
    platformFeePaise,
    waitMinutes,
  ];
}

class RideVehicleInclude extends _is.IncludeObject {
  RideVehicleInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideVehicle.t;
}

class RideVehicleIncludeList extends _is.IncludeList {
  RideVehicleIncludeList._({
    _is.WhereExpressionBuilder<RideVehicleTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideVehicle.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideVehicle.t;
}

class RideVehicleRepository {
  const RideVehicleRepository._();

  /// Returns a list of [RideVehicle]s matching the given query parameters.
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
  Future<List<RideVehicle>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideVehicleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideVehicleTable>? orderBy,
    _is.OrderByListBuilder<RideVehicleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideVehicle>(
      where: where?.call(RideVehicle.t),
      orderBy: orderBy?.call(RideVehicle.t),
      orderByList: orderByList?.call(RideVehicle.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideVehicle]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideVehicle.t`.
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
  _ida.Stream<List<RideVehicle>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideVehicleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideVehicleTable>? orderBy,
    _is.OrderByListBuilder<RideVehicleTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideVehicle>(
      where: where?.call(RideVehicle.t),
      orderBy: orderBy?.call(RideVehicle.t),
      orderByList: orderByList?.call(RideVehicle.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideVehicle] matching the given query parameters.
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
  Future<RideVehicle?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideVehicleTable>? where,
    int? offset,
    _is.OrderByBuilder<RideVehicleTable>? orderBy,
    _is.OrderByListBuilder<RideVehicleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideVehicle>(
      where: where?.call(RideVehicle.t),
      orderBy: orderBy?.call(RideVehicle.t),
      orderByList: orderByList?.call(RideVehicle.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideVehicle] by its [id] or null if no such row exists.
  Future<RideVehicle?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideVehicle>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideVehicle]s in the list and returns the inserted rows.
  ///
  /// The returned [RideVehicle]s will have their `id` fields set.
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
  Future<List<RideVehicle>> insert(
    _is.DatabaseSession session,
    List<RideVehicle> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideVehicle>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideVehicle] and returns the inserted row.
  ///
  /// The returned [RideVehicle] will have its `id` field set.
  Future<RideVehicle> insertRow(
    _is.DatabaseSession session,
    RideVehicle row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideVehicle>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideVehicle]s in the list and returns the resulting rows.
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
  /// The returned [RideVehicle]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideVehicle>> upsert(
    _is.DatabaseSession session,
    List<RideVehicle> rows, {
    required _is.ColumnSelections<RideVehicleTable> conflictColumns,
    _is.ColumnSelections<RideVehicleTable>? updateColumns,
    _is.WhereExpressionBuilder<RideVehicleTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideVehicle>(
      rows,
      conflictColumns: conflictColumns(RideVehicle.t),
      updateColumns: updateColumns?.call(RideVehicle.t),
      updateWhere: updateWhere?.call(RideVehicle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideVehicle] and returns the resulting row.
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
  /// The returned [RideVehicle] will have its `id` field set.
  Future<RideVehicle?> upsertRow(
    _is.DatabaseSession session,
    RideVehicle row, {
    required _is.ColumnSelections<RideVehicleTable> conflictColumns,
    _is.ColumnSelections<RideVehicleTable>? updateColumns,
    _is.WhereExpressionBuilder<RideVehicleTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideVehicle>(
      row,
      conflictColumns: conflictColumns(RideVehicle.t),
      updateColumns: updateColumns?.call(RideVehicle.t),
      updateWhere: updateWhere?.call(RideVehicle.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideVehicle]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideVehicle>> update(
    _is.DatabaseSession session,
    List<RideVehicle> rows, {
    _is.ColumnSelections<RideVehicleTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideVehicle>(
      rows,
      columns: columns?.call(RideVehicle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideVehicle]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideVehicle> updateRow(
    _is.DatabaseSession session,
    RideVehicle row, {
    _is.ColumnSelections<RideVehicleTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideVehicle>(
      row,
      columns: columns?.call(RideVehicle.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideVehicle] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideVehicle?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideVehicleUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideVehicle>(
      id,
      columnValues: columnValues(RideVehicle.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideVehicle]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideVehicle>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideVehicleUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideVehicleTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideVehicleTable>? orderBy,
    _is.OrderByListBuilder<RideVehicleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideVehicle>(
      columnValues: columnValues(RideVehicle.t.updateTable),
      where: where(RideVehicle.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideVehicle.t),
      orderByList: orderByList?.call(RideVehicle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideVehicle]s in the list and returns the deleted rows.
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
  Future<List<RideVehicle>> delete(
    _is.DatabaseSession session,
    List<RideVehicle> rows, {
    _is.OrderByBuilder<RideVehicleTable>? orderBy,
    _is.OrderByListBuilder<RideVehicleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideVehicle>(
      rows,
      orderBy: orderBy?.call(RideVehicle.t),
      orderByList: orderByList?.call(RideVehicle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideVehicle].
  Future<RideVehicle> deleteRow(
    _is.DatabaseSession session,
    RideVehicle row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideVehicle>(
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
  Future<List<RideVehicle>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideVehicleTable> where,
    _is.OrderByBuilder<RideVehicleTable>? orderBy,
    _is.OrderByListBuilder<RideVehicleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideVehicle>(
      where: where(RideVehicle.t),
      orderBy: orderBy?.call(RideVehicle.t),
      orderByList: orderByList?.call(RideVehicle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideVehicleTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideVehicle>(
      where: where?.call(RideVehicle.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideVehicle] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideVehicleTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideVehicle>(
      where: where(RideVehicle.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
