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

abstract class PoolMember
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PoolMember._({
    this.id,
    required this.externalId,
    required this.poolRowId,
    required this.userRowId,
    required this.flightRowId,
    required this.poolId,
    required this.userId,
    required this.flightId,
    required this.membershipStatus,
    DateTime? joinedAt,
    this.confirmedAt,
    required this.plannedAt,
    required this.guaranteeCutoffAt,
    required this.guaranteeEligible,
    required this.guaranteeStatus,
    required this.estimatedFarePaise,
    String? fallbackStatus,
  }) : joinedAt = joinedAt ?? DateTime.now(),
       fallbackStatus = fallbackStatus ?? 'NONE';

  factory PoolMember({
    int? id,
    required String externalId,
    required int poolRowId,
    required int userRowId,
    required int flightRowId,
    required String poolId,
    required String userId,
    required String flightId,
    required String membershipStatus,
    DateTime? joinedAt,
    DateTime? confirmedAt,
    required DateTime plannedAt,
    required DateTime guaranteeCutoffAt,
    required bool guaranteeEligible,
    required String guaranteeStatus,
    required int estimatedFarePaise,
    String? fallbackStatus,
  }) = _PoolMemberImpl;

  factory PoolMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return PoolMember(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      poolRowId: jsonSerialization['poolRowId'] as int,
      userRowId: jsonSerialization['userRowId'] as int,
      flightRowId: jsonSerialization['flightRowId'] as int,
      poolId: jsonSerialization['poolId'] as String,
      userId: jsonSerialization['userId'] as String,
      flightId: jsonSerialization['flightId'] as String,
      membershipStatus: jsonSerialization['membershipStatus'] as String,
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      confirmedAt: jsonSerialization['confirmedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['confirmedAt'],
            ),
      plannedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['plannedAt'],
      ),
      guaranteeCutoffAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['guaranteeCutoffAt'],
      ),
      guaranteeEligible: _is.BoolJsonExtension.fromJson(
        jsonSerialization['guaranteeEligible'],
      ),
      guaranteeStatus: jsonSerialization['guaranteeStatus'] as String,
      estimatedFarePaise: jsonSerialization['estimatedFarePaise'] as int,
      fallbackStatus: jsonSerialization['fallbackStatus'] as String?,
    );
  }

  static final t = PoolMemberTable();

  static const db = PoolMemberRepository._();

  @override
  int? id;

  String externalId;

  int poolRowId;

  int userRowId;

  int flightRowId;

  String poolId;

  String userId;

  String flightId;

  String membershipStatus;

  DateTime joinedAt;

  DateTime? confirmedAt;

  DateTime plannedAt;

  DateTime guaranteeCutoffAt;

  bool guaranteeEligible;

  String guaranteeStatus;

  int estimatedFarePaise;

  String fallbackStatus;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PoolMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PoolMember copyWith({
    int? id,
    String? externalId,
    int? poolRowId,
    int? userRowId,
    int? flightRowId,
    String? poolId,
    String? userId,
    String? flightId,
    String? membershipStatus,
    DateTime? joinedAt,
    DateTime? confirmedAt = const _is.$UndefinedDateTime(),
    DateTime? plannedAt,
    DateTime? guaranteeCutoffAt,
    bool? guaranteeEligible,
    String? guaranteeStatus,
    int? estimatedFarePaise,
    String? fallbackStatus,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PoolMember',
      if (id != null) 'id': id,
      'externalId': externalId,
      'poolRowId': poolRowId,
      'userRowId': userRowId,
      'flightRowId': flightRowId,
      'poolId': poolId,
      'userId': userId,
      'flightId': flightId,
      'membershipStatus': membershipStatus,
      'joinedAt': joinedAt.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
      'plannedAt': plannedAt.toJson(),
      'guaranteeCutoffAt': guaranteeCutoffAt.toJson(),
      'guaranteeEligible': guaranteeEligible,
      'guaranteeStatus': guaranteeStatus,
      'estimatedFarePaise': estimatedFarePaise,
      'fallbackStatus': fallbackStatus,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PoolMember',
      if (id != null) 'id': id,
      'externalId': externalId,
      'poolRowId': poolRowId,
      'userRowId': userRowId,
      'flightRowId': flightRowId,
      'poolId': poolId,
      'userId': userId,
      'flightId': flightId,
      'membershipStatus': membershipStatus,
      'joinedAt': joinedAt.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
      'plannedAt': plannedAt.toJson(),
      'guaranteeCutoffAt': guaranteeCutoffAt.toJson(),
      'guaranteeEligible': guaranteeEligible,
      'guaranteeStatus': guaranteeStatus,
      'estimatedFarePaise': estimatedFarePaise,
      'fallbackStatus': fallbackStatus,
    };
  }

  static PoolMemberInclude include() {
    return PoolMemberInclude._();
  }

  static PoolMemberIncludeList includeList({
    _is.WhereExpressionBuilder<PoolMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PoolMemberTable>? orderBy,
    _is.OrderByListBuilder<PoolMemberTable>? orderByList,
    PoolMemberInclude? include,
  }) {
    return PoolMemberIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PoolMember.t),
      orderByList: orderByList?.call(PoolMember.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PoolMemberImpl extends PoolMember {
  _PoolMemberImpl({
    int? id,
    required String externalId,
    required int poolRowId,
    required int userRowId,
    required int flightRowId,
    required String poolId,
    required String userId,
    required String flightId,
    required String membershipStatus,
    DateTime? joinedAt,
    DateTime? confirmedAt,
    required DateTime plannedAt,
    required DateTime guaranteeCutoffAt,
    required bool guaranteeEligible,
    required String guaranteeStatus,
    required int estimatedFarePaise,
    String? fallbackStatus,
  }) : super._(
         id: id,
         externalId: externalId,
         poolRowId: poolRowId,
         userRowId: userRowId,
         flightRowId: flightRowId,
         poolId: poolId,
         userId: userId,
         flightId: flightId,
         membershipStatus: membershipStatus,
         joinedAt: joinedAt,
         confirmedAt: confirmedAt,
         plannedAt: plannedAt,
         guaranteeCutoffAt: guaranteeCutoffAt,
         guaranteeEligible: guaranteeEligible,
         guaranteeStatus: guaranteeStatus,
         estimatedFarePaise: estimatedFarePaise,
         fallbackStatus: fallbackStatus,
       );

  /// Returns a shallow copy of this [PoolMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PoolMember copyWith({
    Object? id = _Undefined,
    String? externalId,
    int? poolRowId,
    int? userRowId,
    int? flightRowId,
    String? poolId,
    String? userId,
    String? flightId,
    String? membershipStatus,
    DateTime? joinedAt,
    DateTime? confirmedAt = const _is.$UndefinedDateTime(),
    DateTime? plannedAt,
    DateTime? guaranteeCutoffAt,
    bool? guaranteeEligible,
    String? guaranteeStatus,
    int? estimatedFarePaise,
    String? fallbackStatus,
  }) {
    return PoolMember(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      poolRowId: poolRowId ?? this.poolRowId,
      userRowId: userRowId ?? this.userRowId,
      flightRowId: flightRowId ?? this.flightRowId,
      poolId: poolId ?? this.poolId,
      userId: userId ?? this.userId,
      flightId: flightId ?? this.flightId,
      membershipStatus: membershipStatus ?? this.membershipStatus,
      joinedAt: joinedAt ?? this.joinedAt,
      confirmedAt: confirmedAt is _is.UndefinedSentinel
          ? this.confirmedAt
          : confirmedAt,
      plannedAt: plannedAt ?? this.plannedAt,
      guaranteeCutoffAt: guaranteeCutoffAt ?? this.guaranteeCutoffAt,
      guaranteeEligible: guaranteeEligible ?? this.guaranteeEligible,
      guaranteeStatus: guaranteeStatus ?? this.guaranteeStatus,
      estimatedFarePaise: estimatedFarePaise ?? this.estimatedFarePaise,
      fallbackStatus: fallbackStatus ?? this.fallbackStatus,
    );
  }
}

