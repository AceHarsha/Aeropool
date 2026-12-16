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

abstract class AeroUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(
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
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['ratingIsSimulated'],
            ),
      completedRides: jsonSerialization['completedRides'] as int?,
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

  /// Returns a shallow copy of this [AeroUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
