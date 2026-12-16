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

abstract class Flight implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Flight._({
    this.id,
    required this.externalId,
    required this.flightNumber,
    required this.airline,
    required this.originAirportCode,
    required this.destinationAirportCode,
    required this.flightDate,
    required this.scheduledDepartureAt,
    required this.scheduledArrivalAt,
    required this.estimatedArrivalAt,
    required this.pickupReadyAt,
    required this.arrivalTerminal,
    required this.flightStatus,
    String? dataSource,
    bool? isSimulated,
    DateTime? createdAt,
  }) : dataSource = dataSource ?? 'MOCK',
       isSimulated = isSimulated ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory Flight({
    int? id,
    required String externalId,
    required String flightNumber,
    required String airline,
    required String originAirportCode,
    required String destinationAirportCode,
    required String flightDate,
    required DateTime scheduledDepartureAt,
    required DateTime scheduledArrivalAt,
    required DateTime estimatedArrivalAt,
    required DateTime pickupReadyAt,
    required String arrivalTerminal,
    required String flightStatus,
    String? dataSource,
    bool? isSimulated,
    DateTime? createdAt,
  }) = _FlightImpl;

  factory Flight.fromJson(Map<String, dynamic> jsonSerialization) {
    return Flight(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      flightNumber: jsonSerialization['flightNumber'] as String,
      airline: jsonSerialization['airline'] as String,
      originAirportCode: jsonSerialization['originAirportCode'] as String,
      destinationAirportCode:
          jsonSerialization['destinationAirportCode'] as String,
      flightDate: jsonSerialization['flightDate'] as String,
      scheduledDepartureAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledDepartureAt'],
      ),
      scheduledArrivalAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledArrivalAt'],
      ),
      estimatedArrivalAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['estimatedArrivalAt'],
      ),
      pickupReadyAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['pickupReadyAt'],
      ),
      arrivalTerminal: jsonSerialization['arrivalTerminal'] as String,
      flightStatus: jsonSerialization['flightStatus'] as String,
      dataSource: jsonSerialization['dataSource'] as String?,
      isSimulated: jsonSerialization['isSimulated'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSimulated']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = FlightTable();

  static const db = FlightRepository._();

  @override
  int? id;

  String externalId;

  String flightNumber;

  String airline;

  String originAirportCode;

  String destinationAirportCode;

  String flightDate;

  DateTime scheduledDepartureAt;

  DateTime scheduledArrivalAt;

  DateTime estimatedArrivalAt;

  DateTime pickupReadyAt;

  String arrivalTerminal;

  String flightStatus;

  String dataSource;

  bool isSimulated;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Flight]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Flight copyWith({
    int? id,
    String? externalId,
    String? flightNumber,
    String? airline,
    String? originAirportCode,
    String? destinationAirportCode,
    String? flightDate,
    DateTime? scheduledDepartureAt,
    DateTime? scheduledArrivalAt,
    DateTime? estimatedArrivalAt,
    DateTime? pickupReadyAt,
    String? arrivalTerminal,
    String? flightStatus,
    String? dataSource,
    bool? isSimulated,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Flight',
      if (id != null) 'id': id,
      'externalId': externalId,
      'flightNumber': flightNumber,
      'airline': airline,
      'originAirportCode': originAirportCode,
      'destinationAirportCode': destinationAirportCode,
      'flightDate': flightDate,
      'scheduledDepartureAt': scheduledDepartureAt.toJson(),
      'scheduledArrivalAt': scheduledArrivalAt.toJson(),
      'estimatedArrivalAt': estimatedArrivalAt.toJson(),
      'pickupReadyAt': pickupReadyAt.toJson(),
      'arrivalTerminal': arrivalTerminal,
      'flightStatus': flightStatus,
      'dataSource': dataSource,
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Flight',
      if (id != null) 'id': id,
      'externalId': externalId,
      'flightNumber': flightNumber,
      'airline': airline,
      'originAirportCode': originAirportCode,
      'destinationAirportCode': destinationAirportCode,
      'flightDate': flightDate,
      'scheduledDepartureAt': scheduledDepartureAt.toJson(),
      'scheduledArrivalAt': scheduledArrivalAt.toJson(),
      'estimatedArrivalAt': estimatedArrivalAt.toJson(),
      'pickupReadyAt': pickupReadyAt.toJson(),
      'arrivalTerminal': arrivalTerminal,
      'flightStatus': flightStatus,
      'dataSource': dataSource,
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
    };
  }

  static FlightInclude include() {
    return FlightInclude._();
  }

  static FlightIncludeList includeList({
    _is.WhereExpressionBuilder<FlightTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FlightTable>? orderBy,
    _is.OrderByListBuilder<FlightTable>? orderByList,
    FlightInclude? include,
  }) {
    return FlightIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Flight.t),
      orderByList: orderByList?.call(Flight.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FlightImpl extends Flight {
  _FlightImpl({
    int? id,
    required String externalId,
    required String flightNumber,
    required String airline,
    required String originAirportCode,
    required String destinationAirportCode,
    required String flightDate,
    required DateTime scheduledDepartureAt,
    required DateTime scheduledArrivalAt,
    required DateTime estimatedArrivalAt,
    required DateTime pickupReadyAt,
    required String arrivalTerminal,
    required String flightStatus,
    String? dataSource,
    bool? isSimulated,
    DateTime? createdAt,
  }) : super._(
         id: id,
         externalId: externalId,
         flightNumber: flightNumber,
         airline: airline,
         originAirportCode: originAirportCode,
         destinationAirportCode: destinationAirportCode,
         flightDate: flightDate,
         scheduledDepartureAt: scheduledDepartureAt,
         scheduledArrivalAt: scheduledArrivalAt,
         estimatedArrivalAt: estimatedArrivalAt,
         pickupReadyAt: pickupReadyAt,
         arrivalTerminal: arrivalTerminal,
         flightStatus: flightStatus,
         dataSource: dataSource,
         isSimulated: isSimulated,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Flight]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Flight copyWith({
    Object? id = _Undefined,
    String? externalId,
    String? flightNumber,
    String? airline,
    String? originAirportCode,
    String? destinationAirportCode,
    String? flightDate,
    DateTime? scheduledDepartureAt,
    DateTime? scheduledArrivalAt,
    DateTime? estimatedArrivalAt,
    DateTime? pickupReadyAt,
    String? arrivalTerminal,
    String? flightStatus,
    String? dataSource,
    bool? isSimulated,
    DateTime? createdAt,
  }) {
    return Flight(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      flightNumber: flightNumber ?? this.flightNumber,
      airline: airline ?? this.airline,
      originAirportCode: originAirportCode ?? this.originAirportCode,
      destinationAirportCode:
          destinationAirportCode ?? this.destinationAirportCode,
      flightDate: flightDate ?? this.flightDate,
      scheduledDepartureAt: scheduledDepartureAt ?? this.scheduledDepartureAt,
      scheduledArrivalAt: scheduledArrivalAt ?? this.scheduledArrivalAt,
      estimatedArrivalAt: estimatedArrivalAt ?? this.estimatedArrivalAt,
      pickupReadyAt: pickupReadyAt ?? this.pickupReadyAt,
      arrivalTerminal: arrivalTerminal ?? this.arrivalTerminal,
      flightStatus: flightStatus ?? this.flightStatus,
      dataSource: dataSource ?? this.dataSource,
      isSimulated: isSimulated ?? this.isSimulated,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class FlightUpdateTable extends _is.UpdateTable<FlightTable> {
  FlightUpdateTable(super.table);

  _is.ColumnValue<String, String> externalId(String value) => _is.ColumnValue(
    table.externalId,
    value,
  );

  _is.ColumnValue<String, String> flightNumber(String value) => _is.ColumnValue(
    table.flightNumber,
    value,
  );

  _is.ColumnValue<String, String> airline(String value) => _is.ColumnValue(
    table.airline,
    value,
  );

  _is.ColumnValue<String, String> originAirportCode(String value) =>
      _is.ColumnValue(
        table.originAirportCode,
        value,
      );

  _is.ColumnValue<String, String> destinationAirportCode(String value) =>
      _is.ColumnValue(
        table.destinationAirportCode,
        value,
      );

  _is.ColumnValue<String, String> flightDate(String value) => _is.ColumnValue(
    table.flightDate,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> scheduledDepartureAt(DateTime value) =>
      _is.ColumnValue(
        table.scheduledDepartureAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> scheduledArrivalAt(DateTime value) =>
      _is.ColumnValue(
        table.scheduledArrivalAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> estimatedArrivalAt(DateTime value) =>
      _is.ColumnValue(
        table.estimatedArrivalAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> pickupReadyAt(DateTime value) =>
      _is.ColumnValue(
        table.pickupReadyAt,
        value,
      );

  _is.ColumnValue<String, String> arrivalTerminal(String value) =>
      _is.ColumnValue(
        table.arrivalTerminal,
        value,
      );

  _is.ColumnValue<String, String> flightStatus(String value) => _is.ColumnValue(
    table.flightStatus,
    value,
  );

  _is.ColumnValue<String, String> dataSource(String value) => _is.ColumnValue(
    table.dataSource,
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

class FlightTable extends _is.Table<int?> {
  FlightTable({super.tableRelation}) : super(tableName: 'flight') {
    updateTable = FlightUpdateTable(this);
    externalId = _is.ColumnString(
      'externalId',
      this,
    );
    flightNumber = _is.ColumnString(
      'flightNumber',
      this,
    );
    airline = _is.ColumnString(
      'airline',
      this,
    );
    originAirportCode = _is.ColumnString(
      'originAirportCode',
      this,
    );
    destinationAirportCode = _is.ColumnString(
      'destinationAirportCode',
      this,
    );
    flightDate = _is.ColumnString(
      'flightDate',
      this,
    );
    scheduledDepartureAt = _is.ColumnDateTime(
      'scheduledDepartureAt',
      this,
    );
    scheduledArrivalAt = _is.ColumnDateTime(
      'scheduledArrivalAt',
      this,
    );
    estimatedArrivalAt = _is.ColumnDateTime(
      'estimatedArrivalAt',
      this,
    );
    pickupReadyAt = _is.ColumnDateTime(
      'pickupReadyAt',
      this,
    );
    arrivalTerminal = _is.ColumnString(
      'arrivalTerminal',
      this,
    );
    flightStatus = _is.ColumnString(
      'flightStatus',
      this,
    );
    dataSource = _is.ColumnString(
      'dataSource',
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

  late final FlightUpdateTable updateTable;

  late final _is.ColumnString externalId;

  late final _is.ColumnString flightNumber;

  late final _is.ColumnString airline;

  late final _is.ColumnString originAirportCode;

  late final _is.ColumnString destinationAirportCode;

  late final _is.ColumnString flightDate;

  late final _is.ColumnDateTime scheduledDepartureAt;

  late final _is.ColumnDateTime scheduledArrivalAt;

  late final _is.ColumnDateTime estimatedArrivalAt;

  late final _is.ColumnDateTime pickupReadyAt;

  late final _is.ColumnString arrivalTerminal;

  late final _is.ColumnString flightStatus;

  late final _is.ColumnString dataSource;

  late final _is.ColumnBool isSimulated;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    externalId,
    flightNumber,
    airline,
    originAirportCode,
    destinationAirportCode,
    flightDate,
    scheduledDepartureAt,
    scheduledArrivalAt,
    estimatedArrivalAt,
    pickupReadyAt,
    arrivalTerminal,
    flightStatus,
    dataSource,
    isSimulated,
    createdAt,
  ];
}

class FlightInclude extends _is.IncludeObject {
  FlightInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Flight.t;
}

class FlightIncludeList extends _is.IncludeList {
  FlightIncludeList._({
    _is.WhereExpressionBuilder<FlightTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Flight.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Flight.t;
}

class FlightRepository {
  const FlightRepository._();

  /// Returns a list of [Flight]s matching the given query parameters.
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
  Future<List<Flight>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FlightTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FlightTable>? orderBy,
    _is.OrderByListBuilder<FlightTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Flight>(
      where: where?.call(Flight.t),
      orderBy: orderBy?.call(Flight.t),
      orderByList: orderByList?.call(Flight.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Flight]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Flight.t`.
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
  _ida.Stream<List<Flight>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FlightTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FlightTable>? orderBy,
    _is.OrderByListBuilder<FlightTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Flight>(
      where: where?.call(Flight.t),
      orderBy: orderBy?.call(Flight.t),
      orderByList: orderByList?.call(Flight.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Flight] matching the given query parameters.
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
  Future<Flight?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FlightTable>? where,
    int? offset,
    _is.OrderByBuilder<FlightTable>? orderBy,
    _is.OrderByListBuilder<FlightTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Flight>(
      where: where?.call(Flight.t),
      orderBy: orderBy?.call(Flight.t),
      orderByList: orderByList?.call(Flight.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Flight] by its [id] or null if no such row exists.
  Future<Flight?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Flight>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Flight]s in the list and returns the inserted rows.
  ///
  /// The returned [Flight]s will have their `id` fields set.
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
  Future<List<Flight>> insert(
    _is.DatabaseSession session,
    List<Flight> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Flight>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Flight] and returns the inserted row.
  ///
  /// The returned [Flight] will have its `id` field set.
  Future<Flight> insertRow(
    _is.DatabaseSession session,
    Flight row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Flight>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Flight]s in the list and returns the resulting rows.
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
  /// The returned [Flight]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Flight>> upsert(
    _is.DatabaseSession session,
    List<Flight> rows, {
    required _is.ColumnSelections<FlightTable> conflictColumns,
    _is.ColumnSelections<FlightTable>? updateColumns,
    _is.WhereExpressionBuilder<FlightTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Flight>(
      rows,
      conflictColumns: conflictColumns(Flight.t),
      updateColumns: updateColumns?.call(Flight.t),
      updateWhere: updateWhere?.call(Flight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Flight] and returns the resulting row.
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
  /// The returned [Flight] will have its `id` field set.
  Future<Flight?> upsertRow(
    _is.DatabaseSession session,
    Flight row, {
    required _is.ColumnSelections<FlightTable> conflictColumns,
    _is.ColumnSelections<FlightTable>? updateColumns,
    _is.WhereExpressionBuilder<FlightTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Flight>(
      row,
      conflictColumns: conflictColumns(Flight.t),
      updateColumns: updateColumns?.call(Flight.t),
      updateWhere: updateWhere?.call(Flight.t),
      transaction: transaction,
    );
  }

  /// Updates all [Flight]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Flight>> update(
    _is.DatabaseSession session,
    List<Flight> rows, {
    _is.ColumnSelections<FlightTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Flight>(
      rows,
      columns: columns?.call(Flight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Flight]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Flight> updateRow(
    _is.DatabaseSession session,
    Flight row, {
    _is.ColumnSelections<FlightTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Flight>(
      row,
      columns: columns?.call(Flight.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Flight] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Flight?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FlightUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Flight>(
      id,
      columnValues: columnValues(Flight.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Flight]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Flight>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FlightUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<FlightTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FlightTable>? orderBy,
    _is.OrderByListBuilder<FlightTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Flight>(
      columnValues: columnValues(Flight.t.updateTable),
      where: where(Flight.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Flight.t),
      orderByList: orderByList?.call(Flight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Flight]s in the list and returns the deleted rows.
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
  Future<List<Flight>> delete(
    _is.DatabaseSession session,
    List<Flight> rows, {
    _is.OrderByBuilder<FlightTable>? orderBy,
    _is.OrderByListBuilder<FlightTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Flight>(
      rows,
      orderBy: orderBy?.call(Flight.t),
      orderByList: orderByList?.call(Flight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Flight].
  Future<Flight> deleteRow(
    _is.DatabaseSession session,
    Flight row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Flight>(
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
  Future<List<Flight>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FlightTable> where,
    _is.OrderByBuilder<FlightTable>? orderBy,
    _is.OrderByListBuilder<FlightTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Flight>(
      where: where(Flight.t),
      orderBy: orderBy?.call(Flight.t),
      orderByList: orderByList?.call(Flight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FlightTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Flight>(
      where: where?.call(Flight.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Flight] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FlightTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Flight>(
      where: where(Flight.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
