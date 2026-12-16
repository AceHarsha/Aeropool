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

abstract class AeroUser
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AeroUser._({
    this.id,
    required this.externalId,
    required this.fullName,
    required this.displayName,
    required this.email,
    required this.verificationMethod,
    required this.verificationStatus,
    bool? verificationIsSimulated,
    this.corporateDomain,
    this.linkedinProfileUrl,
    required this.gender,
    required this.genderPreference,
    required this.luggageSize,
    int? luggageUnits,
    this.destinationZoneId,
    double? rating,
    bool? ratingIsSimulated,
    int? completedRides,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : verificationIsSimulated = verificationIsSimulated ?? true,
       luggageUnits = luggageUnits ?? 2,
       rating = rating ?? 5.0,
       ratingIsSimulated = ratingIsSimulated ?? true,
       completedRides = completedRides ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory AeroUser({
    int? id,
    required String externalId,
    required String fullName,
    required String displayName,
    required String email,
    required String verificationMethod,
    required String verificationStatus,
    bool? verificationIsSimulated,
    String? corporateDomain,
    String? linkedinProfileUrl,
    required String gender,
    required String genderPreference,
    required String luggageSize,
    int? luggageUnits,
    String? destinationZoneId,
    double? rating,
    bool? ratingIsSimulated,
    int? completedRides,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AeroUserImpl;

  factory AeroUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return AeroUser(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      fullName: jsonSerialization['fullName'] as String,
      displayName: jsonSerialization['displayName'] as String,
      email: jsonSerialization['email'] as String,
      verificationMethod: jsonSerialization['verificationMethod'] as String,
      verificationStatus: jsonSerialization['verificationStatus'] as String,
      verificationIsSimulated:
          jsonSerialization['verificationIsSimulated'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['verificationIsSimulated'],
            ),
      corporateDomain: jsonSerialization['corporateDomain'] as String?,
      linkedinProfileUrl: jsonSerialization['linkedinProfileUrl'] as String?,
      gender: jsonSerialization['gender'] as String,
      genderPreference: jsonSerialization['genderPreference'] as String,
      luggageSize: jsonSerialization['luggageSize'] as String,
      luggageUnits: jsonSerialization['luggageUnits'] as int?,
      destinationZoneId: jsonSerialization['destinationZoneId'] as String?,
      rating: (jsonSerialization['rating'] as num?)?.toDouble(),
      ratingIsSimulated: jsonSerialization['ratingIsSimulated'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['ratingIsSimulated'],
            ),
      completedRides: jsonSerialization['completedRides'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = AeroUserTable();

  static const db = AeroUserRepository._();

  @override
  int? id;

  String externalId;

  String fullName;

  String displayName;

  String email;

  String verificationMethod;

  String verificationStatus;

  bool verificationIsSimulated;

  String? corporateDomain;

  String? linkedinProfileUrl;

  String gender;

  String genderPreference;

  String luggageSize;

  int luggageUnits;

  String? destinationZoneId;

  double rating;

  bool ratingIsSimulated;

  int completedRides;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AeroUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AeroUser copyWith({
    int? id,
    String? externalId,
    String? fullName,
    String? displayName,
    String? email,
    String? verificationMethod,
    String? verificationStatus,
    bool? verificationIsSimulated,
    String? corporateDomain,
    String? linkedinProfileUrl,
    String? gender,
    String? genderPreference,
    String? luggageSize,
    int? luggageUnits,
    String? destinationZoneId,
    double? rating,
    bool? ratingIsSimulated,
    int? completedRides,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AeroUser',
      if (id != null) 'id': id,
      'externalId': externalId,
      'fullName': fullName,
      'displayName': displayName,
      'email': email,
      'verificationMethod': verificationMethod,
      'verificationStatus': verificationStatus,
      'verificationIsSimulated': verificationIsSimulated,
      if (corporateDomain != null) 'corporateDomain': corporateDomain,
      if (linkedinProfileUrl != null) 'linkedinProfileUrl': linkedinProfileUrl,
      'gender': gender,
      'genderPreference': genderPreference,
      'luggageSize': luggageSize,
      'luggageUnits': luggageUnits,
      if (destinationZoneId != null) 'destinationZoneId': destinationZoneId,
      'rating': rating,
      'ratingIsSimulated': ratingIsSimulated,
      'completedRides': completedRides,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AeroUser',
      if (id != null) 'id': id,
      'externalId': externalId,
      'fullName': fullName,
      'displayName': displayName,
      'email': email,
      'verificationMethod': verificationMethod,
      'verificationStatus': verificationStatus,
      'verificationIsSimulated': verificationIsSimulated,
      if (corporateDomain != null) 'corporateDomain': corporateDomain,
      if (linkedinProfileUrl != null) 'linkedinProfileUrl': linkedinProfileUrl,
      'gender': gender,
      'genderPreference': genderPreference,
      'luggageSize': luggageSize,
      'luggageUnits': luggageUnits,
      if (destinationZoneId != null) 'destinationZoneId': destinationZoneId,
      'rating': rating,
      'ratingIsSimulated': ratingIsSimulated,
      'completedRides': completedRides,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static AeroUserInclude include() {
    return AeroUserInclude._();
  }

  static AeroUserIncludeList includeList({
    _is.WhereExpressionBuilder<AeroUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AeroUserTable>? orderBy,
    _is.OrderByListBuilder<AeroUserTable>? orderByList,
    AeroUserInclude? include,
  }) {
    return AeroUserIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AeroUser.t),
      orderByList: orderByList?.call(AeroUser.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AeroUserImpl extends AeroUser {
  _AeroUserImpl({
    int? id,
    required String externalId,
    required String fullName,
    required String displayName,
    required String email,
    required String verificationMethod,
    required String verificationStatus,
    bool? verificationIsSimulated,
    String? corporateDomain,
    String? linkedinProfileUrl,
    required String gender,
    required String genderPreference,
    required String luggageSize,
    int? luggageUnits,
    String? destinationZoneId,
    double? rating,
    bool? ratingIsSimulated,
    int? completedRides,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         externalId: externalId,
         fullName: fullName,
         displayName: displayName,
         email: email,
         verificationMethod: verificationMethod,
         verificationStatus: verificationStatus,
         verificationIsSimulated: verificationIsSimulated,
         corporateDomain: corporateDomain,
         linkedinProfileUrl: linkedinProfileUrl,
         gender: gender,
         genderPreference: genderPreference,
         luggageSize: luggageSize,
         luggageUnits: luggageUnits,
         destinationZoneId: destinationZoneId,
         rating: rating,
         ratingIsSimulated: ratingIsSimulated,
         completedRides: completedRides,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AeroUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AeroUser copyWith({
    Object? id = _Undefined,
    String? externalId,
    String? fullName,
    String? displayName,
    String? email,
    String? verificationMethod,
    String? verificationStatus,
    bool? verificationIsSimulated,
    Object? corporateDomain = _Undefined,
    Object? linkedinProfileUrl = _Undefined,
    String? gender,
    String? genderPreference,
    String? luggageSize,
    int? luggageUnits,
    Object? destinationZoneId = _Undefined,
    double? rating,
    bool? ratingIsSimulated,
    int? completedRides,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AeroUser(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      fullName: fullName ?? this.fullName,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      verificationMethod: verificationMethod ?? this.verificationMethod,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      verificationIsSimulated:
          verificationIsSimulated ?? this.verificationIsSimulated,
      corporateDomain: corporateDomain is String?
          ? corporateDomain
          : this.corporateDomain,
      linkedinProfileUrl: linkedinProfileUrl is String?
          ? linkedinProfileUrl
          : this.linkedinProfileUrl,
      gender: gender ?? this.gender,
      genderPreference: genderPreference ?? this.genderPreference,
      luggageSize: luggageSize ?? this.luggageSize,
      luggageUnits: luggageUnits ?? this.luggageUnits,
      destinationZoneId: destinationZoneId is String?
          ? destinationZoneId
          : this.destinationZoneId,
      rating: rating ?? this.rating,
      ratingIsSimulated: ratingIsSimulated ?? this.ratingIsSimulated,
      completedRides: completedRides ?? this.completedRides,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class AeroUserUpdateTable extends _is.UpdateTable<AeroUserTable> {
  AeroUserUpdateTable(super.table);

  _is.ColumnValue<String, String> externalId(String value) => _is.ColumnValue(
    table.externalId,
    value,
  );

  _is.ColumnValue<String, String> fullName(String value) => _is.ColumnValue(
    table.fullName,
    value,
  );

  _is.ColumnValue<String, String> displayName(String value) => _is.ColumnValue(
    table.displayName,
    value,
  );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> verificationMethod(String value) =>
      _is.ColumnValue(
        table.verificationMethod,
        value,
      );

  _is.ColumnValue<String, String> verificationStatus(String value) =>
      _is.ColumnValue(
        table.verificationStatus,
        value,
      );

  _is.ColumnValue<bool, bool> verificationIsSimulated(bool value) =>
      _is.ColumnValue(
        table.verificationIsSimulated,
        value,
      );

  _is.ColumnValue<String, String> corporateDomain(String? value) =>
      _is.ColumnValue(
        table.corporateDomain,
        value,
      );

  _is.ColumnValue<String, String> linkedinProfileUrl(String? value) =>
      _is.ColumnValue(
        table.linkedinProfileUrl,
        value,
      );

  _is.ColumnValue<String, String> gender(String value) => _is.ColumnValue(
    table.gender,
    value,
  );

  _is.ColumnValue<String, String> genderPreference(String value) =>
      _is.ColumnValue(
        table.genderPreference,
        value,
      );

  _is.ColumnValue<String, String> luggageSize(String value) => _is.ColumnValue(
    table.luggageSize,
    value,
  );

  _is.ColumnValue<int, int> luggageUnits(int value) => _is.ColumnValue(
    table.luggageUnits,
    value,
  );

  _is.ColumnValue<String, String> destinationZoneId(String? value) =>
      _is.ColumnValue(
        table.destinationZoneId,
        value,
      );

  _is.ColumnValue<double, double> rating(double value) => _is.ColumnValue(
    table.rating,
    value,
  );

  _is.ColumnValue<bool, bool> ratingIsSimulated(bool value) => _is.ColumnValue(
    table.ratingIsSimulated,
    value,
  );

  _is.ColumnValue<int, int> completedRides(int value) => _is.ColumnValue(
    table.completedRides,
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

class AeroUserTable extends _is.Table<int?> {
  AeroUserTable({super.tableRelation}) : super(tableName: 'aero_user') {
    updateTable = AeroUserUpdateTable(this);
    externalId = _is.ColumnString(
      'externalId',
      this,
    );
    fullName = _is.ColumnString(
      'fullName',
      this,
    );
    displayName = _is.ColumnString(
      'displayName',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    verificationMethod = _is.ColumnString(
      'verificationMethod',
      this,
    );
    verificationStatus = _is.ColumnString(
      'verificationStatus',
      this,
    );
    verificationIsSimulated = _is.ColumnBool(
      'verificationIsSimulated',
      this,
      hasDefault: true,
    );
    corporateDomain = _is.ColumnString(
      'corporateDomain',
      this,
    );
    linkedinProfileUrl = _is.ColumnString(
      'linkedinProfileUrl',
      this,
    );
    gender = _is.ColumnString(
      'gender',
      this,
    );
    genderPreference = _is.ColumnString(
      'genderPreference',
      this,
    );
    luggageSize = _is.ColumnString(
      'luggageSize',
      this,
    );
    luggageUnits = _is.ColumnInt(
      'luggageUnits',
      this,
      hasDefault: true,
    );
    destinationZoneId = _is.ColumnString(
      'destinationZoneId',
      this,
    );
    rating = _is.ColumnDouble(
      'rating',
      this,
      hasDefault: true,
    );
    ratingIsSimulated = _is.ColumnBool(
      'ratingIsSimulated',
      this,
      hasDefault: true,
    );
    completedRides = _is.ColumnInt(
      'completedRides',
      this,
      hasDefault: true,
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

  late final AeroUserUpdateTable updateTable;

  late final _is.ColumnString externalId;

  late final _is.ColumnString fullName;

  late final _is.ColumnString displayName;

  late final _is.ColumnString email;

  late final _is.ColumnString verificationMethod;

  late final _is.ColumnString verificationStatus;

  late final _is.ColumnBool verificationIsSimulated;

  late final _is.ColumnString corporateDomain;

  late final _is.ColumnString linkedinProfileUrl;

  late final _is.ColumnString gender;

  late final _is.ColumnString genderPreference;

  late final _is.ColumnString luggageSize;

  late final _is.ColumnInt luggageUnits;

  late final _is.ColumnString destinationZoneId;

  late final _is.ColumnDouble rating;

  late final _is.ColumnBool ratingIsSimulated;

  late final _is.ColumnInt completedRides;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    externalId,
    fullName,
    displayName,
    email,
    verificationMethod,
    verificationStatus,
    verificationIsSimulated,
    corporateDomain,
    linkedinProfileUrl,
    gender,
    genderPreference,
    luggageSize,
    luggageUnits,
    destinationZoneId,
    rating,
    ratingIsSimulated,
    completedRides,
    createdAt,
    updatedAt,
  ];
}

class AeroUserInclude extends _is.IncludeObject {
  AeroUserInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AeroUser.t;
}

class AeroUserIncludeList extends _is.IncludeList {
  AeroUserIncludeList._({
    _is.WhereExpressionBuilder<AeroUserTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AeroUser.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AeroUser.t;
}

class AeroUserRepository {
  const AeroUserRepository._();

  /// Returns a list of [AeroUser]s matching the given query parameters.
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
  Future<List<AeroUser>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AeroUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AeroUserTable>? orderBy,
    _is.OrderByListBuilder<AeroUserTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AeroUser>(
      where: where?.call(AeroUser.t),
      orderBy: orderBy?.call(AeroUser.t),
      orderByList: orderByList?.call(AeroUser.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AeroUser]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AeroUser.t`.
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
  _ida.Stream<List<AeroUser>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AeroUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AeroUserTable>? orderBy,
    _is.OrderByListBuilder<AeroUserTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AeroUser>(
      where: where?.call(AeroUser.t),
      orderBy: orderBy?.call(AeroUser.t),
      orderByList: orderByList?.call(AeroUser.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AeroUser] matching the given query parameters.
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
  Future<AeroUser?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AeroUserTable>? where,
    int? offset,
    _is.OrderByBuilder<AeroUserTable>? orderBy,
    _is.OrderByListBuilder<AeroUserTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AeroUser>(
      where: where?.call(AeroUser.t),
      orderBy: orderBy?.call(AeroUser.t),
      orderByList: orderByList?.call(AeroUser.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AeroUser] by its [id] or null if no such row exists.
  Future<AeroUser?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AeroUser>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AeroUser]s in the list and returns the inserted rows.
  ///
  /// The returned [AeroUser]s will have their `id` fields set.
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
  Future<List<AeroUser>> insert(
    _is.DatabaseSession session,
    List<AeroUser> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AeroUser>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AeroUser] and returns the inserted row.
  ///
  /// The returned [AeroUser] will have its `id` field set.
  Future<AeroUser> insertRow(
    _is.DatabaseSession session,
    AeroUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AeroUser>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AeroUser]s in the list and returns the resulting rows.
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
  /// The returned [AeroUser]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AeroUser>> upsert(
    _is.DatabaseSession session,
    List<AeroUser> rows, {
    required _is.ColumnSelections<AeroUserTable> conflictColumns,
    _is.ColumnSelections<AeroUserTable>? updateColumns,
    _is.WhereExpressionBuilder<AeroUserTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AeroUser>(
      rows,
      conflictColumns: conflictColumns(AeroUser.t),
      updateColumns: updateColumns?.call(AeroUser.t),
      updateWhere: updateWhere?.call(AeroUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AeroUser] and returns the resulting row.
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
  /// The returned [AeroUser] will have its `id` field set.
  Future<AeroUser?> upsertRow(
    _is.DatabaseSession session,
    AeroUser row, {
    required _is.ColumnSelections<AeroUserTable> conflictColumns,
    _is.ColumnSelections<AeroUserTable>? updateColumns,
    _is.WhereExpressionBuilder<AeroUserTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AeroUser>(
      row,
      conflictColumns: conflictColumns(AeroUser.t),
      updateColumns: updateColumns?.call(AeroUser.t),
      updateWhere: updateWhere?.call(AeroUser.t),
      transaction: transaction,
    );
  }

  /// Updates all [AeroUser]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AeroUser>> update(
    _is.DatabaseSession session,
    List<AeroUser> rows, {
    _is.ColumnSelections<AeroUserTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AeroUser>(
      rows,
      columns: columns?.call(AeroUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AeroUser]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AeroUser> updateRow(
    _is.DatabaseSession session,
    AeroUser row, {
    _is.ColumnSelections<AeroUserTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AeroUser>(
      row,
      columns: columns?.call(AeroUser.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AeroUser] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AeroUser?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AeroUserUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AeroUser>(
      id,
      columnValues: columnValues(AeroUser.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AeroUser]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AeroUser>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AeroUserUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AeroUserTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AeroUserTable>? orderBy,
    _is.OrderByListBuilder<AeroUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AeroUser>(
      columnValues: columnValues(AeroUser.t.updateTable),
      where: where(AeroUser.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AeroUser.t),
      orderByList: orderByList?.call(AeroUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AeroUser]s in the list and returns the deleted rows.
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
  Future<List<AeroUser>> delete(
    _is.DatabaseSession session,
    List<AeroUser> rows, {
    _is.OrderByBuilder<AeroUserTable>? orderBy,
    _is.OrderByListBuilder<AeroUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AeroUser>(
      rows,
      orderBy: orderBy?.call(AeroUser.t),
      orderByList: orderByList?.call(AeroUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AeroUser].
  Future<AeroUser> deleteRow(
    _is.DatabaseSession session,
    AeroUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AeroUser>(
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
  Future<List<AeroUser>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AeroUserTable> where,
    _is.OrderByBuilder<AeroUserTable>? orderBy,
    _is.OrderByListBuilder<AeroUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AeroUser>(
      where: where(AeroUser.t),
      orderBy: orderBy?.call(AeroUser.t),
      orderByList: orderByList?.call(AeroUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AeroUserTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AeroUser>(
      where: where?.call(AeroUser.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AeroUser] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AeroUserTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AeroUser>(
      where: where(AeroUser.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
