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

abstract class FallbackOffer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FallbackOffer._({
    this.id,
    required this.externalId,
    required this.userRowId,
    this.poolMemberRowId,
    required this.userId,
    this.poolMemberId,
    this.tripId,
    required this.offerType,
    required this.providerName,
    required this.estimatedPricePaise,
    required this.estimatedWaitMinutes,
    required this.status,
    bool? isSimulated,
    DateTime? offeredAt,
    this.acceptedAt,
    this.reservationReference,
  }) : isSimulated = isSimulated ?? true,
       offeredAt = offeredAt ?? DateTime.now();

  factory FallbackOffer({
    int? id,
    required String externalId,
    required int userRowId,
    int? poolMemberRowId,
    required String userId,
    String? poolMemberId,
    String? tripId,
    required String offerType,
    required String providerName,
    required int estimatedPricePaise,
    required int estimatedWaitMinutes,
    required String status,
    bool? isSimulated,
    DateTime? offeredAt,
    DateTime? acceptedAt,
    String? reservationReference,
  }) = _FallbackOfferImpl;

  factory FallbackOffer.fromJson(Map<String, dynamic> jsonSerialization) {
    return FallbackOffer(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      userRowId: jsonSerialization['userRowId'] as int,
      poolMemberRowId: jsonSerialization['poolMemberRowId'] as int?,
      userId: jsonSerialization['userId'] as String,
      poolMemberId: jsonSerialization['poolMemberId'] as String?,
      tripId: jsonSerialization['tripId'] as String?,
      offerType: jsonSerialization['offerType'] as String,
      providerName: jsonSerialization['providerName'] as String,
      estimatedPricePaise: jsonSerialization['estimatedPricePaise'] as int,
      estimatedWaitMinutes: jsonSerialization['estimatedWaitMinutes'] as int,
      status: jsonSerialization['status'] as String,
      isSimulated: jsonSerialization['isSimulated'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSimulated']),
      offeredAt: jsonSerialization['offeredAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['offeredAt']),
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['acceptedAt'],
            ),
      reservationReference:
          jsonSerialization['reservationReference'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String externalId;

  int userRowId;

  int? poolMemberRowId;

  String userId;

  String? poolMemberId;

  String? tripId;

  String offerType;

  String providerName;

  int estimatedPricePaise;

  int estimatedWaitMinutes;

  String status;

  bool isSimulated;

  DateTime offeredAt;

  DateTime? acceptedAt;

  String? reservationReference;

  /// Returns a shallow copy of this [FallbackOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FallbackOffer copyWith({
    int? id,
    String? externalId,
    int? userRowId,
    int? poolMemberRowId,
    String? userId,
    String? poolMemberId,
    String? tripId,
    String? offerType,
    String? providerName,
    int? estimatedPricePaise,
    int? estimatedWaitMinutes,
    String? status,
    bool? isSimulated,
    DateTime? offeredAt,
    DateTime? acceptedAt = const _isc.$UndefinedDateTime(),
    String? reservationReference,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FallbackOffer',
      if (id != null) 'id': id,
      'externalId': externalId,
      'userRowId': userRowId,
      if (poolMemberRowId != null) 'poolMemberRowId': poolMemberRowId,
      'userId': userId,
      if (poolMemberId != null) 'poolMemberId': poolMemberId,
      if (tripId != null) 'tripId': tripId,
      'offerType': offerType,
      'providerName': providerName,
      'estimatedPricePaise': estimatedPricePaise,
      'estimatedWaitMinutes': estimatedWaitMinutes,
      'status': status,
      'isSimulated': isSimulated,
      'offeredAt': offeredAt.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (reservationReference != null)
        'reservationReference': reservationReference,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FallbackOffer',
      if (id != null) 'id': id,
      'externalId': externalId,
      'userRowId': userRowId,
      if (poolMemberRowId != null) 'poolMemberRowId': poolMemberRowId,
      'userId': userId,
      if (poolMemberId != null) 'poolMemberId': poolMemberId,
      if (tripId != null) 'tripId': tripId,
      'offerType': offerType,
      'providerName': providerName,
      'estimatedPricePaise': estimatedPricePaise,
      'estimatedWaitMinutes': estimatedWaitMinutes,
      'status': status,
      'isSimulated': isSimulated,
      'offeredAt': offeredAt.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (reservationReference != null)
        'reservationReference': reservationReference,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FallbackOfferImpl extends FallbackOffer {
  _FallbackOfferImpl({
    int? id,
    required String externalId,
    required int userRowId,
    int? poolMemberRowId,
    required String userId,
    String? poolMemberId,
    String? tripId,
    required String offerType,
    required String providerName,
    required int estimatedPricePaise,
    required int estimatedWaitMinutes,
    required String status,
    bool? isSimulated,
    DateTime? offeredAt,
    DateTime? acceptedAt,
    String? reservationReference,
  }) : super._(
         id: id,
         externalId: externalId,
         userRowId: userRowId,
         poolMemberRowId: poolMemberRowId,
         userId: userId,
         poolMemberId: poolMemberId,
         tripId: tripId,
         offerType: offerType,
         providerName: providerName,
         estimatedPricePaise: estimatedPricePaise,
         estimatedWaitMinutes: estimatedWaitMinutes,
         status: status,
         isSimulated: isSimulated,
         offeredAt: offeredAt,
         acceptedAt: acceptedAt,
         reservationReference: reservationReference,
       );

  /// Returns a shallow copy of this [FallbackOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FallbackOffer copyWith({
    Object? id = _Undefined,
    String? externalId,
    int? userRowId,
    Object? poolMemberRowId = _Undefined,
    String? userId,
    Object? poolMemberId = _Undefined,
    Object? tripId = _Undefined,
    String? offerType,
    String? providerName,
    int? estimatedPricePaise,
    int? estimatedWaitMinutes,
    String? status,
    bool? isSimulated,
    DateTime? offeredAt,
    DateTime? acceptedAt = const _isc.$UndefinedDateTime(),
    Object? reservationReference = _Undefined,
  }) {
    return FallbackOffer(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      userRowId: userRowId ?? this.userRowId,
      poolMemberRowId: poolMemberRowId is int?
          ? poolMemberRowId
          : this.poolMemberRowId,
      userId: userId ?? this.userId,
      poolMemberId: poolMemberId is String? ? poolMemberId : this.poolMemberId,
      tripId: tripId is String? ? tripId : this.tripId,
      offerType: offerType ?? this.offerType,
      providerName: providerName ?? this.providerName,
      estimatedPricePaise: estimatedPricePaise ?? this.estimatedPricePaise,
      estimatedWaitMinutes: estimatedWaitMinutes ?? this.estimatedWaitMinutes,
      status: status ?? this.status,
      isSimulated: isSimulated ?? this.isSimulated,
      offeredAt: offeredAt ?? this.offeredAt,
      acceptedAt: acceptedAt is _isc.UndefinedSentinel
          ? this.acceptedAt
          : acceptedAt,
      reservationReference: reservationReference is String?
          ? reservationReference
          : this.reservationReference,
    );
  }
}
