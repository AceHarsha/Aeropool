import '../../constants/aeropool_constants.dart';

class FlightService {
  static String normalizeFlightNumber(String flightNumber) {
    return flightNumber.trim().toUpperCase();
  }

  static DateTime calculatePickupReadyTime(DateTime estimatedArrivalAt) {
    return estimatedArrivalAt.toUtc().add(
      const Duration(minutes: AeroRules.baggageBufferMinutes),
    );
  }

  static DateTime calculateGuaranteeCutoffTime(DateTime scheduledDepartureAt) {
    return scheduledDepartureAt.toUtc().subtract(
      const Duration(minutes: AeroRules.guaranteeCutoffMinutesBeforeDeparture),
    );
  }
}
