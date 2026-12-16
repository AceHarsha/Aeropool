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

abstract class Pool implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Pool._({
    this.id,
    required this.externalId,
    required this.poolCode,
    required this.createdByUserId,
    required this.creatorUserRowId,
    required this.airportCode,
    required this.destinationZoneId,
    required this.destinationZoneName,
    required this.status,
    String? vehicleType,
    int? maxPassengers,
    int? luggageCapacityUnits,
    int? currentPassengers,
    required this.estimatedPickupAt,
    required this.estimatedTotalFarePaise,
    required this.estimatedIndividualFarePaise,
    required this.baseSoloFarePaise,
    required this.pickupZone,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : vehicleType = vehicleType ?? 'Standard sedan',
       maxPassengers = maxPassengers ?? 4,
       luggageCapacityUnits = luggageCapacityUnits ?? 6,
       currentPassengers = currentPassengers ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Pool({
    int? id,
    required String externalId,
    required String poolCode,
    required String createdByUserId,
    required int creatorUserRowId,
    required String airportCode,
    required String destinationZoneId,
    required String destinationZoneName,
    required String status,
    String? vehicleType,
    int? maxPassengers,
    int? luggageCapacityUnits,
    int? currentPassengers,
    required DateTime estimatedPickupAt,
    required int estimatedTotalFarePaise,
    required int estimatedIndividualFarePaise,
    required int baseSoloFarePaise,
    required String pickupZone,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _PoolImpl;

  factory Pool.fromJson(Map<String, dynamic> jsonSerialization) {
    return Pool(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      poolCode: jsonSerialization['poolCode'] as String,
      createdByUserId: jsonSerialization['createdByUserId'] as String,
      creatorUserRowId: jsonSerialization['creatorUserRowId'] as int,
      airportCode: jsonSerialization['airportCode'] as String,
      destinationZoneId: jsonSerialization['destinationZoneId'] as String,
      destinationZoneName: jsonSerialization['destinationZoneName'] as String,
      status: jsonSerialization['status'] as String,
      vehicleType: jsonSerialization['vehicleType'] as String?,
      maxPassengers: jsonSerialization['maxPassengers'] as int?,
      luggageCapacityUnits: jsonSerialization['luggageCapacityUnits'] as int?,
      currentPassengers: jsonSerialization['currentPassengers'] as int?,
      estimatedPickupAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['estimatedPickupAt'],
      ),
      estimatedTotalFarePaise:
          jsonSerialization['estimatedTotalFarePaise'] as int,
      estimatedIndividualFarePaise:
          jsonSerialization['estimatedIndividualFarePaise'] as int,
      baseSoloFarePaise: jsonSerialization['baseSoloFarePaise'] as int,
      pickupZone: jsonSerialization['pickupZone'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = PoolTable();

  static const db = PoolRepository._();

  @override
  int? id;

  String externalId;

  String poolCode;

  String createdByUserId;

  int creatorUserRowId;

  String airportCode;

  String destinationZoneId;

  String destinationZoneName;

  String status;

  String vehicleType;

  int maxPassengers;

  int luggageCapacityUnits;

  int currentPassengers;

  DateTime estimatedPickupAt;

  int estimatedTotalFarePaise;

  int estimatedIndividualFarePaise;

  int baseSoloFarePaise;

  String pickupZone;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Pool]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Pool copyWith({
    int? id,
    String? externalId,
    String? poolCode,
    String? createdByUserId,
    int? creatorUserRowId,
    String? airportCode,
    String? destinationZoneId,
    String? destinationZoneName,
    String? status,
    String? vehicleType,
    int? maxPassengers,
    int? luggageCapacityUnits,
    int? currentPassengers,
    DateTime? estimatedPickupAt,
    int? estimatedTotalFarePaise,
    int? estimatedIndividualFarePaise,
    int? baseSoloFarePaise,
    String? pickupZone,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Pool',
      if (id != null) 'id': id,
      'externalId': externalId,
      'poolCode': poolCode,
      'createdByUserId': createdByUserId,
      'creatorUserRowId': creatorUserRowId,
      'airportCode': airportCode,
      'destinationZoneId': destinationZoneId,
      'destinationZoneName': destinationZoneName,
      'status': status,
      'vehicleType': vehicleType,
      'maxPassengers': maxPassengers,
      'luggageCapacityUnits': luggageCapacityUnits,
      'currentPassengers': currentPassengers,
      'estimatedPickupAt': estimatedPickupAt.toJson(),
      'estimatedTotalFarePaise': estimatedTotalFarePaise,
      'estimatedIndividualFarePaise': estimatedIndividualFarePaise,
      'baseSoloFarePaise': baseSoloFarePaise,
      'pickupZone': pickupZone,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Pool',
      if (id != null) 'id': id,
      'externalId': externalId,
      'poolCode': poolCode,
      'createdByUserId': createdByUserId,
      'creatorUserRowId': creatorUserRowId,
      'airportCode': airportCode,
      'destinationZoneId': destinationZoneId,
      'destinationZoneName': destinationZoneName,
      'status': status,
      'vehicleType': vehicleType,
      'maxPassengers': maxPassengers,
      'luggageCapacityUnits': luggageCapacityUnits,
      'currentPassengers': currentPassengers,
      'estimatedPickupAt': estimatedPickupAt.toJson(),
      'estimatedTotalFarePaise': estimatedTotalFarePaise,
      'estimatedIndividualFarePaise': estimatedIndividualFarePaise,
      'baseSoloFarePaise': baseSoloFarePaise,
      'pickupZone': pickupZone,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static PoolInclude include() {
    return PoolInclude._();
  }

  static PoolIncludeList includeList({
    _is.WhereExpressionBuilder<PoolTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PoolTable>? orderBy,
    _is.OrderByListBuilder<PoolTable>? orderByList,
    PoolInclude? include,
  }) {
    return PoolIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Pool.t),
      orderByList: orderByList?.call(Pool.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PoolImpl extends Pool {
  _PoolImpl({
    int? id,
    required String externalId,
    required String poolCode,
    required String createdByUserId,
    required int creatorUserRowId,
    required String airportCode,
    required String destinationZoneId,
    required String destinationZoneName,
    required String status,
    String? vehicleType,
    int? maxPassengers,
    int? luggageCapacityUnits,
    int? currentPassengers,
    required DateTime estimatedPickupAt,
    required int estimatedTotalFarePaise,
    required int estimatedIndividualFarePaise,
    required int baseSoloFarePaise,
    required String pickupZone,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         externalId: externalId,
         poolCode: poolCode,
         createdByUserId: createdByUserId,
         creatorUserRowId: creatorUserRowId,
         airportCode: airportCode,
         destinationZoneId: destinationZoneId,
         destinationZoneName: destinationZoneName,
         status: status,
         vehicleType: vehicleType,
         maxPassengers: maxPassengers,
         luggageCapacityUnits: luggageCapacityUnits,
         currentPassengers: currentPassengers,
         estimatedPickupAt: estimatedPickupAt,
         estimatedTotalFarePaise: estimatedTotalFarePaise,
         estimatedIndividualFarePaise: estimatedIndividualFarePaise,
         baseSoloFarePaise: baseSoloFarePaise,
         pickupZone: pickupZone,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Pool]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Pool copyWith({
    Object? id = _Undefined,
    String? externalId,
    String? poolCode,
    String? createdByUserId,
    int? creatorUserRowId,
    String? airportCode,
    String? destinationZoneId,
    String? destinationZoneName,
    String? status,
    String? vehicleType,
    int? maxPassengers,
    int? luggageCapacityUnits,
    int? currentPassengers,
    DateTime? estimatedPickupAt,
    int? estimatedTotalFarePaise,
    int? estimatedIndividualFarePaise,
    int? baseSoloFarePaise,
    String? pickupZone,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Pool(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      poolCode: poolCode ?? this.poolCode,
      createdByUserId: createdByUserId ?? this.createdByUserId,
      creatorUserRowId: creatorUserRowId ?? this.creatorUserRowId,
      airportCode: airportCode ?? this.airportCode,
      destinationZoneId: destinationZoneId ?? this.destinationZoneId,
      destinationZoneName: destinationZoneName ?? this.destinationZoneName,
      status: status ?? this.status,
      vehicleType: vehicleType ?? this.vehicleType,
      maxPassengers: maxPassengers ?? this.maxPassengers,
      luggageCapacityUnits: luggageCapacityUnits ?? this.luggageCapacityUnits,
      currentPassengers: currentPassengers ?? this.currentPassengers,
      estimatedPickupAt: estimatedPickupAt ?? this.estimatedPickupAt,
      estimatedTotalFarePaise:
          estimatedTotalFarePaise ?? this.estimatedTotalFarePaise,
      estimatedIndividualFarePaise:
          estimatedIndividualFarePaise ?? this.estimatedIndividualFarePaise,
      baseSoloFarePaise: baseSoloFarePaise ?? this.baseSoloFarePaise,
      pickupZone: pickupZone ?? this.pickupZone,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class PoolUpdateTable extends _is.UpdateTable<PoolTable> {
  PoolUpdateTable(super.table);

  _is.ColumnValue<String, String> externalId(String value) => _is.ColumnValue(
    table.externalId,
    value,
  );

  _is.ColumnValue<String, String> poolCode(String value) => _is.ColumnValue(
    table.poolCode,
    value,
  );

  _is.ColumnValue<String, String> createdByUserId(String value) =>
      _is.ColumnValue(
        table.createdByUserId,
        value,
      );

  _is.ColumnValue<int, int> creatorUserRowId(int value) => _is.ColumnValue(
    table.creatorUserRowId,
    value,
  );

  _is.ColumnValue<String, String> airportCode(String value) => _is.ColumnValue(
    table.airportCode,
    value,
  );

  _is.ColumnValue<String, String> destinationZoneId(String value) =>
      _is.ColumnValue(
        table.destinationZoneId,
        value,
      );

  _is.ColumnValue<String, String> destinationZoneName(String value) =>
      _is.ColumnValue(
        table.destinationZoneName,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> vehicleType(String value) => _is.ColumnValue(
    table.vehicleType,
    value,
  );

  _is.ColumnValue<int, int> maxPassengers(int value) => _is.ColumnValue(
    table.maxPassengers,
    value,
  );

  _is.ColumnValue<int, int> luggageCapacityUnits(int value) => _is.ColumnValue(
    table.luggageCapacityUnits,
    value,
  );

  _is.ColumnValue<int, int> currentPassengers(int value) => _is.ColumnValue(
    table.currentPassengers,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> estimatedPickupAt(DateTime value) =>
      _is.ColumnValue(
        table.estimatedPickupAt,
        value,
      );

  _is.ColumnValue<int, int> estimatedTotalFarePaise(int value) =>
      _is.ColumnValue(
        table.estimatedTotalFarePaise,
        value,
      );

  _is.ColumnValue<int, int> estimatedIndividualFarePaise(int value) =>
      _is.ColumnValue(
        table.estimatedIndividualFarePaise,
        value,
      );

  _is.ColumnValue<int, int> baseSoloFarePaise(int value) => _is.ColumnValue(
    table.baseSoloFarePaise,
    value,
  );

  _is.ColumnValue<String, String> pickupZone(String value) => _is.ColumnValue(
    table.pickupZone,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class PoolTable extends _is.Table<int?> {
  PoolTable({super.tableRelation}) : super(tableName: 'pool') {
    updateTable = PoolUpdateTable(this);
    externalId = _is.ColumnString(
      'externalId',
      this,
    );
    poolCode = _is.ColumnString(
      'poolCode',
      this,
    );
    createdByUserId = _is.ColumnString(
      'createdByUserId',
      this,
    );
    creatorUserRowId = _is.ColumnInt(
      'creatorUserRowId',
      this,
    );
    airportCode = _is.ColumnString(
      'airportCode',
      this,
    );
    destinationZoneId = _is.ColumnString(
      'destinationZoneId',
      this,
    );
    destinationZoneName = _is.ColumnString(
      'destinationZoneName',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    vehicleType = _is.ColumnString(
      'vehicleType',
      this,
      hasDefault: true,
    );
    maxPassengers = _is.ColumnInt(
      'maxPassengers',
      this,
      hasDefault: true,
    );
    luggageCapacityUnits = _is.ColumnInt(
      'luggageCapacityUnits',
      this,
      hasDefault: true,
    );
    currentPassengers = _is.ColumnInt(
      'currentPassengers',
      this,
      hasDefault: true,
    );
    estimatedPickupAt = _is.ColumnDateTime(
      'estimatedPickupAt',
      this,
    );
    estimatedTotalFarePaise = _is.ColumnInt(
      'estimatedTotalFarePaise',
      this,
    );
    estimatedIndividualFarePaise = _is.ColumnInt(
      'estimatedIndividualFarePaise',
      this,
    );
    baseSoloFarePaise = _is.ColumnInt(
      'baseSoloFarePaise',
      this,
    );
    pickupZone = _is.ColumnString(
      'pickupZone',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final PoolUpdateTable updateTable;

  late final _is.ColumnString externalId;

  late final _is.ColumnString poolCode;

  late final _is.ColumnString createdByUserId;

  late final _is.ColumnInt creatorUserRowId;

  late final _is.ColumnString airportCode;

  late final _is.ColumnString destinationZoneId;

  late final _is.ColumnString destinationZoneName;

  late final _is.ColumnString status;

  late final _is.ColumnString vehicleType;

  late final _is.ColumnInt maxPassengers;

  late final _is.ColumnInt luggageCapacityUnits;

  late final _is.ColumnInt currentPassengers;

  late final _is.ColumnDateTime estimatedPickupAt;

  late final _is.ColumnInt estimatedTotalFarePaise;

  late final _is.ColumnInt estimatedIndividualFarePaise;

  late final _is.ColumnInt baseSoloFarePaise;

  late final _is.ColumnString pickupZone;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    externalId,
    poolCode,
    createdByUserId,
    creatorUserRowId,
    airportCode,
    destinationZoneId,
    destinationZoneName,
    status,
    vehicleType,
    maxPassengers,
    luggageCapacityUnits,
    currentPassengers,
    estimatedPickupAt,
    estimatedTotalFarePaise,
    estimatedIndividualFarePaise,
    baseSoloFarePaise,
    pickupZone,
    createdAt,
    updatedAt,
  ];
}

class PoolInclude extends _is.IncludeObject {
  PoolInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Pool.t;
}

class PoolIncludeList extends _is.IncludeList {
  PoolIncludeList._({
    _is.WhereExpressionBuilder<PoolTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Pool.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Pool.t;
}

class PoolRepository {
  const PoolRepository._();

  /// Returns a list of [Pool]s matching the given query parameters.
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
  Future<List<Pool>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PoolTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PoolTable>? orderBy,
    _is.OrderByListBuilder<PoolTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Pool>(
      where: where?.call(Pool.t),
      orderBy: orderBy?.call(Pool.t),
      orderByList: orderByList?.call(Pool.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Pool]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Pool.t`.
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
  _ida.Stream<List<Pool>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PoolTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PoolTable>? orderBy,
    _is.OrderByListBuilder<PoolTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Pool>(
      where: where?.call(Pool.t),
      orderBy: orderBy?.call(Pool.t),
      orderByList: orderByList?.call(Pool.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Pool] matching the given query parameters.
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
  Future<Pool?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PoolTable>? where,
    int? offset,
    _is.OrderByBuilder<PoolTable>? orderBy,
    _is.OrderByListBuilder<PoolTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Pool>(
      where: where?.call(Pool.t),
      orderBy: orderBy?.call(Pool.t),
      orderByList: orderByList?.call(Pool.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Pool] by its [id] or null if no such row exists.
  Future<Pool?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Pool>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Pool]s in the list and returns the inserted rows.
  ///
  /// The returned [Pool]s will have their `id` fields set.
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
  Future<List<Pool>> insert(
    _is.DatabaseSession session,
    List<Pool> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Pool>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Pool] and returns the inserted row.
  ///
  /// The returned [Pool] will have its `id` field set.
  Future<Pool> insertRow(
    _is.DatabaseSession session,
    Pool row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Pool>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Pool]s in the list and returns the resulting rows.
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
  /// The returned [Pool]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pool>> upsert(
    _is.DatabaseSession session,
    List<Pool> rows, {
    required _is.ColumnSelections<PoolTable> conflictColumns,
    _is.ColumnSelections<PoolTable>? updateColumns,
    _is.WhereExpressionBuilder<PoolTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Pool>(
      rows,
      conflictColumns: conflictColumns(Pool.t),
      updateColumns: updateColumns?.call(Pool.t),
      updateWhere: updateWhere?.call(Pool.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Pool] and returns the resulting row.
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
  /// The returned [Pool] will have its `id` field set.
  Future<Pool?> upsertRow(
    _is.DatabaseSession session,
    Pool row, {
    required _is.ColumnSelections<PoolTable> conflictColumns,
    _is.ColumnSelections<PoolTable>? updateColumns,
    _is.WhereExpressionBuilder<PoolTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Pool>(
      row,
      conflictColumns: conflictColumns(Pool.t),
      updateColumns: updateColumns?.call(Pool.t),
      updateWhere: updateWhere?.call(Pool.t),
      transaction: transaction,
    );
  }

  /// Updates all [Pool]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pool>> update(
    _is.DatabaseSession session,
    List<Pool> rows, {
    _is.ColumnSelections<PoolTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Pool>(
      rows,
      columns: columns?.call(Pool.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Pool]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Pool> updateRow(
    _is.DatabaseSession session,
    Pool row, {
    _is.ColumnSelections<PoolTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Pool>(
      row,
      columns: columns?.call(Pool.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Pool] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Pool?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PoolUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Pool>(
      id,
      columnValues: columnValues(Pool.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Pool]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pool>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PoolUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PoolTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PoolTable>? orderBy,
    _is.OrderByListBuilder<PoolTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Pool>(
      columnValues: columnValues(Pool.t.updateTable),
      where: where(Pool.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Pool.t),
      orderByList: orderByList?.call(Pool.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Pool]s in the list and returns the deleted rows.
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
  Future<List<Pool>> delete(
    _is.DatabaseSession session,
    List<Pool> rows, {
    _is.OrderByBuilder<PoolTable>? orderBy,
    _is.OrderByListBuilder<PoolTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Pool>(
      rows,
      orderBy: orderBy?.call(Pool.t),
      orderByList: orderByList?.call(Pool.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Pool].
  Future<Pool> deleteRow(
    _is.DatabaseSession session,
    Pool row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Pool>(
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
  Future<List<Pool>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PoolTable> where,
    _is.OrderByBuilder<PoolTable>? orderBy,
    _is.OrderByListBuilder<PoolTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Pool>(
      where: where(Pool.t),
      orderBy: orderBy?.call(Pool.t),
      orderByList: orderByList?.call(Pool.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PoolTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Pool>(
      where: where?.call(Pool.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Pool] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PoolTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Pool>(
      where: where(Pool.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
