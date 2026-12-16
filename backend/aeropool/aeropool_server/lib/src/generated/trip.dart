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

abstract class Trip implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Trip._({
    this.id,
    required this.externalId,
    required this.userRowId,
    required this.flightRowId,
    required this.userId,
    required this.flightId,
    required this.destinationZoneId,
    required this.luggageSize,
    required this.genderPreference,
    required this.plannedAt,
    required this.guaranteeCutoffAt,
    required this.guaranteeEligible,
    String? status,
    DateTime? createdAt,
  }) : status = status ?? 'ACTIVE',
       createdAt = createdAt ?? DateTime.now();

  factory Trip({
    int? id,
    required String externalId,
    required int userRowId,
    required int flightRowId,
    required String userId,
    required String flightId,
    required String destinationZoneId,
    required String luggageSize,
    required String genderPreference,
    required DateTime plannedAt,
    required DateTime guaranteeCutoffAt,
    required bool guaranteeEligible,
    String? status,
    DateTime? createdAt,
  }) = _TripImpl;

  factory Trip.fromJson(Map<String, dynamic> jsonSerialization) {
    return Trip(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      userRowId: jsonSerialization['userRowId'] as int,
      flightRowId: jsonSerialization['flightRowId'] as int,
      userId: jsonSerialization['userId'] as String,
      flightId: jsonSerialization['flightId'] as String,
      destinationZoneId: jsonSerialization['destinationZoneId'] as String,
      luggageSize: jsonSerialization['luggageSize'] as String,
      genderPreference: jsonSerialization['genderPreference'] as String,
      plannedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['plannedAt'],
      ),
      guaranteeCutoffAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['guaranteeCutoffAt'],
      ),
      guaranteeEligible: _is.BoolJsonExtension.fromJson(
        jsonSerialization['guaranteeEligible'],
      ),
      status: jsonSerialization['status'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = TripTable();

  static const db = TripRepository._();

  @override
  int? id;

  String externalId;

  int userRowId;

  int flightRowId;

  String userId;

  String flightId;

  String destinationZoneId;

  String luggageSize;

  String genderPreference;

  DateTime plannedAt;

  DateTime guaranteeCutoffAt;

  bool guaranteeEligible;

  String status;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Trip]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Trip copyWith({
    int? id,
    String? externalId,
    int? userRowId,
    int? flightRowId,
    String? userId,
    String? flightId,
    String? destinationZoneId,
    String? luggageSize,
    String? genderPreference,
    DateTime? plannedAt,
    DateTime? guaranteeCutoffAt,
    bool? guaranteeEligible,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Trip',
      if (id != null) 'id': id,
      'externalId': externalId,
      'userRowId': userRowId,
      'flightRowId': flightRowId,
      'userId': userId,
      'flightId': flightId,
      'destinationZoneId': destinationZoneId,
      'luggageSize': luggageSize,
      'genderPreference': genderPreference,
      'plannedAt': plannedAt.toJson(),
      'guaranteeCutoffAt': guaranteeCutoffAt.toJson(),
      'guaranteeEligible': guaranteeEligible,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Trip',
      if (id != null) 'id': id,
      'externalId': externalId,
      'userRowId': userRowId,
      'flightRowId': flightRowId,
      'userId': userId,
      'flightId': flightId,
      'destinationZoneId': destinationZoneId,
      'luggageSize': luggageSize,
      'genderPreference': genderPreference,
      'plannedAt': plannedAt.toJson(),
      'guaranteeCutoffAt': guaranteeCutoffAt.toJson(),
      'guaranteeEligible': guaranteeEligible,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  static TripInclude include() {
    return TripInclude._();
  }

  static TripIncludeList includeList({
    _is.WhereExpressionBuilder<TripTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    TripInclude? include,
  }) {
    return TripIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TripImpl extends Trip {
  _TripImpl({
    int? id,
    required String externalId,
    required int userRowId,
    required int flightRowId,
    required String userId,
    required String flightId,
    required String destinationZoneId,
    required String luggageSize,
    required String genderPreference,
    required DateTime plannedAt,
    required DateTime guaranteeCutoffAt,
    required bool guaranteeEligible,
    String? status,
    DateTime? createdAt,
  }) : super._(
         id: id,
         externalId: externalId,
         userRowId: userRowId,
         flightRowId: flightRowId,
         userId: userId,
         flightId: flightId,
         destinationZoneId: destinationZoneId,
         luggageSize: luggageSize,
         genderPreference: genderPreference,
         plannedAt: plannedAt,
         guaranteeCutoffAt: guaranteeCutoffAt,
         guaranteeEligible: guaranteeEligible,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Trip]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Trip copyWith({
    Object? id = _Undefined,
    String? externalId,
    int? userRowId,
    int? flightRowId,
    String? userId,
    String? flightId,
    String? destinationZoneId,
    String? luggageSize,
    String? genderPreference,
    DateTime? plannedAt,
    DateTime? guaranteeCutoffAt,
    bool? guaranteeEligible,
    String? status,
    DateTime? createdAt,
  }) {
    return Trip(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      userRowId: userRowId ?? this.userRowId,
      flightRowId: flightRowId ?? this.flightRowId,
      userId: userId ?? this.userId,
      flightId: flightId ?? this.flightId,
      destinationZoneId: destinationZoneId ?? this.destinationZoneId,
      luggageSize: luggageSize ?? this.luggageSize,
      genderPreference: genderPreference ?? this.genderPreference,
      plannedAt: plannedAt ?? this.plannedAt,
      guaranteeCutoffAt: guaranteeCutoffAt ?? this.guaranteeCutoffAt,
      guaranteeEligible: guaranteeEligible ?? this.guaranteeEligible,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class TripUpdateTable extends _is.UpdateTable<TripTable> {
  TripUpdateTable(super.table);

  _is.ColumnValue<String, String> externalId(String value) => _is.ColumnValue(
    table.externalId,
    value,
  );

  _is.ColumnValue<int, int> userRowId(int value) => _is.ColumnValue(
    table.userRowId,
    value,
  );

  _is.ColumnValue<int, int> flightRowId(int value) => _is.ColumnValue(
    table.flightRowId,
    value,
  );

  _is.ColumnValue<String, String> userId(String value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> flightId(String value) => _is.ColumnValue(
    table.flightId,
    value,
  );

  _is.ColumnValue<String, String> destinationZoneId(String value) =>
      _is.ColumnValue(
        table.destinationZoneId,
        value,
      );

  _is.ColumnValue<String, String> luggageSize(String value) => _is.ColumnValue(
    table.luggageSize,
    value,
  );

  _is.ColumnValue<String, String> genderPreference(String value) =>
      _is.ColumnValue(
        table.genderPreference,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> plannedAt(DateTime value) =>
      _is.ColumnValue(
        table.plannedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> guaranteeCutoffAt(DateTime value) =>
      _is.ColumnValue(
        table.guaranteeCutoffAt,
        value,
      );

  _is.ColumnValue<bool, bool> guaranteeEligible(bool value) => _is.ColumnValue(
    table.guaranteeEligible,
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

class TripTable extends _is.Table<int?> {
  TripTable({super.tableRelation}) : super(tableName: 'trip') {
    updateTable = TripUpdateTable(this);
    externalId = _is.ColumnString(
      'externalId',
      this,
    );
    userRowId = _is.ColumnInt(
      'userRowId',
      this,
    );
    flightRowId = _is.ColumnInt(
      'flightRowId',
      this,
    );
    userId = _is.ColumnString(
      'userId',
      this,
    );
    flightId = _is.ColumnString(
      'flightId',
      this,
    );
    destinationZoneId = _is.ColumnString(
      'destinationZoneId',
      this,
    );
    luggageSize = _is.ColumnString(
      'luggageSize',
      this,
    );
    genderPreference = _is.ColumnString(
      'genderPreference',
      this,
    );
    plannedAt = _is.ColumnDateTime(
      'plannedAt',
      this,
    );
    guaranteeCutoffAt = _is.ColumnDateTime(
      'guaranteeCutoffAt',
      this,
    );
    guaranteeEligible = _is.ColumnBool(
      'guaranteeEligible',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final TripUpdateTable updateTable;

  late final _is.ColumnString externalId;

  late final _is.ColumnInt userRowId;

  late final _is.ColumnInt flightRowId;

  late final _is.ColumnString userId;

  late final _is.ColumnString flightId;

  late final _is.ColumnString destinationZoneId;

  late final _is.ColumnString luggageSize;

  late final _is.ColumnString genderPreference;

  late final _is.ColumnDateTime plannedAt;

  late final _is.ColumnDateTime guaranteeCutoffAt;

  late final _is.ColumnBool guaranteeEligible;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    externalId,
    userRowId,
    flightRowId,
    userId,
    flightId,
    destinationZoneId,
    luggageSize,
    genderPreference,
    plannedAt,
    guaranteeCutoffAt,
    guaranteeEligible,
    status,
    createdAt,
  ];
}

class TripInclude extends _is.IncludeObject {
  TripInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Trip.t;
}

class TripIncludeList extends _is.IncludeList {
  TripIncludeList._({
    _is.WhereExpressionBuilder<TripTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Trip.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Trip.t;
}

class TripRepository {
  const TripRepository._();

  /// Returns a list of [Trip]s matching the given query parameters.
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
  Future<List<Trip>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Trip>(
      where: where?.call(Trip.t),
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Trip]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Trip.t`.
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
  _ida.Stream<List<Trip>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Trip>(
      where: where?.call(Trip.t),
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Trip] matching the given query parameters.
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
  Future<Trip?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripTable>? where,
    int? offset,
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Trip>(
      where: where?.call(Trip.t),
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Trip] by its [id] or null if no such row exists.
  Future<Trip?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Trip>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Trip]s in the list and returns the inserted rows.
  ///
  /// The returned [Trip]s will have their `id` fields set.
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
  Future<List<Trip>> insert(
    _is.DatabaseSession session,
    List<Trip> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Trip>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Trip] and returns the inserted row.
  ///
  /// The returned [Trip] will have its `id` field set.
  Future<Trip> insertRow(
    _is.DatabaseSession session,
    Trip row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Trip>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Trip]s in the list and returns the resulting rows.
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
  /// The returned [Trip]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Trip>> upsert(
    _is.DatabaseSession session,
    List<Trip> rows, {
    required _is.ColumnSelections<TripTable> conflictColumns,
    _is.ColumnSelections<TripTable>? updateColumns,
    _is.WhereExpressionBuilder<TripTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Trip>(
      rows,
      conflictColumns: conflictColumns(Trip.t),
      updateColumns: updateColumns?.call(Trip.t),
      updateWhere: updateWhere?.call(Trip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Trip] and returns the resulting row.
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
  /// The returned [Trip] will have its `id` field set.
  Future<Trip?> upsertRow(
    _is.DatabaseSession session,
    Trip row, {
    required _is.ColumnSelections<TripTable> conflictColumns,
    _is.ColumnSelections<TripTable>? updateColumns,
    _is.WhereExpressionBuilder<TripTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Trip>(
      row,
      conflictColumns: conflictColumns(Trip.t),
      updateColumns: updateColumns?.call(Trip.t),
      updateWhere: updateWhere?.call(Trip.t),
      transaction: transaction,
    );
  }

  /// Updates all [Trip]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Trip>> update(
    _is.DatabaseSession session,
    List<Trip> rows, {
    _is.ColumnSelections<TripTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Trip>(
      rows,
      columns: columns?.call(Trip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Trip]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Trip> updateRow(
    _is.DatabaseSession session,
    Trip row, {
    _is.ColumnSelections<TripTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Trip>(
      row,
      columns: columns?.call(Trip.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Trip] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Trip?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TripUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Trip>(
      id,
      columnValues: columnValues(Trip.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Trip]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Trip>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TripUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TripTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Trip>(
      columnValues: columnValues(Trip.t.updateTable),
      where: where(Trip.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Trip]s in the list and returns the deleted rows.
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
  Future<List<Trip>> delete(
    _is.DatabaseSession session,
    List<Trip> rows, {
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Trip>(
      rows,
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Trip].
  Future<Trip> deleteRow(
    _is.DatabaseSession session,
    Trip row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Trip>(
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
  Future<List<Trip>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TripTable> where,
    _is.OrderByBuilder<TripTable>? orderBy,
    _is.OrderByListBuilder<TripTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Trip>(
      where: where(Trip.t),
      orderBy: orderBy?.call(Trip.t),
      orderByList: orderByList?.call(Trip.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Trip>(
      where: where?.call(Trip.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Trip] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TripTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Trip>(
      where: where(Trip.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
