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

abstract class Pool
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      estimatedPickupAt: _isc.DateTimeJsonExtension.fromJson(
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

  /// Returns a shallow copy of this [Pool]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
