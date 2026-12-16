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

abstract class Trip
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Trip._({
    this.id,
    required this.externalId,
    required this.userRowId,
    required this.flightRowId,
    required this.userId,
    required this.flightId,
    required this.destinationZoneId,
    required this.luggageSize,
    required this.genderPreference,
    required this.plannedAt,
    required this.guaranteeCutoffAt,
    required this.guaranteeEligible,
    String? status,
    DateTime? createdAt,
  }) : status = status ?? 'ACTIVE',
       createdAt = createdAt ?? DateTime.now();

  factory Trip({
    int? id,
    required String externalId,
    required int userRowId,
    required int flightRowId,
    required String userId,
    required String flightId,
    required String destinationZoneId,
    required String luggageSize,
    required String genderPreference,
    required DateTime plannedAt,
    required DateTime guaranteeCutoffAt,
    required bool guaranteeEligible,
    String? status,
    DateTime? createdAt,
  }) = _TripImpl;

  factory Trip.fromJson(Map<String, dynamic> jsonSerialization) {
    return Trip(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      userRowId: jsonSerialization['userRowId'] as int,
      flightRowId: jsonSerialization['flightRowId'] as int,
      userId: jsonSerialization['userId'] as String,
      flightId: jsonSerialization['flightId'] as String,
      destinationZoneId: jsonSerialization['destinationZoneId'] as String,
      luggageSize: jsonSerialization['luggageSize'] as String,
      genderPreference: jsonSerialization['genderPreference'] as String,
      plannedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['plannedAt'],
      ),
      guaranteeCutoffAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['guaranteeCutoffAt'],
      ),
      guaranteeEligible: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['guaranteeEligible'],
      ),
      status: jsonSerialization['status'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String externalId;

  int userRowId;

  int flightRowId;

  String userId;

  String flightId;

  String destinationZoneId;

  String luggageSize;

  String genderPreference;

  DateTime plannedAt;

  DateTime guaranteeCutoffAt;

  bool guaranteeEligible;

  String status;

  DateTime createdAt;

  /// Returns a shallow copy of this [Trip]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Trip copyWith({
    int? id,
    String? externalId,
    int? userRowId,
    int? flightRowId,
    String? userId,
    String? flightId,
    String? destinationZoneId,
    String? luggageSize,
    String? genderPreference,
    DateTime? plannedAt,
    DateTime? guaranteeCutoffAt,
    bool? guaranteeEligible,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Trip',
      if (id != null) 'id': id,
      'externalId': externalId,
      'userRowId': userRowId,
      'flightRowId': flightRowId,
      'userId': userId,
      'flightId': flightId,
      'destinationZoneId': destinationZoneId,
      'luggageSize': luggageSize,
      'genderPreference': genderPreference,
      'plannedAt': plannedAt.toJson(),
      'guaranteeCutoffAt': guaranteeCutoffAt.toJson(),
      'guaranteeEligible': guaranteeEligible,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Trip',
      if (id != null) 'id': id,
      'externalId': externalId,
      'userRowId': userRowId,
      'flightRowId': flightRowId,
      'userId': userId,
      'flightId': flightId,
      'destinationZoneId': destinationZoneId,
      'luggageSize': luggageSize,
      'genderPreference': genderPreference,
      'plannedAt': plannedAt.toJson(),
      'guaranteeCutoffAt': guaranteeCutoffAt.toJson(),
      'guaranteeEligible': guaranteeEligible,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TripImpl extends Trip {
  _TripImpl({
    int? id,
    required String externalId,
    required int userRowId,
    required int flightRowId,
    required String userId,
    required String flightId,
    required String destinationZoneId,
    required String luggageSize,
    required String genderPreference,
    required DateTime plannedAt,
    required DateTime guaranteeCutoffAt,
    required bool guaranteeEligible,
    String? status,
    DateTime? createdAt,
  }) : super._(
         id: id,
         externalId: externalId,
         userRowId: userRowId,
         flightRowId: flightRowId,
         userId: userId,
         flightId: flightId,
         destinationZoneId: destinationZoneId,
         luggageSize: luggageSize,
         genderPreference: genderPreference,
         plannedAt: plannedAt,
         guaranteeCutoffAt: guaranteeCutoffAt,
         guaranteeEligible: guaranteeEligible,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Trip]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Trip copyWith({
    Object? id = _Undefined,
    String? externalId,
    int? userRowId,
    int? flightRowId,
    String? userId,
    String? flightId,
    String? destinationZoneId,
    String? luggageSize,
    String? genderPreference,
    DateTime? plannedAt,
    DateTime? guaranteeCutoffAt,
    bool? guaranteeEligible,
    String? status,
    DateTime? createdAt,
  }) {
    return Trip(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      userRowId: userRowId ?? this.userRowId,
      flightRowId: flightRowId ?? this.flightRowId,
      userId: userId ?? this.userId,
      flightId: flightId ?? this.flightId,
      destinationZoneId: destinationZoneId ?? this.destinationZoneId,
      luggageSize: luggageSize ?? this.luggageSize,
      genderPreference: genderPreference ?? this.genderPreference,
      plannedAt: plannedAt ?? this.plannedAt,
      guaranteeCutoffAt: guaranteeCutoffAt ?? this.guaranteeCutoffAt,
      guaranteeEligible: guaranteeEligible ?? this.guaranteeEligible,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
