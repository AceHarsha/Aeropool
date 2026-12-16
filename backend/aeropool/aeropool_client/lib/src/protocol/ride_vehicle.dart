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

abstract class RideVehicle
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideVehicle._({
    this.id,
    required this.code,
    required this.name,
    required this.capacity,
    required this.baseFarePaise,
    required this.perKmPaise,
    int? platformFeePaise,
    required this.waitMinutes,
  }) : platformFeePaise = platformFeePaise ?? 0;

  factory RideVehicle({
    int? id,
    required String code,
    required String name,
    required int capacity,
    required int baseFarePaise,
    required int perKmPaise,
    int? platformFeePaise,
    required int waitMinutes,
  }) = _RideVehicleImpl;

  factory RideVehicle.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideVehicle(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      capacity: jsonSerialization['capacity'] as int,
      baseFarePaise: jsonSerialization['baseFarePaise'] as int,
      perKmPaise: jsonSerialization['perKmPaise'] as int,
      platformFeePaise: jsonSerialization['platformFeePaise'] as int?,
      waitMinutes: jsonSerialization['waitMinutes'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String name;

  int capacity;

  int baseFarePaise;

  int perKmPaise;

  int platformFeePaise;

  int waitMinutes;

  /// Returns a shallow copy of this [RideVehicle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideVehicle copyWith({
    int? id,
    String? code,
    String? name,
    int? capacity,
    int? baseFarePaise,
    int? perKmPaise,
    int? platformFeePaise,
    int? waitMinutes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideVehicle',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'capacity': capacity,
      'baseFarePaise': baseFarePaise,
      'perKmPaise': perKmPaise,
      'platformFeePaise': platformFeePaise,
      'waitMinutes': waitMinutes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideVehicle',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'capacity': capacity,
      'baseFarePaise': baseFarePaise,
      'perKmPaise': perKmPaise,
      'platformFeePaise': platformFeePaise,
      'waitMinutes': waitMinutes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideVehicleImpl extends RideVehicle {
  _RideVehicleImpl({
    int? id,
    required String code,
    required String name,
    required int capacity,
    required int baseFarePaise,
    required int perKmPaise,
    int? platformFeePaise,
    required int waitMinutes,
  }) : super._(
         id: id,
         code: code,
         name: name,
         capacity: capacity,
         baseFarePaise: baseFarePaise,
         perKmPaise: perKmPaise,
         platformFeePaise: platformFeePaise,
         waitMinutes: waitMinutes,
       );

  /// Returns a shallow copy of this [RideVehicle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideVehicle copyWith({
    Object? id = _Undefined,
    String? code,
    String? name,
    int? capacity,
    int? baseFarePaise,
    int? perKmPaise,
    int? platformFeePaise,
    int? waitMinutes,
  }) {
    return RideVehicle(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      capacity: capacity ?? this.capacity,
      baseFarePaise: baseFarePaise ?? this.baseFarePaise,
      perKmPaise: perKmPaise ?? this.perKmPaise,
      platformFeePaise: platformFeePaise ?? this.platformFeePaise,
      waitMinutes: waitMinutes ?? this.waitMinutes,
    );
  }
}
