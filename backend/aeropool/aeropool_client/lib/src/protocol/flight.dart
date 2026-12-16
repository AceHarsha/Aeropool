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

abstract class Flight
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Flight._({
    this.id,
    required this.externalId,
    required this.flightNumber,
    required this.airline,
    required this.originAirportCode,
    required this.destinationAirportCode,
    required this.flightDate,
    required this.scheduledDepartureAt,
    required this.scheduledArrivalAt,
    required this.estimatedArrivalAt,
    required this.pickupReadyAt,
    required this.arrivalTerminal,
    required this.flightStatus,
    String? dataSource,
    bool? isSimulated,
    DateTime? createdAt,
  }) : dataSource = dataSource ?? 'MOCK',
       isSimulated = isSimulated ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory Flight({
    int? id,
    required String externalId,
    required String flightNumber,
    required String airline,
    required String originAirportCode,
    required String destinationAirportCode,
    required String flightDate,
    required DateTime scheduledDepartureAt,
    required DateTime scheduledArrivalAt,
    required DateTime estimatedArrivalAt,
    required DateTime pickupReadyAt,
    required String arrivalTerminal,
    required String flightStatus,
    String? dataSource,
    bool? isSimulated,
    DateTime? createdAt,
  }) = _FlightImpl;

  factory Flight.fromJson(Map<String, dynamic> jsonSerialization) {
    return Flight(
      id: jsonSerialization['id'] as int?,
      externalId: jsonSerialization['externalId'] as String,
      flightNumber: jsonSerialization['flightNumber'] as String,
      airline: jsonSerialization['airline'] as String,
      originAirportCode: jsonSerialization['originAirportCode'] as String,
      destinationAirportCode:
          jsonSerialization['destinationAirportCode'] as String,
      flightDate: jsonSerialization['flightDate'] as String,
      scheduledDepartureAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledDepartureAt'],
      ),
      scheduledArrivalAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledArrivalAt'],
      ),
      estimatedArrivalAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['estimatedArrivalAt'],
      ),
      pickupReadyAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['pickupReadyAt'],
      ),
      arrivalTerminal: jsonSerialization['arrivalTerminal'] as String,
      flightStatus: jsonSerialization['flightStatus'] as String,
      dataSource: jsonSerialization['dataSource'] as String?,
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

  String flightNumber;

  String airline;

  String originAirportCode;

  String destinationAirportCode;

  String flightDate;

  DateTime scheduledDepartureAt;

  DateTime scheduledArrivalAt;

  DateTime estimatedArrivalAt;

  DateTime pickupReadyAt;

  String arrivalTerminal;

  String flightStatus;

  String dataSource;

  bool isSimulated;

  DateTime createdAt;

  /// Returns a shallow copy of this [Flight]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Flight copyWith({
    int? id,
    String? externalId,
    String? flightNumber,
    String? airline,
    String? originAirportCode,
    String? destinationAirportCode,
    String? flightDate,
    DateTime? scheduledDepartureAt,
    DateTime? scheduledArrivalAt,
    DateTime? estimatedArrivalAt,
    DateTime? pickupReadyAt,
    String? arrivalTerminal,
    String? flightStatus,
    String? dataSource,
    bool? isSimulated,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Flight',
      if (id != null) 'id': id,
      'externalId': externalId,
      'flightNumber': flightNumber,
      'airline': airline,
      'originAirportCode': originAirportCode,
      'destinationAirportCode': destinationAirportCode,
      'flightDate': flightDate,
      'scheduledDepartureAt': scheduledDepartureAt.toJson(),
      'scheduledArrivalAt': scheduledArrivalAt.toJson(),
      'estimatedArrivalAt': estimatedArrivalAt.toJson(),
      'pickupReadyAt': pickupReadyAt.toJson(),
      'arrivalTerminal': arrivalTerminal,
      'flightStatus': flightStatus,
      'dataSource': dataSource,
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Flight',
      if (id != null) 'id': id,
      'externalId': externalId,
      'flightNumber': flightNumber,
      'airline': airline,
      'originAirportCode': originAirportCode,
      'destinationAirportCode': destinationAirportCode,
      'flightDate': flightDate,
      'scheduledDepartureAt': scheduledDepartureAt.toJson(),
      'scheduledArrivalAt': scheduledArrivalAt.toJson(),
      'estimatedArrivalAt': estimatedArrivalAt.toJson(),
      'pickupReadyAt': pickupReadyAt.toJson(),
      'arrivalTerminal': arrivalTerminal,
      'flightStatus': flightStatus,
      'dataSource': dataSource,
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

class _FlightImpl extends Flight {
  _FlightImpl({
    int? id,
    required String externalId,
    required String flightNumber,
    required String airline,
    required String originAirportCode,
    required String destinationAirportCode,
    required String flightDate,
    required DateTime scheduledDepartureAt,
    required DateTime scheduledArrivalAt,
    required DateTime estimatedArrivalAt,
    required DateTime pickupReadyAt,
    required String arrivalTerminal,
    required String flightStatus,
    String? dataSource,
    bool? isSimulated,
    DateTime? createdAt,
  }) : super._(
         id: id,
         externalId: externalId,
         flightNumber: flightNumber,
         airline: airline,
         originAirportCode: originAirportCode,
         destinationAirportCode: destinationAirportCode,
         flightDate: flightDate,
         scheduledDepartureAt: scheduledDepartureAt,
         scheduledArrivalAt: scheduledArrivalAt,
         estimatedArrivalAt: estimatedArrivalAt,
         pickupReadyAt: pickupReadyAt,
         arrivalTerminal: arrivalTerminal,
         flightStatus: flightStatus,
         dataSource: dataSource,
         isSimulated: isSimulated,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Flight]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Flight copyWith({
    Object? id = _Undefined,
    String? externalId,
    String? flightNumber,
    String? airline,
    String? originAirportCode,
    String? destinationAirportCode,
    String? flightDate,
    DateTime? scheduledDepartureAt,
    DateTime? scheduledArrivalAt,
    DateTime? estimatedArrivalAt,
    DateTime? pickupReadyAt,
    String? arrivalTerminal,
    String? flightStatus,
    String? dataSource,
    bool? isSimulated,
    DateTime? createdAt,
  }) {
    return Flight(
      id: id is int? ? id : this.id,
      externalId: externalId ?? this.externalId,
      flightNumber: flightNumber ?? this.flightNumber,
      airline: airline ?? this.airline,
      originAirportCode: originAirportCode ?? this.originAirportCode,
      destinationAirportCode:
          destinationAirportCode ?? this.destinationAirportCode,
      flightDate: flightDate ?? this.flightDate,
      scheduledDepartureAt: scheduledDepartureAt ?? this.scheduledDepartureAt,
      scheduledArrivalAt: scheduledArrivalAt ?? this.scheduledArrivalAt,
      estimatedArrivalAt: estimatedArrivalAt ?? this.estimatedArrivalAt,
      pickupReadyAt: pickupReadyAt ?? this.pickupReadyAt,
      arrivalTerminal: arrivalTerminal ?? this.arrivalTerminal,
      flightStatus: flightStatus ?? this.flightStatus,
      dataSource: dataSource ?? this.dataSource,
      isSimulated: isSimulated ?? this.isSimulated,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
