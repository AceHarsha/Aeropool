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

abstract class RideLocation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideLocation._({
    this.id,
    required this.externalId,
    required this.name,
    required this.address,
    required this.area,
    String? city,
    required this.lat,
    required this.lng,
    bool? isPopular,
    DateTime? createdAt,
  }) : city = city ?? 'Delhi NCR',
       isPopular = isPopular ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory RideLocation({
    int? id,
    required String externalId,
    required String name,
    required String address,
    required String area,
    String? city,
    required double lat,
    required double lng,
    bool? isPopular,
    DateTime? createdAt,
  }) = _RideLocationImpl;

  factory RideLocation.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideLocation(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      name: jsonSerialization['name'] as String,
      address: jsonSerialization['address'] as String,
      area: jsonSerialization['area'] as String,
      city: jsonSerialization['city'] as String?,
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lng: (jsonSerialization['lng'] as num).toDouble(),
      isPopular: jsonSerialization['isPopular'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPopular']),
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

  String address;

  String area;

  String city;

  double lat;

  double lng;

  bool isPopular;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideLocation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideLocation copyWith({
    int? id,
    String? externalId,
    String? name,
    String? address,
    String? area,
    String? city,
    double? lat,
    double? lng,
    bool? isPopular,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideLocation',
      if (id != null) 'id': id,
      'externalId': externalId,
      'name': name,
      'address': address,
      'area': area,
      'city': city,
      'lat': lat,
      'lng': lng,
      'isPopular': isPopular,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideLocation',
      if (id != null) 'id': id,
      'externalId': externalId,
      'name': name,
      'address': address,
      'area': area,
      'city': city,
      'lat': lat,
      'lng': lng,
      'isPopular': isPopular,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideLocationImpl extends RideLocation {
  _RideLocationImpl({
    int? id,
    required String externalId,
    required String name,
    required String address,
    required String area,
    String? city,
    required double lat,
    required double lng,
    bool? isPopular,
    DateTime? createdAt,
  }) : super._(
         id: id,
         externalId: externalId,
         name: name,
         address: address,
         area: area,
         city: city,
         lat: lat,
         lng: lng,
         isPopular: isPopular,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideLocation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideLocation copyWith({
    Object? id = _Undefined,
    String? externalId,
    String? name,
    String? address,
    String? area,
    String? city,
    double? lat,
    double? lng,
    bool? isPopular,
    DateTime? createdAt,
  }) {
    return RideLocation(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      name: name ?? this.name,
      address: address ?? this.address,
      area: area ?? this.area,
      city: city ?? this.city,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      isPopular: isPopular ?? this.isPopular,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
