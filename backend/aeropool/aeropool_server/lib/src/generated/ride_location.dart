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

abstract class RideLocation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideLocation._({
    this.id,
    required this.externalId,
    required this.name,
    required this.address,
    required this.area,
    String? city,
    required this.lat,
    required this.lng,
    bool? isPopular,
    DateTime? createdAt,
  }) : city = city ?? 'Delhi NCR',
       isPopular = isPopular ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory RideLocation({
    int? id,
    required String externalId,
    required String name,
    required String address,
    required String area,
    String? city,
    required double lat,
    required double lng,
    bool? isPopular,
    DateTime? createdAt,
  }) = _RideLocationImpl;

  factory RideLocation.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideLocation(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      name: jsonSerialization['name'] as String,
      address: jsonSerialization['address'] as String,
      area: jsonSerialization['area'] as String,
      city: jsonSerialization['city'] as String?,
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lng: (jsonSerialization['lng'] as num).toDouble(),
      isPopular: jsonSerialization['isPopular'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPopular']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RideLocationTable();

  static const db = RideLocationRepository._();

  @override
  int? id;

  String externalId;

  String name;

  String address;

  String area;

  String city;

  double lat;

  double lng;

  bool isPopular;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideLocation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideLocation copyWith({
    int? id,
    String? externalId,
    String? name,
    String? address,
    String? area,
    String? city,
    double? lat,
    double? lng,
    bool? isPopular,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideLocation',
      if (id != null) 'id': id,
      'externalId': externalId,
      'name': name,
      'address': address,
      'area': area,
      'city': city,
      'lat': lat,
      'lng': lng,
      'isPopular': isPopular,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideLocation',
      if (id != null) 'id': id,
      'externalId': externalId,
      'name': name,
      'address': address,
      'area': area,
      'city': city,
      'lat': lat,
      'lng': lng,
      'isPopular': isPopular,
      'createdAt': createdAt.toJson(),
    };
  }

  static RideLocationInclude include() {
    return RideLocationInclude._();
  }

  static RideLocationIncludeList includeList({
    _is.WhereExpressionBuilder<RideLocationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideLocationTable>? orderBy,
    _is.OrderByListBuilder<RideLocationTable>? orderByList,
    RideLocationInclude? include,
  }) {
    return RideLocationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideLocation.t),
      orderByList: orderByList?.call(RideLocation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideLocationImpl extends RideLocation {
  _RideLocationImpl({
    int? id,
    required String externalId,
    required String name,
    required String address,
    required String area,
    String? city,
    required double lat,
    required double lng,
    bool? isPopular,
    DateTime? createdAt,
  }) : super._(
         id: id,
         externalId: externalId,
         name: name,
         address: address,
         area: area,
         city: city,
         lat: lat,
         lng: lng,
         isPopular: isPopular,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideLocation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideLocation copyWith({
    Object? id = _Undefined,
    String? externalId,
    String? name,
    String? address,
    String? area,
    String? city,
    double? lat,
    double? lng,
    bool? isPopular,
    DateTime? createdAt,
  }) {
    return RideLocation(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      name: name ?? this.name,
      address: address ?? this.address,
      area: area ?? this.area,
      city: city ?? this.city,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      isPopular: isPopular ?? this.isPopular,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideLocationUpdateTable extends _is.UpdateTable<RideLocationTable> {
  RideLocationUpdateTable(super.table);

  _is.ColumnValue<String, String> externalId(String value) => _is.ColumnValue(
    table.externalId,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> address(String value) => _is.ColumnValue(
    table.address,
    value,
  );

  _is.ColumnValue<String, String> area(String value) => _is.ColumnValue(
    table.area,
    value,
  );

  _is.ColumnValue<String, String> city(String value) => _is.ColumnValue(
    table.city,
    value,
  );

  _is.ColumnValue<double, double> lat(double value) => _is.ColumnValue(
    table.lat,
    value,
  );

  _is.ColumnValue<double, double> lng(double value) => _is.ColumnValue(
    table.lng,
    value,
  );

  _is.ColumnValue<bool, bool> isPopular(bool value) => _is.ColumnValue(
    table.isPopular,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideLocationTable extends _is.Table<int?> {
  RideLocationTable({super.tableRelation}) : super(tableName: 'ride_location') {
    updateTable = RideLocationUpdateTable(this);
    externalId = _is.ColumnString(
      'externalId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    address = _is.ColumnString(
      'address',
      this,
    );
    area = _is.ColumnString(
      'area',
      this,
    );
    city = _is.ColumnString(
      'city',
      this,
      hasDefault: true,
    );
    lat = _is.ColumnDouble(
      'lat',
      this,
    );
    lng = _is.ColumnDouble(
      'lng',
      this,
    );
    isPopular = _is.ColumnBool(
      'isPopular',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final RideLocationUpdateTable updateTable;

  late final _is.ColumnString externalId;

  late final _is.ColumnString name;

  late final _is.ColumnString address;

  late final _is.ColumnString area;

  late final _is.ColumnString city;

  late final _is.ColumnDouble lat;

  late final _is.ColumnDouble lng;

  late final _is.ColumnBool isPopular;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    externalId,
    name,
    address,
    area,
    city,
    lat,
    lng,
    isPopular,
    createdAt,
  ];
}

class RideLocationInclude extends _is.IncludeObject {
  RideLocationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideLocation.t;
}

class RideLocationIncludeList extends _is.IncludeList {
  RideLocationIncludeList._({
    _is.WhereExpressionBuilder<RideLocationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideLocation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideLocation.t;
}

class RideLocationRepository {
  const RideLocationRepository._();

  /// Returns a list of [RideLocation]s matching the given query parameters.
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
  Future<List<RideLocation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideLocationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideLocationTable>? orderBy,
    _is.OrderByListBuilder<RideLocationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideLocation>(
      where: where?.call(RideLocation.t),
      orderBy: orderBy?.call(RideLocation.t),
      orderByList: orderByList?.call(RideLocation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideLocation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideLocation.t`.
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
  _ida.Stream<List<RideLocation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideLocationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideLocationTable>? orderBy,
    _is.OrderByListBuilder<RideLocationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideLocation>(
      where: where?.call(RideLocation.t),
      orderBy: orderBy?.call(RideLocation.t),
      orderByList: orderByList?.call(RideLocation.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideLocation] matching the given query parameters.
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
  Future<RideLocation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideLocationTable>? where,
    int? offset,
    _is.OrderByBuilder<RideLocationTable>? orderBy,
    _is.OrderByListBuilder<RideLocationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideLocation>(
      where: where?.call(RideLocation.t),
      orderBy: orderBy?.call(RideLocation.t),
      orderByList: orderByList?.call(RideLocation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideLocation] by its [id] or null if no such row exists.
  Future<RideLocation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideLocation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideLocation]s in the list and returns the inserted rows.
  ///
  /// The returned [RideLocation]s will have their `id` fields set.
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
  Future<List<RideLocation>> insert(
    _is.DatabaseSession session,
    List<RideLocation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideLocation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideLocation] and returns the inserted row.
  ///
  /// The returned [RideLocation] will have its `id` field set.
  Future<RideLocation> insertRow(
    _is.DatabaseSession session,
    RideLocation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideLocation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideLocation]s in the list and returns the resulting rows.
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
  /// The returned [RideLocation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideLocation>> upsert(
    _is.DatabaseSession session,
    List<RideLocation> rows, {
    required _is.ColumnSelections<RideLocationTable> conflictColumns,
    _is.ColumnSelections<RideLocationTable>? updateColumns,
    _is.WhereExpressionBuilder<RideLocationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideLocation>(
      rows,
      conflictColumns: conflictColumns(RideLocation.t),
      updateColumns: updateColumns?.call(RideLocation.t),
      updateWhere: updateWhere?.call(RideLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideLocation] and returns the resulting row.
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
  /// The returned [RideLocation] will have its `id` field set.
  Future<RideLocation?> upsertRow(
    _is.DatabaseSession session,
    RideLocation row, {
    required _is.ColumnSelections<RideLocationTable> conflictColumns,
    _is.ColumnSelections<RideLocationTable>? updateColumns,
    _is.WhereExpressionBuilder<RideLocationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideLocation>(
      row,
      conflictColumns: conflictColumns(RideLocation.t),
      updateColumns: updateColumns?.call(RideLocation.t),
      updateWhere: updateWhere?.call(RideLocation.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideLocation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideLocation>> update(
    _is.DatabaseSession session,
    List<RideLocation> rows, {
    _is.ColumnSelections<RideLocationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideLocation>(
      rows,
      columns: columns?.call(RideLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideLocation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideLocation> updateRow(
    _is.DatabaseSession session,
    RideLocation row, {
    _is.ColumnSelections<RideLocationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideLocation>(
      row,
      columns: columns?.call(RideLocation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideLocation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideLocation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideLocationUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideLocation>(
      id,
      columnValues: columnValues(RideLocation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideLocation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideLocation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideLocationUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideLocationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideLocationTable>? orderBy,
    _is.OrderByListBuilder<RideLocationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideLocation>(
      columnValues: columnValues(RideLocation.t.updateTable),
      where: where(RideLocation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideLocation.t),
      orderByList: orderByList?.call(RideLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideLocation]s in the list and returns the deleted rows.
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
  Future<List<RideLocation>> delete(
    _is.DatabaseSession session,
    List<RideLocation> rows, {
    _is.OrderByBuilder<RideLocationTable>? orderBy,
    _is.OrderByListBuilder<RideLocationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideLocation>(
      rows,
      orderBy: orderBy?.call(RideLocation.t),
      orderByList: orderByList?.call(RideLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideLocation].
  Future<RideLocation> deleteRow(
    _is.DatabaseSession session,
    RideLocation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideLocation>(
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
  Future<List<RideLocation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideLocationTable> where,
    _is.OrderByBuilder<RideLocationTable>? orderBy,
    _is.OrderByListBuilder<RideLocationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideLocation>(
      where: where(RideLocation.t),
      orderBy: orderBy?.call(RideLocation.t),
      orderByList: orderByList?.call(RideLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideLocationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideLocation>(
      where: where?.call(RideLocation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideLocation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideLocationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideLocation>(
      where: where(RideLocation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
