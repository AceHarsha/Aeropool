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

abstract class RideQuote
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideQuote._({
    this.id,
    required this.externalId,
    required this.pickupLocationName,
    required this.dropLocationName,
    required this.distanceKm,
    required this.estimatesJson,
    required this.expiresAt,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory RideQuote({
    int? id,
    required String externalId,
    required String pickupLocationName,
    required String dropLocationName,
    required double distanceKm,
    required String estimatesJson,
    required DateTime expiresAt,
    DateTime? createdAt,
  }) = _RideQuoteImpl;

  factory RideQuote.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideQuote(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      pickupLocationName: jsonSerialization['pickupLocationName'] as String,
      dropLocationName: jsonSerialization['dropLocationName'] as String,
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      estimatesJson: jsonSerialization['estimatesJson'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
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

  String pickupLocationName;

  String dropLocationName;

  double distanceKm;

  String estimatesJson;

  DateTime expiresAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideQuote]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideQuote copyWith({
    int? id,
    String? externalId,
    String? pickupLocationName,
    String? dropLocationName,
    double? distanceKm,
    String? estimatesJson,
    DateTime? expiresAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideQuote',
      if (id != null) 'id': id,
      'externalId': externalId,
      'pickupLocationName': pickupLocationName,
      'dropLocationName': dropLocationName,
      'distanceKm': distanceKm,
      'estimatesJson': estimatesJson,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideQuote',
      if (id != null) 'id': id,
      'externalId': externalId,
      'pickupLocationName': pickupLocationName,
      'dropLocationName': dropLocationName,
      'distanceKm': distanceKm,
      'estimatesJson': estimatesJson,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideQuoteImpl extends RideQuote {
  _RideQuoteImpl({
    int? id,
    required String externalId,
    required String pickupLocationName,
    required String dropLocationName,
    required double distanceKm,
    required String estimatesJson,
    required DateTime expiresAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         externalId: externalId,
         pickupLocationName: pickupLocationName,
         dropLocationName: dropLocationName,
         distanceKm: distanceKm,
         estimatesJson: estimatesJson,
         expiresAt: expiresAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideQuote]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideQuote copyWith({
    Object? id = _Undefined,
    String? externalId,
    String? pickupLocationName,
    String? dropLocationName,
    double? distanceKm,
    String? estimatesJson,
    DateTime? expiresAt,
    DateTime? createdAt,
  }) {
    return RideQuote(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      pickupLocationName: pickupLocationName ?? this.pickupLocationName,
      dropLocationName: dropLocationName ?? this.dropLocationName,
      distanceKm: distanceKm ?? this.distanceKm,
      estimatesJson: estimatesJson ?? this.estimatesJson,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