class PoolMemberUpdateTable extends _is.UpdateTable<PoolMemberTable> {
  PoolMemberUpdateTable(super.table);

  _is.ColumnValue<String, String> externalId(String value) => _is.ColumnValue(
    table.externalId,
    value,
  );

  _is.ColumnValue<int, int> poolRowId(int value) => _is.ColumnValue(
    table.poolRowId,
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

  _is.ColumnValue<String, String> poolId(String value) => _is.ColumnValue(
    table.poolId,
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

  _is.ColumnValue<String, String> membershipStatus(String value) =>
      _is.ColumnValue(
        table.membershipStatus,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _is.ColumnValue(
        table.joinedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> confirmedAt(DateTime? value) =>
      _is.ColumnValue(
        table.confirmedAt,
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

  _is.ColumnValue<String, String> guaranteeStatus(String value) =>
      _is.ColumnValue(
        table.guaranteeStatus,
        value,
      );

  _is.ColumnValue<int, int> estimatedFarePaise(int value) => _is.ColumnValue(
    table.estimatedFarePaise,
    value,
  );

  _is.ColumnValue<String, String> fallbackStatus(String value) =>
      _is.ColumnValue(
        table.fallbackStatus,
        value,
      );
}

class PoolMemberTable extends _is.Table<int?> {
  PoolMemberTable({super.tableRelation}) : super(tableName: 'pool_member') {
    updateTable = PoolMemberUpdateTable(this);
    externalId = _is.ColumnString(
      'externalId',
      this,
    );
    poolRowId = _is.ColumnInt(
      'poolRowId',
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
    poolId = _is.ColumnString(
      'poolId',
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
    membershipStatus = _is.ColumnString(
      'membershipStatus',
      this,
    );
    joinedAt = _is.ColumnDateTime(
      'joinedAt',
      this,
      hasDefault: true,
    );
    confirmedAt = _is.ColumnDateTime(
      'confirmedAt',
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
    guaranteeStatus = _is.ColumnString(
      'guaranteeStatus',
      this,
    );
    estimatedFarePaise = _is.ColumnInt(
      'estimatedFarePaise',
      this,
    );
    fallbackStatus = _is.ColumnString(
      'fallbackStatus',
      this,
      hasDefault: true,
    );
  }

  late final PoolMemberUpdateTable updateTable;

  late final _is.ColumnString externalId;

  late final _is.ColumnInt poolRowId;

  late final _is.ColumnInt userRowId;

  late final _is.ColumnInt flightRowId;

  late final _is.ColumnString poolId;

  late final _is.ColumnString userId;

  late final _is.ColumnString flightId;

  late final _is.ColumnString membershipStatus;

  late final _is.ColumnDateTime joinedAt;

  late final _is.ColumnDateTime confirmedAt;

  late final _is.ColumnDateTime plannedAt;

  late final _is.ColumnDateTime guaranteeCutoffAt;

  late final _is.ColumnBool guaranteeEligible;

  late final _is.ColumnString guaranteeStatus;

  late final _is.ColumnInt estimatedFarePaise;

  late final _is.ColumnString fallbackStatus;

  @override
  List<_is.Column> get columns => [
    id,
    externalId,
    poolRowId,
    userRowId,
    flightRowId,
    poolId,
    userId,
    flightId,
    membershipStatus,
    joinedAt,
    confirmedAt,
    plannedAt,
    guaranteeCutoffAt,
    guaranteeEligible,
    guaranteeStatus,
    estimatedFarePaise,
    fallbackStatus,
  ];
}

class PoolMemberInclude extends _is.IncludeObject {
  PoolMemberInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PoolMember.t;
}

class PoolMemberIncludeList extends _is.IncludeList {
  PoolMemberIncludeList._({
    _is.WhereExpressionBuilder<PoolMemberTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PoolMember.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PoolMember.t;
}

class PoolMemberRepository {
  const PoolMemberRepository._();

  /// Returns a list of [PoolMember]s matching the given query parameters.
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
  Future<List<PoolMember>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PoolMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PoolMemberTable>? orderBy,
    _is.OrderByListBuilder<PoolMemberTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PoolMember>(
      where: where?.call(PoolMember.t),
      orderBy: orderBy?.call(PoolMember.t),
      orderByList: orderByList?.call(PoolMember.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PoolMember]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PoolMember.t`.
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
  _ida.Stream<List<PoolMember>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PoolMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PoolMemberTable>? orderBy,
    _is.OrderByListBuilder<PoolMemberTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PoolMember>(
      where: where?.call(PoolMember.t),
      orderBy: orderBy?.call(PoolMember.t),
      orderByList: orderByList?.call(PoolMember.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PoolMember] matching the given query parameters.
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
  Future<PoolMember?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PoolMemberTable>? where,
    int? offset,
    _is.OrderByBuilder<PoolMemberTable>? orderBy,
    _is.OrderByListBuilder<PoolMemberTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PoolMember>(
      where: where?.call(PoolMember.t),
      orderBy: orderBy?.call(PoolMember.t),
      orderByList: orderByList?.call(PoolMember.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PoolMember] by its [id] or null if no such row exists.
  Future<PoolMember?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PoolMember>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PoolMember]s in the list and returns the inserted rows.
  ///
  /// The returned [PoolMember]s will have their `id` fields set.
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
  Future<List<PoolMember>> insert(
    _is.DatabaseSession session,
    List<PoolMember> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PoolMember>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PoolMember] and returns the inserted row.
  ///
  /// The returned [PoolMember] will have its `id` field set.
  Future<PoolMember> insertRow(
    _is.DatabaseSession session,
    PoolMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PoolMember>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PoolMember]s in the list and returns the resulting rows.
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
  /// The returned [PoolMember]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PoolMember>> upsert(
    _is.DatabaseSession session,
    List<PoolMember> rows, {
    required _is.ColumnSelections<PoolMemberTable> conflictColumns,
    _is.ColumnSelections<PoolMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<PoolMemberTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PoolMember>(
      rows,
      conflictColumns: conflictColumns(PoolMember.t),
      updateColumns: updateColumns?.call(PoolMember.t),
      updateWhere: updateWhere?.call(PoolMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PoolMember] and returns the resulting row.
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
  /// The returned [PoolMember] will have its `id` field set.
  Future<PoolMember?> upsertRow(
    _is.DatabaseSession session,
    PoolMember row, {
    required _is.ColumnSelections<PoolMemberTable> conflictColumns,
    _is.ColumnSelections<PoolMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<PoolMemberTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PoolMember>(
      row,
      conflictColumns: conflictColumns(PoolMember.t),
      updateColumns: updateColumns?.call(PoolMember.t),
      updateWhere: updateWhere?.call(PoolMember.t),
      transaction: transaction,
    );
  }

  /// Updates all [PoolMember]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PoolMember>> update(
    _is.DatabaseSession session,
    List<PoolMember> rows, {
    _is.ColumnSelections<PoolMemberTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PoolMember>(
      rows,
      columns: columns?.call(PoolMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PoolMember]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PoolMember> updateRow(
    _is.DatabaseSession session,
    PoolMember row, {
    _is.ColumnSelections<PoolMemberTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PoolMember>(
      row,
      columns: columns?.call(PoolMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PoolMember] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PoolMember?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PoolMemberUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PoolMember>(
      id,
      columnValues: columnValues(PoolMember.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PoolMember]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PoolMember>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PoolMemberUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PoolMemberTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PoolMemberTable>? orderBy,
    _is.OrderByListBuilder<PoolMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PoolMember>(
      columnValues: columnValues(PoolMember.t.updateTable),
      where: where(PoolMember.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PoolMember.t),
      orderByList: orderByList?.call(PoolMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PoolMember]s in the list and returns the deleted rows.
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
  Future<List<PoolMember>> delete(
    _is.DatabaseSession session,
    List<PoolMember> rows, {
    _is.OrderByBuilder<PoolMemberTable>? orderBy,
    _is.OrderByListBuilder<PoolMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PoolMember>(
      rows,
      orderBy: orderBy?.call(PoolMember.t),
      orderByList: orderByList?.call(PoolMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PoolMember].
  Future<PoolMember> deleteRow(
    _is.DatabaseSession session,
    PoolMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PoolMember>(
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
  Future<List<PoolMember>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PoolMemberTable> where,
    _is.OrderByBuilder<PoolMemberTable>? orderBy,
    _is.OrderByListBuilder<PoolMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PoolMember>(
      where: where(PoolMember.t),
      orderBy: orderBy?.call(PoolMember.t),
      orderByList: orderByList?.call(PoolMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PoolMemberTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PoolMember>(
      where: where?.call(PoolMember.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PoolMember] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PoolMemberTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PoolMember>(
      where: where(PoolMember.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
