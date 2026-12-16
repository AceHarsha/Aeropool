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

abstract class RideDriver
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isAvailable']),
      isSimulated: jsonSerialization['isSimulated'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSimulated']),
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

  String name;

  double rating;

  String vehicleType;

  String vehicleModel;

  String vehiclePlate;

  String phone;

  bool isAvailable;

  bool isSimulated;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideDriver]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
