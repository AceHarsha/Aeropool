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

abstract class DemoClockState
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DemoClockState._({
    this.id,
    required this.singletonKey,
    required this.mockNow,
    String? activeScenario,
    bool? isClockAdvanced,
    DateTime? updatedAt,
  }) : activeScenario = activeScenario ?? 'SUCCESSFUL_POOL',
       isClockAdvanced = isClockAdvanced ?? false,
       updatedAt = updatedAt ?? DateTime.now();

  factory DemoClockState({
    int? id,
    required String singletonKey,
    required DateTime mockNow,
    String? activeScenario,
    bool? isClockAdvanced,
    DateTime? updatedAt,
  }) = _DemoClockStateImpl;

  factory DemoClockState.fromJson(Map<String, dynamic> jsonSerialization) {
    return DemoClockState(
      id: jsonSerialization['id'] as int?,
      singletonKey: jsonSerialization['singletonKey'] as String,
      mockNow: _is.DateTimeJsonExtension.fromJson(jsonSerialization['mockNow']),
      activeScenario: jsonSerialization['activeScenario'] as String?,
      isClockAdvanced: jsonSerialization['isClockAdvanced'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isClockAdvanced'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = DemoClockStateTable();

  static const db = DemoClockStateRepository._();

  @override
  int? id;

  String singletonKey;

  DateTime mockNow;

  String activeScenario;

  bool isClockAdvanced;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DemoClockState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DemoClockState copyWith({
    int? id,
    String? singletonKey,
    DateTime? mockNow,
    String? activeScenario,
    bool? isClockAdvanced,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoClockState',
      if (id != null) 'id': id,
      'singletonKey': singletonKey,
      'mockNow': mockNow.toJson(),
      'activeScenario': activeScenario,
      'isClockAdvanced': isClockAdvanced,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoClockState',
      if (id != null) 'id': id,
      'singletonKey': singletonKey,
      'mockNow': mockNow.toJson(),
      'activeScenario': activeScenario,
      'isClockAdvanced': isClockAdvanced,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static DemoClockStateInclude include() {
    return DemoClockStateInclude._();
  }

  static DemoClockStateIncludeList includeList({
    _is.WhereExpressionBuilder<DemoClockStateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DemoClockStateTable>? orderBy,
    _is.OrderByListBuilder<DemoClockStateTable>? orderByList,
    DemoClockStateInclude? include,
  }) {
    return DemoClockStateIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DemoClockState.t),
      orderByList: orderByList?.call(DemoClockState.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DemoClockStateImpl extends DemoClockState {
  _DemoClockStateImpl({
    int? id,
    required String singletonKey,
    required DateTime mockNow,
    String? activeScenario,
    bool? isClockAdvanced,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         singletonKey: singletonKey,
         mockNow: mockNow,
         activeScenario: activeScenario,
         isClockAdvanced: isClockAdvanced,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DemoClockState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DemoClockState copyWith({
    Object? id = _Undefined,
    String? singletonKey,
    DateTime? mockNow,
    String? activeScenario,
    bool? isClockAdvanced,
    DateTime? updatedAt,
  }) {
    return DemoClockState(
      id: id is int? ? id : this.id,
      singletonKey: singletonKey ?? this.singletonKey,
      mockNow: mockNow ?? this.mockNow,
      activeScenario: activeScenario ?? this.activeScenario,
      isClockAdvanced: isClockAdvanced ?? this.isClockAdvanced,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class DemoClockStateUpdateTable extends _is.UpdateTable<DemoClockStateTable> {
  DemoClockStateUpdateTable(super.table);

  _is.ColumnValue<String, String> singletonKey(String value) => _is.ColumnValue(
    table.singletonKey,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> mockNow(DateTime value) =>
      _is.ColumnValue(
        table.mockNow,
        value,
      );

  _is.ColumnValue<String, String> activeScenario(String value) =>
      _is.ColumnValue(
        table.activeScenario,
        value,
      );

  _is.ColumnValue<bool, bool> isClockAdvanced(bool value) => _is.ColumnValue(
    table.isClockAdvanced,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class DemoClockStateTable extends _is.Table<int?> {
  DemoClockStateTable({super.tableRelation})
    : super(tableName: 'demo_clock_state') {
    updateTable = DemoClockStateUpdateTable(this);
    singletonKey = _is.ColumnString(
      'singletonKey',
      this,
    );
    mockNow = _is.ColumnDateTime(
      'mockNow',
      this,
    );
    activeScenario = _is.ColumnString(
      'activeScenario',
      this,
      hasDefault: true,
    );
    isClockAdvanced = _is.ColumnBool(
      'isClockAdvanced',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final DemoClockStateUpdateTable updateTable;

  late final _is.ColumnString singletonKey;

  late final _is.ColumnDateTime mockNow;

  late final _is.ColumnString activeScenario;

  late final _is.ColumnBool isClockAdvanced;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    singletonKey,
    mockNow,
    activeScenario,
    isClockAdvanced,
    updatedAt,
  ];
}

class DemoClockStateInclude extends _is.IncludeObject {
  DemoClockStateInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DemoClockState.t;
}

class DemoClockStateIncludeList extends _is.IncludeList {
  DemoClockStateIncludeList._({
    _is.WhereExpressionBuilder<DemoClockStateTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DemoClockState.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DemoClockState.t;
}

class DemoClockStateRepository {
  const DemoClockStateRepository._();

  /// Returns a list of [DemoClockState]s matching the given query parameters.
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
  Future<List<DemoClockState>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DemoClockStateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DemoClockStateTable>? orderBy,
    _is.OrderByListBuilder<DemoClockStateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DemoClockState>(
      where: where?.call(DemoClockState.t),
      orderBy: orderBy?.call(DemoClockState.t),
      orderByList: orderByList?.call(DemoClockState.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DemoClockState]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DemoClockState.t`.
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
  _ida.Stream<List<DemoClockState>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DemoClockStateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DemoClockStateTable>? orderBy,
    _is.OrderByListBuilder<DemoClockStateTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DemoClockState>(
      where: where?.call(DemoClockState.t),
      orderBy: orderBy?.call(DemoClockState.t),
      orderByList: orderByList?.call(DemoClockState.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DemoClockState] matching the given query parameters.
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
  Future<DemoClockState?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DemoClockStateTable>? where,
    int? offset,
    _is.OrderByBuilder<DemoClockStateTable>? orderBy,
    _is.OrderByListBuilder<DemoClockStateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DemoClockState>(
      where: where?.call(DemoClockState.t),
      orderBy: orderBy?.call(DemoClockState.t),
      orderByList: orderByList?.call(DemoClockState.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DemoClockState] by its [id] or null if no such row exists.
  Future<DemoClockState?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DemoClockState>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DemoClockState]s in the list and returns the inserted rows.
  ///
  /// The returned [DemoClockState]s will have their `id` fields set.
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
  Future<List<DemoClockState>> insert(
    _is.DatabaseSession session,
    List<DemoClockState> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DemoClockState>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DemoClockState] and returns the inserted row.
  ///
  /// The returned [DemoClockState] will have its `id` field set.
  Future<DemoClockState> insertRow(
    _is.DatabaseSession session,
    DemoClockState row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DemoClockState>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DemoClockState]s in the list and returns the resulting rows.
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
  /// The returned [DemoClockState]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DemoClockState>> upsert(
    _is.DatabaseSession session,
    List<DemoClockState> rows, {
    required _is.ColumnSelections<DemoClockStateTable> conflictColumns,
    _is.ColumnSelections<DemoClockStateTable>? updateColumns,
    _is.WhereExpressionBuilder<DemoClockStateTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DemoClockState>(
      rows,
      conflictColumns: conflictColumns(DemoClockState.t),
      updateColumns: updateColumns?.call(DemoClockState.t),
      updateWhere: updateWhere?.call(DemoClockState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DemoClockState] and returns the resulting row.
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
  /// The returned [DemoClockState] will have its `id` field set.
  Future<DemoClockState?> upsertRow(
    _is.DatabaseSession session,
    DemoClockState row, {
    required _is.ColumnSelections<DemoClockStateTable> conflictColumns,
    _is.ColumnSelections<DemoClockStateTable>? updateColumns,
    _is.WhereExpressionBuilder<DemoClockStateTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DemoClockState>(
      row,
      conflictColumns: conflictColumns(DemoClockState.t),
      updateColumns: updateColumns?.call(DemoClockState.t),
      updateWhere: updateWhere?.call(DemoClockState.t),
      transaction: transaction,
    );
  }

  /// Updates all [DemoClockState]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DemoClockState>> update(
    _is.DatabaseSession session,
    List<DemoClockState> rows, {
    _is.ColumnSelections<DemoClockStateTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DemoClockState>(
      rows,
      columns: columns?.call(DemoClockState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DemoClockState]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DemoClockState> updateRow(
    _is.DatabaseSession session,
    DemoClockState row, {
    _is.ColumnSelections<DemoClockStateTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DemoClockState>(
      row,
      columns: columns?.call(DemoClockState.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DemoClockState] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DemoClockState?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DemoClockStateUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DemoClockState>(
      id,
      columnValues: columnValues(DemoClockState.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DemoClockState]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DemoClockState>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DemoClockStateUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DemoClockStateTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DemoClockStateTable>? orderBy,
    _is.OrderByListBuilder<DemoClockStateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DemoClockState>(
      columnValues: columnValues(DemoClockState.t.updateTable),
      where: where(DemoClockState.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DemoClockState.t),
      orderByList: orderByList?.call(DemoClockState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DemoClockState]s in the list and returns the deleted rows.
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
  Future<List<DemoClockState>> delete(
    _is.DatabaseSession session,
    List<DemoClockState> rows, {
    _is.OrderByBuilder<DemoClockStateTable>? orderBy,
    _is.OrderByListBuilder<DemoClockStateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DemoClockState>(
      rows,
      orderBy: orderBy?.call(DemoClockState.t),
      orderByList: orderByList?.call(DemoClockState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DemoClockState].
  Future<DemoClockState> deleteRow(
    _is.DatabaseSession session,
    DemoClockState row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DemoClockState>(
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
  Future<List<DemoClockState>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DemoClockStateTable> where,
    _is.OrderByBuilder<DemoClockStateTable>? orderBy,
    _is.OrderByListBuilder<DemoClockStateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DemoClockState>(
      where: where(DemoClockState.t),
      orderBy: orderBy?.call(DemoClockState.t),
      orderByList: orderByList?.call(DemoClockState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DemoClockStateTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DemoClockState>(
      where: where?.call(DemoClockState.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DemoClockState] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DemoClockStateTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DemoClockState>(
      where: where(DemoClockState.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
