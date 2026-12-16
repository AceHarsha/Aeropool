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

abstract class FallbackOffer
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  FallbackOffer._({
    this.id,
    required this.externalId,
    required this.userRowId,
    this.poolMemberRowId,
    required this.userId,
    this.poolMemberId,
    this.tripId,
    required this.offerType,
    required this.providerName,
    required this.estimatedPricePaise,
    required this.estimatedWaitMinutes,
    required this.status,
    bool? isSimulated,
    DateTime? offeredAt,
    this.acceptedAt,
    this.reservationReference,
  }) : isSimulated = isSimulated ?? true,
       offeredAt = offeredAt ?? DateTime.now();

  factory FallbackOffer({
    int? id,
    required String externalId,
    required int userRowId,
    int? poolMemberRowId,
    required String userId,
    String? poolMemberId,
    String? tripId,
    required String offerType,
    required String providerName,
    required int estimatedPricePaise,
    required int estimatedWaitMinutes,
    required String status,
    bool? isSimulated,
    DateTime? offeredAt,
    DateTime? acceptedAt,
    String? reservationReference,
  }) = _FallbackOfferImpl;

  factory FallbackOffer.fromJson(Map<String, dynamic> jsonSerialization) {
    return FallbackOffer(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      userRowId: jsonSerialization['userRowId'] as int,
      poolMemberRowId: jsonSerialization['poolMemberRowId'] as int?,
      userId: jsonSerialization['userId'] as String,
      poolMemberId: jsonSerialization['poolMemberId'] as String?,
      tripId: jsonSerialization['tripId'] as String?,
      offerType: jsonSerialization['offerType'] as String,
      providerName: jsonSerialization['providerName'] as String,
      estimatedPricePaise: jsonSerialization['estimatedPricePaise'] as int,
      estimatedWaitMinutes: jsonSerialization['estimatedWaitMinutes'] as int,
      status: jsonSerialization['status'] as String,
      isSimulated: jsonSerialization['isSimulated'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSimulated']),
      offeredAt: jsonSerialization['offeredAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['offeredAt']),
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['acceptedAt']),
      reservationReference:
          jsonSerialization['reservationReference'] as String?,
    );
  }

  static final t = FallbackOfferTable();

  static const db = FallbackOfferRepository._();

  @override
  int? id;

  String externalId;

  int userRowId;

  int? poolMemberRowId;

  String userId;

  String? poolMemberId;

  String? tripId;

  String offerType;

  String providerName;

  int estimatedPricePaise;

  int estimatedWaitMinutes;

  String status;

  bool isSimulated;

  DateTime offeredAt;

  DateTime? acceptedAt;

  String? reservationReference;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [FallbackOffer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FallbackOffer copyWith({
    int? id,
    String? externalId,
    int? userRowId,
    int? poolMemberRowId,
    String? userId,
    String? poolMemberId,
    String? tripId,
    String? offerType,
    String? providerName,
    int? estimatedPricePaise,
    int? estimatedWaitMinutes,
    String? status,
    bool? isSimulated,
    DateTime? offeredAt,
    DateTime? acceptedAt = const _is.$UndefinedDateTime(),
    String? reservationReference,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FallbackOffer',
      if (id != null) 'id': id,
      'externalId': externalId,
      'userRowId': userRowId,
      if (poolMemberRowId != null) 'poolMemberRowId': poolMemberRowId,
      'userId': userId,
      if (poolMemberId != null) 'poolMemberId': poolMemberId,
      if (tripId != null) 'tripId': tripId,
      'offerType': offerType,
      'providerName': providerName,
      'estimatedPricePaise': estimatedPricePaise,
      'estimatedWaitMinutes': estimatedWaitMinutes,
      'status': status,
      'isSimulated': isSimulated,
      'offeredAt': offeredAt.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (reservationReference != null)
        'reservationReference': reservationReference,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FallbackOffer',
      if (id != null) 'id': id,
      'externalId': externalId,
      'userRowId': userRowId,
      if (poolMemberRowId != null) 'poolMemberRowId': poolMemberRowId,
      'userId': userId,
      if (poolMemberId != null) 'poolMemberId': poolMemberId,
      if (tripId != null) 'tripId': tripId,
      'offerType': offerType,
      'providerName': providerName,
      'estimatedPricePaise': estimatedPricePaise,
      'estimatedWaitMinutes': estimatedWaitMinutes,
      'status': status,
      'isSimulated': isSimulated,
      'offeredAt': offeredAt.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (reservationReference != null)
        'reservationReference': reservationReference,
    };
  }

  static FallbackOfferInclude include() {
    return FallbackOfferInclude._();
  }

  static FallbackOfferIncludeList includeList({
    _is.WhereExpressionBuilder<FallbackOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FallbackOfferTable>? orderBy,
    _is.OrderByListBuilder<FallbackOfferTable>? orderByList,
    FallbackOfferInclude? include,
  }) {
    return FallbackOfferIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FallbackOffer.t),
      orderByList: orderByList?.call(FallbackOffer.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FallbackOfferImpl extends FallbackOffer {
  _FallbackOfferImpl({
    int? id,
    required String externalId,
    required int userRowId,
    int? poolMemberRowId,
    required String userId,
    String? poolMemberId,
    String? tripId,
    required String offerType,
    required String providerName,
    required int estimatedPricePaise,
    required int estimatedWaitMinutes,
    required String status,
    bool? isSimulated,
    DateTime? offeredAt,
    DateTime? acceptedAt,
    String? reservationReference,
  }) : super._(
         id: id,
         externalId: externalId,
         userRowId: userRowId,
         poolMemberRowId: poolMemberRowId,
         userId: userId,
         poolMemberId: poolMemberId,
         tripId: tripId,
         offerType: offerType,
         providerName: providerName,
         estimatedPricePaise: estimatedPricePaise,
         estimatedWaitMinutes: estimatedWaitMinutes,
         status: status,
         isSimulated: isSimulated,
         offeredAt: offeredAt,
         acceptedAt: acceptedAt,
         reservationReference: reservationReference,
       );

  /// Returns a shallow copy of this [FallbackOffer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  FallbackOffer copyWith({
    Object? id = _Undefined,
    String? externalId,
    int? userRowId,
    Object? poolMemberRowId = _Undefined,
    String? userId,
    Object? poolMemberId = _Undefined,
    Object? tripId = _Undefined,
    String? offerType,
    String? providerName,
    int? estimatedPricePaise,
    int? estimatedWaitMinutes,
    String? status,
    bool? isSimulated,
    DateTime? offeredAt,
    DateTime? acceptedAt = const _is.$UndefinedDateTime(),
    Object? reservationReference = _Undefined,
  }) {
    return FallbackOffer(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      userRowId: userRowId ?? this.userRowId,
      poolMemberRowId: poolMemberRowId is int?
          ? poolMemberRowId
          : this.poolMemberRowId,
      userId: userId ?? this.userId,
      poolMemberId: poolMemberId is String? ? poolMemberId : this.poolMemberId,
      tripId: tripId is String? ? tripId : this.tripId,
      offerType: offerType ?? this.offerType,
      providerName: providerName ?? this.providerName,
      estimatedPricePaise: estimatedPricePaise ?? this.estimatedPricePaise,
      estimatedWaitMinutes: estimatedWaitMinutes ?? this.estimatedWaitMinutes,
      status: status ?? this.status,
      isSimulated: isSimulated ?? this.isSimulated,
      offeredAt: offeredAt ?? this.offeredAt,
      acceptedAt: acceptedAt is _is.UndefinedSentinel
          ? this.acceptedAt
          : acceptedAt,
      reservationReference: reservationReference is String?
          ? reservationReference
          : this.reservationReference,
    );
  }
}

class FallbackOfferUpdateTable extends _is.UpdateTable<FallbackOfferTable> {
  FallbackOfferUpdateTable(super.table);

  _is.ColumnValue<String, String> externalId(String value) => _is.ColumnValue(
    table.externalId,
    value,
  );

  _is.ColumnValue<int, int> userRowId(int value) => _is.ColumnValue(
    table.userRowId,
    value,
  );

  _is.ColumnValue<int, int> poolMemberRowId(int? value) => _is.ColumnValue(
    table.poolMemberRowId,
    value,
  );

  _is.ColumnValue<String, String> userId(String value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> poolMemberId(String? value) =>
      _is.ColumnValue(
        table.poolMemberId,
        value,
      );

  _is.ColumnValue<String, String> tripId(String? value) => _is.ColumnValue(
    table.tripId,
    value,
  );

  _is.ColumnValue<String, String> offerType(String value) => _is.ColumnValue(
    table.offerType,
    value,
  );

  _is.ColumnValue<String, String> providerName(String value) => _is.ColumnValue(
    table.providerName,
    value,
  );

  _is.ColumnValue<int, int> estimatedPricePaise(int value) => _is.ColumnValue(
    table.estimatedPricePaise,
    value,
  );

  _is.ColumnValue<int, int> estimatedWaitMinutes(int value) => _is.ColumnValue(
    table.estimatedWaitMinutes,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<bool, bool> isSimulated(bool value) => _is.ColumnValue(
    table.isSimulated,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> offeredAt(DateTime value) =>
      _is.ColumnValue(
        table.offeredAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> acceptedAt(DateTime? value) =>
      _is.ColumnValue(
        table.acceptedAt,
        value,
      );

  _is.ColumnValue<String, String> reservationReference(String? value) =>
      _is.ColumnValue(
        table.reservationReference,
        value,
      );
}

class FallbackOfferTable extends _is.Table<int?> {
  FallbackOfferTable({super.tableRelation})
    : super(tableName: 'fallback_offer') {
    updateTable = FallbackOfferUpdateTable(this);
    externalId = _is.ColumnString(
      'externalId',
      this,
    );
    userRowId = _is.ColumnInt(
      'userRowId',
      this,
    );
    poolMemberRowId = _is.ColumnInt(
      'poolMemberRowId',
      this,
    );
    userId = _is.ColumnString(
      'userId',
      this,
    );
    poolMemberId = _is.ColumnString(
      'poolMemberId',
      this,
    );
    tripId = _is.ColumnString(
      'tripId',
      this,
    );
    offerType = _is.ColumnString(
      'offerType',
      this,
    );
    providerName = _is.ColumnString(
      'providerName',
      this,
    );
    estimatedPricePaise = _is.ColumnInt(
      'estimatedPricePaise',
      this,
    );
    estimatedWaitMinutes = _is.ColumnInt(
      'estimatedWaitMinutes',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    isSimulated = _is.ColumnBool(
      'isSimulated',
      this,
      hasDefault: true,
    );
    offeredAt = _is.ColumnDateTime(
      'offeredAt',
      this,
      hasDefault: true,
    );
    acceptedAt = _is.ColumnDateTime(
      'acceptedAt',
      this,
    );
    reservationReference = _is.ColumnString(
      'reservationReference',
      this,
    );
  }

  late final FallbackOfferUpdateTable updateTable;

  late final _is.ColumnString externalId;

  late final _is.ColumnInt userRowId;

  late final _is.ColumnInt poolMemberRowId;

  late final _is.ColumnString userId;

  late final _is.ColumnString poolMemberId;

  late final _is.ColumnString tripId;

  late final _is.ColumnString offerType;

  late final _is.ColumnString providerName;

  late final _is.ColumnInt estimatedPricePaise;

  late final _is.ColumnInt estimatedWaitMinutes;

  late final _is.ColumnString status;

  late final _is.ColumnBool isSimulated;

  late final _is.ColumnDateTime offeredAt;

  late final _is.ColumnDateTime acceptedAt;

  late final _is.ColumnString reservationReference;

  @override
  List<_is.Column> get columns => [
    id,
    externalId,
    userRowId,
    poolMemberRowId,
    userId,
    poolMemberId,
    tripId,
    offerType,
    providerName,
    estimatedPricePaise,
    estimatedWaitMinutes,
    status,
    isSimulated,
    offeredAt,
    acceptedAt,
    reservationReference,
  ];
}

class FallbackOfferInclude extends _is.IncludeObject {
  FallbackOfferInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => FallbackOffer.t;
}

class FallbackOfferIncludeList extends _is.IncludeList {
  FallbackOfferIncludeList._({
    _is.WhereExpressionBuilder<FallbackOfferTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FallbackOffer.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => FallbackOffer.t;
}

class FallbackOfferRepository {
  const FallbackOfferRepository._();

  /// Returns a list of [FallbackOffer]s matching the given query parameters.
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
  Future<List<FallbackOffer>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FallbackOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FallbackOfferTable>? orderBy,
    _is.OrderByListBuilder<FallbackOfferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FallbackOffer>(
      where: where?.call(FallbackOffer.t),
      orderBy: orderBy?.call(FallbackOffer.t),
      orderByList: orderByList?.call(FallbackOffer.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [FallbackOffer]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `FallbackOffer.t`.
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
  _ida.Stream<List<FallbackOffer>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FallbackOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FallbackOfferTable>? orderBy,
    _is.OrderByListBuilder<FallbackOfferTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<FallbackOffer>(
      where: where?.call(FallbackOffer.t),
      orderBy: orderBy?.call(FallbackOffer.t),
      orderByList: orderByList?.call(FallbackOffer.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [FallbackOffer] matching the given query parameters.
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
  Future<FallbackOffer?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FallbackOfferTable>? where,
    int? offset,
    _is.OrderByBuilder<FallbackOfferTable>? orderBy,
    _is.OrderByListBuilder<FallbackOfferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FallbackOffer>(
      where: where?.call(FallbackOffer.t),
      orderBy: orderBy?.call(FallbackOffer.t),
      orderByList: orderByList?.call(FallbackOffer.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FallbackOffer] by its [id] or null if no such row exists.
  Future<FallbackOffer?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FallbackOffer>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FallbackOffer]s in the list and returns the inserted rows.
  ///
  /// The returned [FallbackOffer]s will have their `id` fields set.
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
  Future<List<FallbackOffer>> insert(
    _is.DatabaseSession session,
    List<FallbackOffer> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FallbackOffer>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FallbackOffer] and returns the inserted row.
  ///
  /// The returned [FallbackOffer] will have its `id` field set.
  Future<FallbackOffer> insertRow(
    _is.DatabaseSession session,
    FallbackOffer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FallbackOffer>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FallbackOffer]s in the list and returns the resulting rows.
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
  /// The returned [FallbackOffer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FallbackOffer>> upsert(
    _is.DatabaseSession session,
    List<FallbackOffer> rows, {
    required _is.ColumnSelections<FallbackOfferTable> conflictColumns,
    _is.ColumnSelections<FallbackOfferTable>? updateColumns,
    _is.WhereExpressionBuilder<FallbackOfferTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FallbackOffer>(
      rows,
      conflictColumns: conflictColumns(FallbackOffer.t),
      updateColumns: updateColumns?.call(FallbackOffer.t),
      updateWhere: updateWhere?.call(FallbackOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FallbackOffer] and returns the resulting row.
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
  /// The returned [FallbackOffer] will have its `id` field set.
  Future<FallbackOffer?> upsertRow(
    _is.DatabaseSession session,
    FallbackOffer row, {
    required _is.ColumnSelections<FallbackOfferTable> conflictColumns,
    _is.ColumnSelections<FallbackOfferTable>? updateColumns,
    _is.WhereExpressionBuilder<FallbackOfferTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FallbackOffer>(
      row,
      conflictColumns: conflictColumns(FallbackOffer.t),
      updateColumns: updateColumns?.call(FallbackOffer.t),
      updateWhere: updateWhere?.call(FallbackOffer.t),
      transaction: transaction,
    );
  }

  /// Updates all [FallbackOffer]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FallbackOffer>> update(
    _is.DatabaseSession session,
    List<FallbackOffer> rows, {
    _is.ColumnSelections<FallbackOfferTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FallbackOffer>(
      rows,
      columns: columns?.call(FallbackOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FallbackOffer]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FallbackOffer> updateRow(
    _is.DatabaseSession session,
    FallbackOffer row, {
    _is.ColumnSelections<FallbackOfferTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FallbackOffer>(
      row,
      columns: columns?.call(FallbackOffer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FallbackOffer] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FallbackOffer?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FallbackOfferUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FallbackOffer>(
      id,
      columnValues: columnValues(FallbackOffer.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FallbackOffer]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FallbackOffer>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FallbackOfferUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<FallbackOfferTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FallbackOfferTable>? orderBy,
    _is.OrderByListBuilder<FallbackOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FallbackOffer>(
      columnValues: columnValues(FallbackOffer.t.updateTable),
      where: where(FallbackOffer.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FallbackOffer.t),
      orderByList: orderByList?.call(FallbackOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FallbackOffer]s in the list and returns the deleted rows.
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
  Future<List<FallbackOffer>> delete(
    _is.DatabaseSession session,
    List<FallbackOffer> rows, {
    _is.OrderByBuilder<FallbackOfferTable>? orderBy,
    _is.OrderByListBuilder<FallbackOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FallbackOffer>(
      rows,
      orderBy: orderBy?.call(FallbackOffer.t),
      orderByList: orderByList?.call(FallbackOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FallbackOffer].
  Future<FallbackOffer> deleteRow(
    _is.DatabaseSession session,
    FallbackOffer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FallbackOffer>(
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
  Future<List<FallbackOffer>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FallbackOfferTable> where,
    _is.OrderByBuilder<FallbackOfferTable>? orderBy,
    _is.OrderByListBuilder<FallbackOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FallbackOffer>(
      where: where(FallbackOffer.t),
      orderBy: orderBy?.call(FallbackOffer.t),
      orderByList: orderByList?.call(FallbackOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FallbackOfferTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FallbackOffer>(
      where: where?.call(FallbackOffer.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FallbackOffer] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FallbackOfferTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FallbackOffer>(
      where: where(FallbackOffer.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
