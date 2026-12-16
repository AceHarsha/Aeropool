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

abstract class PoolMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PoolMember._({
    this.id,
    required this.externalId,
    required this.poolRowId,
    required this.userRowId,
    required this.flightRowId,
    required this.poolId,
    required this.userId,
    required this.flightId,
    required this.membershipStatus,
    DateTime? joinedAt,
    this.confirmedAt,
    required this.plannedAt,
    required this.guaranteeCutoffAt,
    required this.guaranteeEligible,
    required this.guaranteeStatus,
    required this.estimatedFarePaise,
    String? fallbackStatus,
  }) : joinedAt = joinedAt ?? DateTime.now(),
       fallbackStatus = fallbackStatus ?? 'NONE';

  factory PoolMember({
    int? id,
    required String externalId,
    required int poolRowId,
    required int userRowId,
    required int flightRowId,
    required String poolId,
    required String userId,
    required String flightId,
    required String membershipStatus,
    DateTime? joinedAt,
    DateTime? confirmedAt,
    required DateTime plannedAt,
    required DateTime guaranteeCutoffAt,
    required bool guaranteeEligible,
    required String guaranteeStatus,
    required int estimatedFarePaise,
    String? fallbackStatus,
  }) = _PoolMemberImpl;

  factory PoolMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return PoolMember(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      poolRowId: jsonSerialization['poolRowId'] as int,
      userRowId: jsonSerialization['userRowId'] as int,
      flightRowId: jsonSerialization['flightRowId'] as int,
      poolId: jsonSerialization['poolId'] as String,
      userId: jsonSerialization['userId'] as String,
      flightId: jsonSerialization['flightId'] as String,
      membershipStatus: jsonSerialization['membershipStatus'] as String,
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      confirmedAt: jsonSerialization['confirmedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['confirmedAt'],
            ),
      plannedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['plannedAt'],
      ),
      guaranteeCutoffAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['guaranteeCutoffAt'],
      ),
      guaranteeEligible: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['guaranteeEligible'],
      ),
      guaranteeStatus: jsonSerialization['guaranteeStatus'] as String,
      estimatedFarePaise: jsonSerialization['estimatedFarePaise'] as int,
      fallbackStatus: jsonSerialization['fallbackStatus'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String externalId;

  int poolRowId;

  int userRowId;

  int flightRowId;

  String poolId;

  String userId;

  String flightId;

  String membershipStatus;

  DateTime joinedAt;

  DateTime? confirmedAt;

  DateTime plannedAt;

  DateTime guaranteeCutoffAt;

  bool guaranteeEligible;

  String guaranteeStatus;

  int estimatedFarePaise;

  String fallbackStatus;

  /// Returns a shallow copy of this [PoolMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PoolMember copyWith({
    int? id,
    String? externalId,
    int? poolRowId,
    int? userRowId,
    int? flightRowId,
    String? poolId,
    String? userId,
    String? flightId,
    String? membershipStatus,
    DateTime? joinedAt,
    DateTime? confirmedAt = const _isc.$UndefinedDateTime(),
    DateTime? plannedAt,
    DateTime? guaranteeCutoffAt,
    bool? guaranteeEligible,
    String? guaranteeStatus,
    int? estimatedFarePaise,
    String? fallbackStatus,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PoolMember',
      if (id != null) 'id': id,
      'externalId': externalId,
      'poolRowId': poolRowId,
      'userRowId': userRowId,
      'flightRowId': flightRowId,
      'poolId': poolId,
      'userId': userId,
      'flightId': flightId,
      'membershipStatus': membershipStatus,
      'joinedAt': joinedAt.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
      'plannedAt': plannedAt.toJson(),
      'guaranteeCutoffAt': guaranteeCutoffAt.toJson(),
      'guaranteeEligible': guaranteeEligible,
      'guaranteeStatus': guaranteeStatus,
      'estimatedFarePaise': estimatedFarePaise,
      'fallbackStatus': fallbackStatus,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PoolMember',
      if (id != null) 'id': id,
      'externalId': externalId,
      'poolRowId': poolRowId,
      'userRowId': userRowId,
      'flightRowId': flightRowId,
      'poolId': poolId,
      'userId': userId,
      'flightId': flightId,
      'membershipStatus': membershipStatus,
      'joinedAt': joinedAt.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
      'plannedAt': plannedAt.toJson(),
      'guaranteeCutoffAt': guaranteeCutoffAt.toJson(),
      'guaranteeEligible': guaranteeEligible,
      'guaranteeStatus': guaranteeStatus,
      'estimatedFarePaise': estimatedFarePaise,
      'fallbackStatus': fallbackStatus,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PoolMemberImpl extends PoolMember {
  _PoolMemberImpl({
    int? id,
    required String externalId,
    required int poolRowId,
    required int userRowId,
    required int flightRowId,
    required String poolId,
    required String userId,
    required String flightId,
    required String membershipStatus,
    DateTime? joinedAt,
    DateTime? confirmedAt,
    required DateTime plannedAt,
    required DateTime guaranteeCutoffAt,
    required bool guaranteeEligible,
    required String guaranteeStatus,
    required int estimatedFarePaise,
    String? fallbackStatus,
  }) : super._(
         id: id,
         externalId: externalId,
         poolRowId: poolRowId,
         userRowId: userRowId,
         flightRowId: flightRowId,
         poolId: poolId,
         userId: userId,
         flightId: flightId,
         membershipStatus: membershipStatus,
         joinedAt: joinedAt,
         confirmedAt: confirmedAt,
         plannedAt: plannedAt,
         guaranteeCutoffAt: guaranteeCutoffAt,
         guaranteeEligible: guaranteeEligible,
         guaranteeStatus: guaranteeStatus,
         estimatedFarePaise: estimatedFarePaise,
         fallbackStatus: fallbackStatus,
       );

  /// Returns a shallow copy of this [PoolMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PoolMember copyWith({
    Object? id = _Undefined,
    String? externalId,
    int? poolRowId,
    int? userRowId,
    int? flightRowId,
    String? poolId,
    String? userId,
    String? flightId,
    String? membershipStatus,
    DateTime? joinedAt,
    DateTime? confirmedAt = const _isc.$UndefinedDateTime(),
    DateTime? plannedAt,
    DateTime? guaranteeCutoffAt,
    bool? guaranteeEligible,
    String? guaranteeStatus,
    int? estimatedFarePaise,
    String? fallbackStatus,
  }) {
    return PoolMember(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      poolRowId: poolRowId ?? this.poolRowId,
      userRowId: userRowId ?? this.userRowId,
      flightRowId: flightRowId ?? this.flightRowId,
      poolId: poolId ?? this.poolId,
      userId: userId ?? this.userId,
      flightId: flightId ?? this.flightId,
      membershipStatus: membershipStatus ?? this.membershipStatus,
      joinedAt: joinedAt ?? this.joinedAt,
      confirmedAt: confirmedAt is _isc.UndefinedSentinel
          ? this.confirmedAt
          : confirmedAt,
      plannedAt: plannedAt ?? this.plannedAt,
      guaranteeCutoffAt: guaranteeCutoffAt ?? this.guaranteeCutoffAt,
      guaranteeEligible: guaranteeEligible ?? this.guaranteeEligible,
      guaranteeStatus: guaranteeStatus ?? this.guaranteeStatus,
      estimatedFarePaise: estimatedFarePaise ?? this.estimatedFarePaise,
      fallbackStatus: fallbackStatus ?? this.fallbackStatus,
    );
  }
}
