import '../generated/protocol.dart';

class DtoSerializers {
  static Map<String, dynamic> user(AeroUser u) => {
    'id': u.externalId,
    'fullName': u.fullName,
    'displayName': u.displayName,
    'email': u.email,
    'verificationMethod': u.verificationMethod,
    'verificationStatus': u.verificationStatus,
    'verificationIsSimulated': u.verificationIsSimulated,
    'corporateDomain': u.corporateDomain,
    'linkedinProfileUrl': u.linkedinProfileUrl,
    'gender': u.gender,
    'genderPreference': u.genderPreference,
    'luggageSize': u.luggageSize,
    'luggageUnits': u.luggageUnits,
    'destinationZoneId': u.destinationZoneId,
    'rating': u.rating,
    'ratingIsSimulated': u.ratingIsSimulated,
    'completedRides': u.completedRides,
    'createdAt': u.createdAt.toUtc().toIso8601String(),
    'updatedAt': u.updatedAt.toUtc().toIso8601String(),
  };

  static Map<String, dynamic> flight(
    Flight f, {
    required DateTime pickupReadyAt,
    bool includeSnakeCaseAliases = false,
  }) => {
    'id': f.externalId,
    'flightNumber': f.flightNumber,
    'airline': f.airline,
    'originAirportCode': f.originAirportCode,
    'destinationAirportCode': f.destinationAirportCode,
    'flightDate': f.flightDate,
    'scheduledDepartureAt': f.scheduledDepartureAt.toUtc().toIso8601String(),
    'scheduledArrivalAt': f.scheduledArrivalAt.toUtc().toIso8601String(),
    'estimatedArrivalAt': f.estimatedArrivalAt.toUtc().toIso8601String(),
    'pickupReadyAt': pickupReadyAt.toUtc().toIso8601String(),
    'arrivalTerminal': f.arrivalTerminal,
    'flightStatus': f.flightStatus,
    'dataSource': f.dataSource,
    'isSimulated': f.isSimulated,
    'createdAt': f.createdAt.toUtc().toIso8601String(),
    if (includeSnakeCaseAliases) ...{
      'flight_number': f.flightNumber,
      'origin_airport_code': f.originAirportCode,
      'destination_airport_code': f.destinationAirportCode,
      'flight_date': f.flightDate,
      'scheduled_departure_at': f.scheduledDepartureAt
          .toUtc()
          .toIso8601String(),
      'scheduled_arrival_at': f.scheduledArrivalAt.toUtc().toIso8601String(),
      'estimated_arrival_at': f.estimatedArrivalAt.toUtc().toIso8601String(),
      'pickup_ready_at': pickupReadyAt.toUtc().toIso8601String(),
      'arrival_terminal': f.arrivalTerminal,
      'flight_status': f.flightStatus,
      'data_source': f.dataSource,
      'is_simulated': f.isSimulated,
    },
  };

  static Map<String, dynamic> pool(Pool p) => {
    'id': p.externalId,
    'poolCode': p.poolCode,
    'createdByUserId': p.createdByUserId,
    'airportCode': p.airportCode,
    'destinationZoneId': p.destinationZoneId,
    'destinationZoneName': p.destinationZoneName,
    'status': p.status,
    'vehicleType': p.vehicleType,
    'maxPassengers': p.maxPassengers,
    'luggageCapacityUnits': p.luggageCapacityUnits,
    'currentPassengers': p.currentPassengers,
    'estimatedPickupAt': p.estimatedPickupAt.toUtc().toIso8601String(),
    'estimatedTotalFarePaise': p.estimatedTotalFarePaise,
    'estimatedIndividualFarePaise': p.estimatedIndividualFarePaise,
    'baseSoloFarePaise': p.baseSoloFarePaise,
    'pickupZone': p.pickupZone,
    'createdAt': p.createdAt.toUtc().toIso8601String(),
    'updatedAt': p.updatedAt.toUtc().toIso8601String(),
  };

  static Map<String, dynamic> poolMember(PoolMember m) => {
    'id': m.externalId,
    'poolId': m.poolId,
    'userId': m.userId,
    'flightId': m.flightId,
    'membershipStatus': m.membershipStatus,
    'joinedAt': m.joinedAt.toUtc().toIso8601String(),
    'confirmedAt': m.confirmedAt?.toUtc().toIso8601String(),
    'plannedAt': m.plannedAt.toUtc().toIso8601String(),
    'guaranteeCutoffAt': m.guaranteeCutoffAt.toUtc().toIso8601String(),
    'guaranteeEligible': m.guaranteeEligible,
    'guaranteeStatus': m.guaranteeStatus,
    'estimatedFarePaise': m.estimatedFarePaise,
    'fallbackStatus': m.fallbackStatus,
  };

  static Map<String, dynamic> rideBooking(
    RideBooking b, {
    List<RideStatusEvent> events = const [],
  }) => {
    'id': b.externalId,
    'bookingReference': b.bookingReference,
    'booking_reference': b.bookingReference,
    'userId': b.userId,
    'pickupLocationName': b.pickupLocationName,
    'pickup_location': b.pickupLocationName,
    'dropLocationName': b.dropLocationName,
    'drop_location': b.dropLocationName,
    'vehicleType': b.vehicleType,
    'vehicle_type': b.vehicleType,
    'vehicleName': b.vehicleName,
    'vehicle_name': b.vehicleName,
    'distanceKm': b.distanceKm,
    'distance_km': b.distanceKm,
    'estimatedFarePaise': b.estimatedFarePaise,
    'estimated_fare_paise': b.estimatedFarePaise,
    'estimated_fare_inr': b.estimatedFarePaise / 100,
    'estimatedWaitMinutes': b.estimatedWaitMinutes,
    'estimated_wait_minutes': b.estimatedWaitMinutes,
    'paymentMethod': b.paymentMethod,
    'payment_method': b.paymentMethod,
    'status': b.status,
    'scheduledAt': b.scheduledAt?.toUtc().toIso8601String(),
    'userRating': b.userRating,
    'user_rating': b.userRating,
    'cancelledAt': b.cancelledAt?.toUtc().toIso8601String(),
    'cancellationReason': b.cancellationReason,
    'isSimulated': true,
    'is_simulated': true,
    'createdAt': b.createdAt.toUtc().toIso8601String(),
    'created_at': b.createdAt.toUtc().toIso8601String(),
    'updatedAt': b.updatedAt.toUtc().toIso8601String(),
    'driver': b.driverName != null
        ? {
            'name': b.driverName!.split(' ').first,
            'rating': b.driverRating ?? 4.8,
            'vehicle_model': b.vehicleModel ?? 'Demo Vehicle',
            'vehicle_plate': b.vehiclePlate ?? 'DEMO',
            'is_simulated': true,
          }
        : null,
    'events': events
        .map(
          (e) => {
            'id': e.externalId,
            'status': e.status,
            'createdAt': e.createdAt.toUtc().toIso8601String(),
          },
        )
        .toList(),
  };
}
