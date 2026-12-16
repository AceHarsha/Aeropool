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

abstract class RideStatusEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideStatusEvent._({
    this.id,
    required this.externalId,
    required this.bookingRowId,
    required this.bookingId,
    required this.status,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory RideStatusEvent({
    int? id,
    required String externalId,
    required int bookingRowId,
    required String bookingId,
    required String status,
    DateTime? createdAt,
  }) = _RideStatusEventImpl;

  factory RideStatusEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideStatusEvent(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      bookingRowId: jsonSerialization['bookingRowId'] as int,
      bookingId: jsonSerialization['bookingId'] as String,
      status: jsonSerialization['status'] as String,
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

  int bookingRowId;

  String bookingId;

  String status;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideStatusEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideStatusEvent copyWith({
    int? id,
    String? externalId,
    int? bookingRowId,
    String? bookingId,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideStatusEvent',
      if (id != null) 'id': id,
      'externalId': externalId,
      'bookingRowId': bookingRowId,
      'bookingId': bookingId,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideStatusEvent',
      if (id != null) 'id': id,
      'externalId': externalId,
      'bookingRowId': bookingRowId,
      'bookingId': bookingId,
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

class _RideStatusEventImpl extends RideStatusEvent {
  _RideStatusEventImpl({
    int? id,
    required String externalId,
    required int bookingRowId,
    required String bookingId,
    required String status,
    DateTime? createdAt,
  }) : super._(
         id: id,
         externalId: externalId,
         bookingRowId: bookingRowId,
         bookingId: bookingId,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideStatusEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideStatusEvent copyWith({
    Object? id = _Undefined,
    String? externalId,
    int? bookingRowId,
    String? bookingId,
    String? status,
    DateTime? createdAt,
  }) {
    return RideStatusEvent(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      bookingRowId: bookingRowId ?? this.bookingRowId,
      bookingId: bookingId ?? this.bookingId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
