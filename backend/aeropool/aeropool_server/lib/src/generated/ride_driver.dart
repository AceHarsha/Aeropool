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

abstract class RideDriver
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideDriver._({
    this.id,
    required this.externalId,
    required this.name,
    double? rating,
    required this.vehicleType,
    required this.vehicleModel,
    required this.vehiclePlate,
    String? phone,
    bool? isAvailable,
    bool? isSimulated,
    DateTime? createdAt,
  }) : rating = rating ?? 4.8,
       phone = phone ?? 'Simulated Driver',
       isAvailable = isAvailable ?? true,
       isSimulated = isSimulated ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory RideDriver({
    int? id,
    required String externalId,
    required String name,
    double? rating,
    required String vehicleType,
    required String vehicleModel,
    required String vehiclePlate,
    String? phone,
    bool? isAvailable,
    bool? isSimulated,
    DateTime? createdAt,
  }) = _RideDriverImpl;

  factory RideDriver.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideDriver(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      name: jsonSerialization['name'] as String,
      rating: (jsonSerialization['rating'] as num?)?.toDouble(),
      vehicleType: jsonSerialization['vehicleType'] as String,
      vehicleModel: jsonSerialization['vehicleModel'] as String,
      vehiclePlate: jsonSerialization['vehiclePlate'] as String,
      phone: jsonSerialization['phone'] as String?,
      isAvailable: jsonSerialization['isAvailable'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isAvailable']),
      isSimulated: jsonSerialization['isSimulated'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSimulated']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RideDriverTable();

  static const db = RideDriverRepository._();

  @override
  int? id;

  String externalId;

  String name;

  double rating;

  String vehicleType;

  String vehicleModel;

  String vehiclePlate;

  String phone;

  bool isAvailable;

  bool isSimulated;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideDriver]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideDriver copyWith({
    int? id,
    String? externalId,
    String? name,
    double? rating,
    String? vehicleType,
    String? vehicleModel,
    String? vehiclePlate,
    String? phone,
    bool? isAvailable,
    bool? isSimulated,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideDriver',
      if (id != null) 'id': id,
      'externalId': externalId,
      'name': name,
      'rating': rating,
      'vehicleType': vehicleType,
      'vehicleModel': vehicleModel,
      'vehiclePlate': vehiclePlate,
      'phone': phone,
      'isAvailable': isAvailable,
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideDriver',
      if (id != null) 'id': id,
      'externalId': externalId,
      'name': name,
      'rating': rating,
      'vehicleType': vehicleType,
      'vehicleModel': vehicleModel,
      'vehiclePlate': vehiclePlate,
      'phone': phone,
      'isAvailable': isAvailable,
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
    };
  }

  static RideDriverInclude include() {
    return RideDriverInclude._();
  }

  static RideDriverIncludeList includeList({
    _is.WhereExpressionBuilder<RideDriverTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDriverTable>? orderBy,
    _is.OrderByListBuilder<RideDriverTable>? orderByList,
    RideDriverInclude? include,
  }) {
    return RideDriverIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideDriver.t),
      orderByList: orderByList?.call(RideDriver.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideDriverImpl extends RideDriver {
  _RideDriverImpl({
    int? id,
    required String externalId,
    required String name,
    double? rating,
    required String vehicleType,
    required String vehicleModel,
    required String vehiclePlate,
    String? phone,
    bool? isAvailable,
    bool? isSimulated,
    DateTime? createdAt,
  }) : super._(
         id: id,
         externalId: externalId,
         name: name,
         rating: rating,
         vehicleType: vehicleType,
         vehicleModel: vehicleModel,
         vehiclePlate: vehiclePlate,
         phone: phone,
         isAvailable: isAvailable,
         isSimulated: isSimulated,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideDriver]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideDriver copyWith({
    Object? id = _Undefined,
    String? externalId,
    String? name,
    double? rating,
    String? vehicleType,
    String? vehicleModel,
    String? vehiclePlate,
    String? phone,
    bool? isAvailable,
    bool? isSimulated,
    DateTime? createdAt,
  }) {
    return RideDriver(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      name: name ?? this.name,
      rating: rating ?? this.rating,
      vehicleType: vehicleType ?? this.vehicleType,
      vehicleModel: vehicleModel ?? this.vehicleModel,
      vehiclePlate: vehiclePlate ?? this.vehiclePlate,
      phone: phone ?? this.phone,
      isAvailable: isAvailable ?? this.isAvailable,
      isSimulated: isSimulated ?? this.isSimulated,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideDriverUpdateTable extends _is.UpdateTable<RideDriverTable> {
  RideDriverUpdateTable(super.table);

  _is.ColumnValue<String, String> externalId(String value) => _is.ColumnValue(
    table.externalId,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<double, double> rating(double value) => _is.ColumnValue(
    table.rating,
    value,
  );

  _is.ColumnValue<String, String> vehicleType(String value) => _is.ColumnValue(
    table.vehicleType,
    value,
  );

  _is.ColumnValue<String, String> vehicleModel(String value) => _is.ColumnValue(
    table.vehicleModel,
    value,
  );

  _is.ColumnValue<String, String> vehiclePlate(String value) => _is.ColumnValue(
    table.vehiclePlate,
    value,
  );

  _is.ColumnValue<String, String> phone(String value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<bool, bool> isAvailable(bool value) => _is.ColumnValue(
    table.isAvailable,
    value,
  );

  _is.ColumnValue<bool, bool> isSimulated(bool value) => _is.ColumnValue(
    table.isSimulated,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideDriverTable extends _is.Table<int?> {
  RideDriverTable({super.tableRelation}) : super(tableName: 'ride_driver') {
    updateTable = RideDriverUpdateTable(this);
    externalId = _is.ColumnString(
      'externalId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    rating = _is.ColumnDouble(
      'rating',
      this,
      hasDefault: true,
    );
    vehicleType = _is.ColumnString(
      'vehicleType',
      this,
    );
    vehicleModel = _is.ColumnString(
      'vehicleModel',
      this,
    );
    vehiclePlate = _is.ColumnString(
      'vehiclePlate',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
      hasDefault: true,
    );
    isAvailable = _is.ColumnBool(
      'isAvailable',
      this,
      hasDefault: true,
    );
    isSimulated = _is.ColumnBool(
      'isSimulated',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final RideDriverUpdateTable updateTable;

  late final _is.ColumnString externalId;

  late final _is.ColumnString name;

  late final _is.ColumnDouble rating;

  late final _is.ColumnString vehicleType;

  late final _is.ColumnString vehicleModel;

  late final _is.ColumnString vehiclePlate;

  late final _is.ColumnString phone;

  late final _is.ColumnBool isAvailable;

  late final _is.ColumnBool isSimulated;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    externalId,
    name,
    rating,
    vehicleType,
    vehicleModel,
    vehiclePlate,
    phone,
    isAvailable,
    isSimulated,
    createdAt,
  ];
}

class RideDriverInclude extends _is.IncludeObject {
  RideDriverInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideDriver.t;
}

class RideDriverIncludeList extends _is.IncludeList {
  RideDriverIncludeList._({
    _is.WhereExpressionBuilder<RideDriverTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideDriver.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideDriver.t;
}

class RideDriverRepository {
  const RideDriverRepository._();

  /// Returns a list of [RideDriver]s matching the given query parameters.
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
  Future<List<RideDriver>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDriverTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDriverTable>? orderBy,
    _is.OrderByListBuilder<RideDriverTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideDriver>(
      where: where?.call(RideDriver.t),
      orderBy: orderBy?.call(RideDriver.t),
      orderByList: orderByList?.call(RideDriver.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideDriver]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideDriver.t`.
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
  _ida.Stream<List<RideDriver>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDriverTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDriverTable>? orderBy,
    _is.OrderByListBuilder<RideDriverTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideDriver>(
      where: where?.call(RideDriver.t),
      orderBy: orderBy?.call(RideDriver.t),
      orderByList: orderByList?.call(RideDriver.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideDriver] matching the given query parameters.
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
  Future<RideDriver?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDriverTable>? where,
    int? offset,
    _is.OrderByBuilder<RideDriverTable>? orderBy,
    _is.OrderByListBuilder<RideDriverTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideDriver>(
      where: where?.call(RideDriver.t),
      orderBy: orderBy?.call(RideDriver.t),
      orderByList: orderByList?.call(RideDriver.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideDriver] by its [id] or null if no such row exists.
  Future<RideDriver?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideDriver>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideDriver]s in the list and returns the inserted rows.
  ///
  /// The returned [RideDriver]s will have their `id` fields set.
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
  Future<List<RideDriver>> insert(
    _is.DatabaseSession session,
    List<RideDriver> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideDriver>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideDriver] and returns the inserted row.
  ///
  /// The returned [RideDriver] will have its `id` field set.
  Future<RideDriver> insertRow(
    _is.DatabaseSession session,
    RideDriver row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideDriver>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideDriver]s in the list and returns the resulting rows.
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
  /// The returned [RideDriver]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideDriver>> upsert(
    _is.DatabaseSession session,
    List<RideDriver> rows, {
    required _is.ColumnSelections<RideDriverTable> conflictColumns,
    _is.ColumnSelections<RideDriverTable>? updateColumns,
    _is.WhereExpressionBuilder<RideDriverTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideDriver>(
      rows,
      conflictColumns: conflictColumns(RideDriver.t),
      updateColumns: updateColumns?.call(RideDriver.t),
      updateWhere: updateWhere?.call(RideDriver.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideDriver] and returns the resulting row.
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
  /// The returned [RideDriver] will have its `id` field set.
  Future<RideDriver?> upsertRow(
    _is.DatabaseSession session,
    RideDriver row, {
    required _is.ColumnSelections<RideDriverTable> conflictColumns,
    _is.ColumnSelections<RideDriverTable>? updateColumns,
    _is.WhereExpressionBuilder<RideDriverTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideDriver>(
      row,
      conflictColumns: conflictColumns(RideDriver.t),
      updateColumns: updateColumns?.call(RideDriver.t),
      updateWhere: updateWhere?.call(RideDriver.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideDriver]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideDriver>> update(
    _is.DatabaseSession session,
    List<RideDriver> rows, {
    _is.ColumnSelections<RideDriverTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideDriver>(
      rows,
      columns: columns?.call(RideDriver.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideDriver]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideDriver> updateRow(
    _is.DatabaseSession session,
    RideDriver row, {
    _is.ColumnSelections<RideDriverTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideDriver>(
      row,
      columns: columns?.call(RideDriver.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideDriver] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideDriver?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideDriverUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideDriver>(
      id,
      columnValues: columnValues(RideDriver.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideDriver]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideDriver>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideDriverUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideDriverTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideDriverTable>? orderBy,
    _is.OrderByListBuilder<RideDriverTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideDriver>(
      columnValues: columnValues(RideDriver.t.updateTable),
      where: where(RideDriver.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideDriver.t),
      orderByList: orderByList?.call(RideDriver.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideDriver]s in the list and returns the deleted rows.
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
  Future<List<RideDriver>> delete(
    _is.DatabaseSession session,
    List<RideDriver> rows, {
    _is.OrderByBuilder<RideDriverTable>? orderBy,
    _is.OrderByListBuilder<RideDriverTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideDriver>(
      rows,
      orderBy: orderBy?.call(RideDriver.t),
      orderByList: orderByList?.call(RideDriver.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideDriver].
  Future<RideDriver> deleteRow(
    _is.DatabaseSession session,
    RideDriver row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideDriver>(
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
  Future<List<RideDriver>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideDriverTable> where,
    _is.OrderByBuilder<RideDriverTable>? orderBy,
    _is.OrderByListBuilder<RideDriverTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideDriver>(
      where: where(RideDriver.t),
      orderBy: orderBy?.call(RideDriver.t),
      orderByList: orderByList?.call(RideDriver.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideDriverTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideDriver>(
      where: where?.call(RideDriver.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideDriver] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideDriverTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideDriver>(
      where: where(RideDriver.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
