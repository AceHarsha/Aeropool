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

abstract class RideBooking
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideBooking._({
    this.id,
    required this.externalId,
    required this.bookingReference,
    required this.userRowId,
    this.driverRowId,
    required this.userId,
    required this.pickupLocationName,
    required this.dropLocationName,
    required this.vehicleType,
    required this.vehicleName,
    required this.distanceKm,
    required this.estimatedFarePaise,
    required this.estimatedWaitMinutes,
    String? paymentMethod,
    String? status,
    this.pickupLocationId,
    this.dropLocationId,
    this.idempotencyKey,
    this.scheduledAt,
    this.quoteId,
    this.driverId,
    this.driverName,
    this.driverRating,
    this.vehicleModel,
    this.vehiclePlate,
    this.userRating,
    this.cancelledAt,
    this.cancellationReason,
    bool? isSimulated,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : paymentMethod = paymentMethod ?? 'CASH',
       status = status ?? 'REQUESTED',
       isSimulated = isSimulated ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RideBooking({
    int? id,
    required String externalId,
    required String bookingReference,
    required int userRowId,
    int? driverRowId,
    required String userId,
    required String pickupLocationName,
    required String dropLocationName,
    required String vehicleType,
    required String vehicleName,
    required double distanceKm,
    required int estimatedFarePaise,
    required int estimatedWaitMinutes,
    String? paymentMethod,
    String? status,
    String? pickupLocationId,
    String? dropLocationId,
    String? idempotencyKey,
    DateTime? scheduledAt,
    String? quoteId,
    String? driverId,
    String? driverName,
    double? driverRating,
    String? vehicleModel,
    String? vehiclePlate,
    int? userRating,
    DateTime? cancelledAt,
    String? cancellationReason,
    bool? isSimulated,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RideBookingImpl;

  factory RideBooking.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideBooking(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      bookingReference: jsonSerialization['bookingReference'] as String,
      userRowId: jsonSerialization['userRowId'] as int,
      driverRowId: jsonSerialization['driverRowId'] as int?,
      userId: jsonSerialization['userId'] as String,
      pickupLocationName: jsonSerialization['pickupLocationName'] as String,
      dropLocationName: jsonSerialization['dropLocationName'] as String,
      vehicleType: jsonSerialization['vehicleType'] as String,
      vehicleName: jsonSerialization['vehicleName'] as String,
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      estimatedFarePaise: jsonSerialization['estimatedFarePaise'] as int,
      estimatedWaitMinutes: jsonSerialization['estimatedWaitMinutes'] as int,
      paymentMethod: jsonSerialization['paymentMethod'] as String?,
      status: jsonSerialization['status'] as String?,
      pickupLocationId: jsonSerialization['pickupLocationId'] as String?,
      dropLocationId: jsonSerialization['dropLocationId'] as String?,
      idempotencyKey: jsonSerialization['idempotencyKey'] as String?,
      scheduledAt: jsonSerialization['scheduledAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['scheduledAt'],
            ),
      quoteId: jsonSerialization['quoteId'] as String?,
      driverId: jsonSerialization['driverId'] as String?,
      driverName: jsonSerialization['driverName'] as String?,
      driverRating: (jsonSerialization['driverRating'] as num?)?.toDouble(),
      vehicleModel: jsonSerialization['vehicleModel'] as String?,
      vehiclePlate: jsonSerialization['vehiclePlate'] as String?,
      userRating: jsonSerialization['userRating'] as int?,
      cancelledAt: jsonSerialization['cancelledAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['cancelledAt'],
            ),
      cancellationReason: jsonSerialization['cancellationReason'] as String?,
      isSimulated: jsonSerialization['isSimulated'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSimulated']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = RideBookingTable();

  static const db = RideBookingRepository._();

  @override
  int? id;

  String externalId;

  String bookingReference;

  int userRowId;

  int? driverRowId;

  String userId;

  String pickupLocationName;

  String dropLocationName;

  String vehicleType;

  String vehicleName;

  double distanceKm;

  int estimatedFarePaise;

  int estimatedWaitMinutes;

  String paymentMethod;

  String status;

  String? pickupLocationId;

  String? dropLocationId;

  String? idempotencyKey;

  DateTime? scheduledAt;

  String? quoteId;

  String? driverId;

  String? driverName;

  double? driverRating;

  String? vehicleModel;

  String? vehiclePlate;

  int? userRating;

  DateTime? cancelledAt;

  String? cancellationReason;

  bool isSimulated;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideBooking]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideBooking copyWith({
    int? id,
    String? externalId,
    String? bookingReference,
    int? userRowId,
    int? driverRowId,
    String? userId,
    String? pickupLocationName,
    String? dropLocationName,
    String? vehicleType,
    String? vehicleName,
    double? distanceKm,
    int? estimatedFarePaise,
    int? estimatedWaitMinutes,
    String? paymentMethod,
    String? status,
    String? pickupLocationId,
    String? dropLocationId,
    String? idempotencyKey,
    DateTime? scheduledAt = const _is.$UndefinedDateTime(),
    String? quoteId,
    String? driverId,
    String? driverName,
    double? driverRating,
    String? vehicleModel,
    String? vehiclePlate,
    int? userRating,
    DateTime? cancelledAt = const _is.$UndefinedDateTime(),
    String? cancellationReason,
    bool? isSimulated,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideBooking',
      if (id != null) 'id': id,
      'externalId': externalId,
      'bookingReference': bookingReference,
      'userRowId': userRowId,
      if (driverRowId != null) 'driverRowId': driverRowId,
      'userId': userId,
      'pickupLocationName': pickupLocationName,
      'dropLocationName': dropLocationName,
      'vehicleType': vehicleType,
      'vehicleName': vehicleName,
      'distanceKm': distanceKm,
      'estimatedFarePaise': estimatedFarePaise,
      'estimatedWaitMinutes': estimatedWaitMinutes,
      'paymentMethod': paymentMethod,
      'status': status,
      if (pickupLocationId != null) 'pickupLocationId': pickupLocationId,
      if (dropLocationId != null) 'dropLocationId': dropLocationId,
      if (idempotencyKey != null) 'idempotencyKey': idempotencyKey,
      if (scheduledAt != null) 'scheduledAt': scheduledAt?.toJson(),
      if (quoteId != null) 'quoteId': quoteId,
      if (driverId != null) 'driverId': driverId,
      if (driverName != null) 'driverName': driverName,
      if (driverRating != null) 'driverRating': driverRating,
      if (vehicleModel != null) 'vehicleModel': vehicleModel,
      if (vehiclePlate != null) 'vehiclePlate': vehiclePlate,
      if (userRating != null) 'userRating': userRating,
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      if (cancellationReason != null) 'cancellationReason': cancellationReason,
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideBooking',
      if (id != null) 'id': id,
      'externalId': externalId,
      'bookingReference': bookingReference,
      'userRowId': userRowId,
      if (driverRowId != null) 'driverRowId': driverRowId,
      'userId': userId,
      'pickupLocationName': pickupLocationName,
      'dropLocationName': dropLocationName,
      'vehicleType': vehicleType,
      'vehicleName': vehicleName,
      'distanceKm': distanceKm,
      'estimatedFarePaise': estimatedFarePaise,
      'estimatedWaitMinutes': estimatedWaitMinutes,
      'paymentMethod': paymentMethod,
      'status': status,
      if (pickupLocationId != null) 'pickupLocationId': pickupLocationId,
      if (dropLocationId != null) 'dropLocationId': dropLocationId,
      if (idempotencyKey != null) 'idempotencyKey': idempotencyKey,
      if (scheduledAt != null) 'scheduledAt': scheduledAt?.toJson(),
      if (quoteId != null) 'quoteId': quoteId,
      if (driverId != null) 'driverId': driverId,
      if (driverName != null) 'driverName': driverName,
      if (driverRating != null) 'driverRating': driverRating,
      if (vehicleModel != null) 'vehicleModel': vehicleModel,
      if (vehiclePlate != null) 'vehiclePlate': vehiclePlate,
      if (userRating != null) 'userRating': userRating,
      if (cancelledAt != null) 'cancelledAt': cancelledAt?.toJson(),
      if (cancellationReason != null) 'cancellationReason': cancellationReason,
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RideBookingInclude include() {
    return RideBookingInclude._();
  }

  static RideBookingIncludeList includeList({
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    RideBookingInclude? include,
  }) {
    return RideBookingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideBookingImpl extends RideBooking {
  _RideBookingImpl({
    int? id,
    required String externalId,
    required String bookingReference,
    required int userRowId,
    int? driverRowId,
    required String userId,
    required String pickupLocationName,
    required String dropLocationName,
    required String vehicleType,
    required String vehicleName,
    required double distanceKm,
    required int estimatedFarePaise,
    required int estimatedWaitMinutes,
    String? paymentMethod,
    String? status,
    String? pickupLocationId,
    String? dropLocationId,
    String? idempotencyKey,
    DateTime? scheduledAt,
    String? quoteId,
    String? driverId,
    String? driverName,
    double? driverRating,
    String? vehicleModel,
    String? vehiclePlate,
    int? userRating,
    DateTime? cancelledAt,
    String? cancellationReason,
    bool? isSimulated,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         externalId: externalId,
         bookingReference: bookingReference,
         userRowId: userRowId,
         driverRowId: driverRowId,
         userId: userId,
         pickupLocationName: pickupLocationName,
         dropLocationName: dropLocationName,
         vehicleType: vehicleType,
         vehicleName: vehicleName,
         distanceKm: distanceKm,
         estimatedFarePaise: estimatedFarePaise,
         estimatedWaitMinutes: estimatedWaitMinutes,
         paymentMethod: paymentMethod,
         status: status,
         pickupLocationId: pickupLocationId,
         dropLocationId: dropLocationId,
         idempotencyKey: idempotencyKey,
         scheduledAt: scheduledAt,
         quoteId: quoteId,
         driverId: driverId,
         driverName: driverName,
         driverRating: driverRating,
         vehicleModel: vehicleModel,
         vehiclePlate: vehiclePlate,
         userRating: userRating,
         cancelledAt: cancelledAt,
         cancellationReason: cancellationReason,
         isSimulated: isSimulated,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RideBooking]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideBooking copyWith({
    Object? id = _Undefined,
    String? externalId,
    String? bookingReference,
    int? userRowId,
    Object? driverRowId = _Undefined,
    String? userId,
    String? pickupLocationName,
    String? dropLocationName,
    String? vehicleType,
    String? vehicleName,
    double? distanceKm,
    int? estimatedFarePaise,
    int? estimatedWaitMinutes,
    String? paymentMethod,
    String? status,
    Object? pickupLocationId = _Undefined,
    Object? dropLocationId = _Undefined,
    Object? idempotencyKey = _Undefined,
    DateTime? scheduledAt = const _is.$UndefinedDateTime(),
    Object? quoteId = _Undefined,
    Object? driverId = _Undefined,
    Object? driverName = _Undefined,
    Object? driverRating = _Undefined,
    Object? vehicleModel = _Undefined,
    Object? vehiclePlate = _Undefined,
    Object? userRating = _Undefined,
    DateTime? cancelledAt = const _is.$UndefinedDateTime(),
    Object? cancellationReason = _Undefined,
    bool? isSimulated,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RideBooking(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      bookingReference: bookingReference ?? this.bookingReference,
      userRowId: userRowId ?? this.userRowId,
      driverRowId: driverRowId is int? ? driverRowId : this.driverRowId,
      userId: userId ?? this.userId,
      pickupLocationName: pickupLocationName ?? this.pickupLocationName,
      dropLocationName: dropLocationName ?? this.dropLocationName,
      vehicleType: vehicleType ?? this.vehicleType,
      vehicleName: vehicleName ?? this.vehicleName,
      distanceKm: distanceKm ?? this.distanceKm,
      estimatedFarePaise: estimatedFarePaise ?? this.estimatedFarePaise,
      estimatedWaitMinutes: estimatedWaitMinutes ?? this.estimatedWaitMinutes,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      status: status ?? this.status,
      pickupLocationId: pickupLocationId is String?
          ? pickupLocationId
          : this.pickupLocationId,
      dropLocationId: dropLocationId is String?
          ? dropLocationId
          : this.dropLocationId,
      idempotencyKey: idempotencyKey is String?
          ? idempotencyKey
          : this.idempotencyKey,
      scheduledAt: scheduledAt is _is.UndefinedSentinel
          ? this.scheduledAt
          : scheduledAt,
      quoteId: quoteId is String? ? quoteId : this.quoteId,
      driverId: driverId is String? ? driverId : this.driverId,
      driverName: driverName is String? ? driverName : this.driverName,
      driverRating: driverRating is double? ? driverRating : this.driverRating,
      vehicleModel: vehicleModel is String? ? vehicleModel : this.vehicleModel,
      vehiclePlate: vehiclePlate is String? ? vehiclePlate : this.vehiclePlate,
      userRating: userRating is int? ? userRating : this.userRating,
      cancelledAt: cancelledAt is _is.UndefinedSentinel
          ? this.cancelledAt
          : cancelledAt,
      cancellationReason: cancellationReason is String?
          ? cancellationReason
          : this.cancellationReason,
      isSimulated: isSimulated ?? this.isSimulated,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RideBookingUpdateTable extends _is.UpdateTable<RideBookingTable> {
  RideBookingUpdateTable(super.table);

  _is.ColumnValue<String, String> externalId(String value) => _is.ColumnValue(
    table.externalId,
    value,
  );

  _is.ColumnValue<String, String> bookingReference(String value) =>
      _is.ColumnValue(
        table.bookingReference,
        value,
      );

  _is.ColumnValue<int, int> userRowId(int value) => _is.ColumnValue(
    table.userRowId,
    value,
  );

  _is.ColumnValue<int, int> driverRowId(int? value) => _is.ColumnValue(
    table.driverRowId,
    value,
  );

  _is.ColumnValue<String, String> userId(String value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> pickupLocationName(String value) =>
      _is.ColumnValue(
        table.pickupLocationName,
        value,
      );

  _is.ColumnValue<String, String> dropLocationName(String value) =>
      _is.ColumnValue(
        table.dropLocationName,
        value,
      );

  _is.ColumnValue<String, String> vehicleType(String value) => _is.ColumnValue(
    table.vehicleType,
    value,
  );

  _is.ColumnValue<String, String> vehicleName(String value) => _is.ColumnValue(
    table.vehicleName,
    value,
  );

  _is.ColumnValue<double, double> distanceKm(double value) => _is.ColumnValue(
    table.distanceKm,
    value,
  );

  _is.ColumnValue<int, int> estimatedFarePaise(int value) => _is.ColumnValue(
    table.estimatedFarePaise,
    value,
  );

  _is.ColumnValue<int, int> estimatedWaitMinutes(int value) => _is.ColumnValue(
    table.estimatedWaitMinutes,
    value,
  );

  _is.ColumnValue<String, String> paymentMethod(String value) =>
      _is.ColumnValue(
        table.paymentMethod,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> pickupLocationId(String? value) =>
      _is.ColumnValue(
        table.pickupLocationId,
        value,
      );

  _is.ColumnValue<String, String> dropLocationId(String? value) =>
      _is.ColumnValue(
        table.dropLocationId,
        value,
      );

  _is.ColumnValue<String, String> idempotencyKey(String? value) =>
      _is.ColumnValue(
        table.idempotencyKey,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> scheduledAt(DateTime? value) =>
      _is.ColumnValue(
        table.scheduledAt,
        value,
      );

  _is.ColumnValue<String, String> quoteId(String? value) => _is.ColumnValue(
    table.quoteId,
    value,
  );

  _is.ColumnValue<String, String> driverId(String? value) => _is.ColumnValue(
    table.driverId,
    value,
  );

  _is.ColumnValue<String, String> driverName(String? value) => _is.ColumnValue(
    table.driverName,
    value,
  );

  _is.ColumnValue<double, double> driverRating(double? value) =>
      _is.ColumnValue(
        table.driverRating,
        value,
      );

  _is.ColumnValue<String, String> vehicleModel(String? value) =>
      _is.ColumnValue(
        table.vehicleModel,
        value,
      );

  _is.ColumnValue<String, String> vehiclePlate(String? value) =>
      _is.ColumnValue(
        table.vehiclePlate,
        value,
      );

  _is.ColumnValue<int, int> userRating(int? value) => _is.ColumnValue(
    table.userRating,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> cancelledAt(DateTime? value) =>
      _is.ColumnValue(
        table.cancelledAt,
        value,
      );

  _is.ColumnValue<String, String> cancellationReason(String? value) =>
      _is.ColumnValue(
        table.cancellationReason,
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

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class RideBookingTable extends _is.Table<int?> {
  RideBookingTable({super.tableRelation}) : super(tableName: 'ride_booking') {
    updateTable = RideBookingUpdateTable(this);
    externalId = _is.ColumnString(
      'externalId',
      this,
    );
    bookingReference = _is.ColumnString(
      'bookingReference',
      this,
    );
    userRowId = _is.ColumnInt(
      'userRowId',
      this,
    );
    driverRowId = _is.ColumnInt(
      'driverRowId',
      this,
    );
    userId = _is.ColumnString(
      'userId',
      this,
    );
    pickupLocationName = _is.ColumnString(
      'pickupLocationName',
      this,
    );
    dropLocationName = _is.ColumnString(
      'dropLocationName',
      this,
    );
    vehicleType = _is.ColumnString(
      'vehicleType',
      this,
    );
    vehicleName = _is.ColumnString(
      'vehicleName',
      this,
    );
    distanceKm = _is.ColumnDouble(
      'distanceKm',
      this,
    );
    estimatedFarePaise = _is.ColumnInt(
      'estimatedFarePaise',
      this,
    );
    estimatedWaitMinutes = _is.ColumnInt(
      'estimatedWaitMinutes',
      this,
    );
    paymentMethod = _is.ColumnString(
      'paymentMethod',
      this,
      hasDefault: true,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    pickupLocationId = _is.ColumnString(
      'pickupLocationId',
      this,
    );
    dropLocationId = _is.ColumnString(
      'dropLocationId',
      this,
    );
    idempotencyKey = _is.ColumnString(
      'idempotencyKey',
      this,
    );
    scheduledAt = _is.ColumnDateTime(
      'scheduledAt',
      this,
    );
    quoteId = _is.ColumnString(
      'quoteId',
      this,
    );
    driverId = _is.ColumnString(
      'driverId',
      this,
    );
    driverName = _is.ColumnString(
      'driverName',
      this,
    );
    driverRating = _is.ColumnDouble(
      'driverRating',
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
    userRating = _is.ColumnInt(
      'userRating',
      this,
    );
    cancelledAt = _is.ColumnDateTime(
      'cancelledAt',
      this,
    );
    cancellationReason = _is.ColumnString(
      'cancellationReason',
      this,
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
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final RideBookingUpdateTable updateTable;

  late final _is.ColumnString externalId;

  late final _is.ColumnString bookingReference;

  late final _is.ColumnInt userRowId;

  late final _is.ColumnInt driverRowId;

  late final _is.ColumnString userId;

  late final _is.ColumnString pickupLocationName;

  late final _is.ColumnString dropLocationName;

  late final _is.ColumnString vehicleType;

  late final _is.ColumnString vehicleName;

  late final _is.ColumnDouble distanceKm;

  late final _is.ColumnInt estimatedFarePaise;

  late final _is.ColumnInt estimatedWaitMinutes;

  late final _is.ColumnString paymentMethod;

  late final _is.ColumnString status;

  late final _is.ColumnString pickupLocationId;

  late final _is.ColumnString dropLocationId;

  late final _is.ColumnString idempotencyKey;

  late final _is.ColumnDateTime scheduledAt;

  late final _is.ColumnString quoteId;

  late final _is.ColumnString driverId;

  late final _is.ColumnString driverName;

  late final _is.ColumnDouble driverRating;

  late final _is.ColumnString vehicleModel;

  late final _is.ColumnString vehiclePlate;

  late final _is.ColumnInt userRating;

  late final _is.ColumnDateTime cancelledAt;

  late final _is.ColumnString cancellationReason;

  late final _is.ColumnBool isSimulated;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    externalId,
    bookingReference,
    userRowId,
    driverRowId,
    userId,
    pickupLocationName,
    dropLocationName,
    vehicleType,
    vehicleName,
    distanceKm,
    estimatedFarePaise,
    estimatedWaitMinutes,
    paymentMethod,
    status,
    pickupLocationId,
    dropLocationId,
    idempotencyKey,
    scheduledAt,
    quoteId,
    driverId,
    driverName,
    driverRating,
    vehicleModel,
    vehiclePlate,
    userRating,
    cancelledAt,
    cancellationReason,
    isSimulated,
    createdAt,
    updatedAt,
  ];
}

class RideBookingInclude extends _is.IncludeObject {
  RideBookingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideBooking.t;
}

class RideBookingIncludeList extends _is.IncludeList {
  RideBookingIncludeList._({
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideBooking.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideBooking.t;
}

class RideBookingRepository {
  const RideBookingRepository._();

  /// Returns a list of [RideBooking]s matching the given query parameters.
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
  Future<List<RideBooking>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideBooking>(
      where: where?.call(RideBooking.t),
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideBooking]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideBooking.t`.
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
  _ida.Stream<List<RideBooking>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideBooking>(
      where: where?.call(RideBooking.t),
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideBooking] matching the given query parameters.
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
  Future<RideBooking?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideBooking>(
      where: where?.call(RideBooking.t),
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideBooking] by its [id] or null if no such row exists.
  Future<RideBooking?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideBooking>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideBooking]s in the list and returns the inserted rows.
  ///
  /// The returned [RideBooking]s will have their `id` fields set.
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
  Future<List<RideBooking>> insert(
    _is.DatabaseSession session,
    List<RideBooking> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideBooking>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideBooking] and returns the inserted row.
  ///
  /// The returned [RideBooking] will have its `id` field set.
  Future<RideBooking> insertRow(
    _is.DatabaseSession session,
    RideBooking row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideBooking>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideBooking]s in the list and returns the resulting rows.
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
  /// The returned [RideBooking]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideBooking>> upsert(
    _is.DatabaseSession session,
    List<RideBooking> rows, {
    required _is.ColumnSelections<RideBookingTable> conflictColumns,
    _is.ColumnSelections<RideBookingTable>? updateColumns,
    _is.WhereExpressionBuilder<RideBookingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideBooking>(
      rows,
      conflictColumns: conflictColumns(RideBooking.t),
      updateColumns: updateColumns?.call(RideBooking.t),
      updateWhere: updateWhere?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideBooking] and returns the resulting row.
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
  /// The returned [RideBooking] will have its `id` field set.
  Future<RideBooking?> upsertRow(
    _is.DatabaseSession session,
    RideBooking row, {
    required _is.ColumnSelections<RideBookingTable> conflictColumns,
    _is.ColumnSelections<RideBookingTable>? updateColumns,
    _is.WhereExpressionBuilder<RideBookingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideBooking>(
      row,
      conflictColumns: conflictColumns(RideBooking.t),
      updateColumns: updateColumns?.call(RideBooking.t),
      updateWhere: updateWhere?.call(RideBooking.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideBooking]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideBooking>> update(
    _is.DatabaseSession session,
    List<RideBooking> rows, {
    _is.ColumnSelections<RideBookingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideBooking>(
      rows,
      columns: columns?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideBooking]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideBooking> updateRow(
    _is.DatabaseSession session,
    RideBooking row, {
    _is.ColumnSelections<RideBookingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideBooking>(
      row,
      columns: columns?.call(RideBooking.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideBooking] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideBooking?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideBookingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideBooking>(
      id,
      columnValues: columnValues(RideBooking.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideBooking]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideBooking>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideBookingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideBookingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideBooking>(
      columnValues: columnValues(RideBooking.t.updateTable),
      where: where(RideBooking.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideBooking]s in the list and returns the deleted rows.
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
  Future<List<RideBooking>> delete(
    _is.DatabaseSession session,
    List<RideBooking> rows, {
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideBooking>(
      rows,
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideBooking].
  Future<RideBooking> deleteRow(
    _is.DatabaseSession session,
    RideBooking row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideBooking>(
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
  Future<List<RideBooking>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideBookingTable> where,
    _is.OrderByBuilder<RideBookingTable>? orderBy,
    _is.OrderByListBuilder<RideBookingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideBooking>(
      where: where(RideBooking.t),
      orderBy: orderBy?.call(RideBooking.t),
      orderByList: orderByList?.call(RideBooking.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideBookingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideBooking>(
      where: where?.call(RideBooking.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideBooking] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideBookingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideBooking>(
      where: where(RideBooking.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
