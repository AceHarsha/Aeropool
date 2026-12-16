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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class RideBooking
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.DateTimeJsonExtension.fromJson(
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
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['cancelledAt'],
            ),
      cancellationReason: jsonSerialization['cancellationReason'] as String?,
      isSimulated: jsonSerialization['isSimulated'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSimulated']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [RideBooking]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? scheduledAt = const _isc.$UndefinedDateTime(),
    String? quoteId,
    String? driverId,
    String? driverName,
    double? driverRating,
    String? vehicleModel,
    String? vehiclePlate,
    int? userRating,
    DateTime? cancelledAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? scheduledAt = const _isc.$UndefinedDateTime(),
    Object? quoteId = _Undefined,
    Object? driverId = _Undefined,
    Object? driverName = _Undefined,
    Object? driverRating = _Undefined,
    Object? vehicleModel = _Undefined,
    Object? vehiclePlate = _Undefined,
    Object? userRating = _Undefined,
    DateTime? cancelledAt = const _isc.$UndefinedDateTime(),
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
      scheduledAt: scheduledAt is _isc.UndefinedSentinel
          ? this.scheduledAt
          : scheduledAt,
      quoteId: quoteId is String? ? quoteId : this.quoteId,
      driverId: driverId is String? ? driverId : this.driverId,
      driverName: driverName is String? ? driverName : this.driverName,
      driverRating: driverRating is double? ? driverRating : this.driverRating,
      vehicleModel: vehicleModel is String? ? vehicleModel : this.vehicleModel,
      vehiclePlate: vehiclePlate is String? ? vehiclePlate : this.vehiclePlate,
      userRating: userRating is int? ? userRating : this.userRating,
      cancelledAt: cancelledAt is _isc.UndefinedSentinel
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
