import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../../constants/aeropool_constants.dart';
import '../../generated/protocol.dart';
import '../../models/api_exception.dart';
import '../../serializers/dto_serializers.dart';
import '../../services/auth/service_authentication.dart';
import '../../services/clock/clock_service.dart';
import '../../services/flights/flight_service.dart';
import '../../services/redis/redis_service.dart';
import 'http_helpers.dart';

class DestinationsRoute extends Route {
  final ServiceAuthentication auth;
  final AeroRedisService Function(Session) redisFactory;

  DestinationsRoute({required this.auth, required this.redisFactory})
    : super(methods: {Method.get});

  @override
  Future<Result> handleCall(Session session, Request request) {
    return executeRoute(() async {
      auth.verifyGatewayRequest(request, session);
      final redis = redisFactory(session);
      await redis.checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      await auth.requireAuthenticatedUser(request, session);

      final airportCode = (request.queryParameters.raw['airport_code'] ?? 'DEL')
          .toUpperCase();
      final cacheKey = 'destinations:$airportCode';
      final cached = await redis.getRouteMetadataCache(cacheKey);
      if (cached != null) {
        return jsonSuccess(jsonDecode(cached));
      }

      final zones = destinationZones
          .where((z) => z.airport == airportCode)
          .map((z) => z.toJson())
          .toList();
      final payload = {
        'airport_code': airportCode,
        'zones': zones,
      };
      await redis.setRouteMetadataCache(cacheKey, jsonEncode(payload));
      return jsonSuccess(payload);
    });
  }
}

class FlightSyncRoute extends Route {
  final ServiceAuthentication auth;
  final AeroRedisService Function(Session) redisFactory;

  FlightSyncRoute({required this.auth, required this.redisFactory})
    : super(methods: {Method.post});

  @override
  Future<Result> handleCall(Session session, Request request) {
    return executeRoute(() async {
      auth.verifyGatewayRequest(request, session);
      final redis = redisFactory(session);
      await redis.checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      await auth.requireAuthenticatedUser(request, session);

      final body = await readJsonBody(request);
      final flightNumberRaw = (body['flight_number'] as String?)?.trim() ?? '';
      final flightDate = (body['flight_date'] as String?)?.trim() ?? '';

      if (flightNumberRaw.length < 2 ||
          !RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(flightDate)) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'flight_number (>= 2 chars) and flight_date (YYYY-MM-DD) are required.',
        );
      }

      final normalizedNumber = FlightService.normalizeFlightNumber(
        flightNumberRaw,
      );

      var flight = await Flight.db.findFirstRow(
        session,
        where: (t) =>
            t.flightNumber.equals(normalizedNumber) &
            t.flightDate.equals(flightDate),
      );
      flight ??= await Flight.db.findFirstRow(
        session,
        where: (t) => t.flightNumber.equals(normalizedNumber),
      );

      if (flight == null) {
        throw AeroApiException(
          404,
          'FLIGHT_NOT_FOUND',
          "We couldn't find flight $flightNumberRaw in the demo schedule.",
          details: {
            'suggested_flight_numbers': ['AP101', 'AP102', 'AP103', 'AP999'],
            'example': 'AP101',
          },
        );
      }

      final pickupReadyAt = FlightService.calculatePickupReadyTime(
        flight.estimatedArrivalAt,
      );
      final guaranteeCutoffAt = FlightService.calculateGuaranteeCutoffTime(
        flight.scheduledDepartureAt,
      );

      final payload = {
        'flight': DtoSerializers.flight(
          flight,
          pickupReadyAt: pickupReadyAt,
          includeSnakeCaseAliases: true,
        ),
        'baggage_buffer_minutes': AeroRules.baggageBufferMinutes,
        'pickup_ready_at': pickupReadyAt.toUtc().toIso8601String(),
        'guarantee_cutoff_at': guaranteeCutoffAt.toUtc().toIso8601String(),
        'data_source': 'MOCK',
        'is_simulated': true,
      };

      // Non-authoritative public flight schedule metadata cache
      await redis.setFlightCache(normalizedNumber, jsonEncode(payload));

      return jsonSuccess(payload, message: 'Flight synchronized successfully');
    });
  }
}

class TripPlanRoute extends Route {
  final ServiceAuthentication auth;
  final AeroRedisService Function(Session) redisFactory;

  TripPlanRoute({required this.auth, required this.redisFactory})
    : super(methods: {Method.post});

  @override
  Future<Result> handleCall(Session session, Request request) {
    return executeRoute(() async {
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      if (user.verificationStatus != 'VERIFIED') {
        throw const AeroApiException(
          403,
          'VERIFICATION_REQUIRED',
          'Complete airport demo verification first.',
        );
      }

      final body = await readJsonBody(request);
      final flightId = (body['flight_id'] as String?)?.trim() ?? '';
      final destinationZoneId =
          (body['destination_zone_id'] as String?)?.trim() ?? '';
      final luggageSize = body['luggage_size'] as String?;
      final genderPref = body['gender_preference'] as String?;

      if (flightId.isEmpty || destinationZoneId.isEmpty) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'flight_id and destination_zone_id are required.',
        );
      }
      if (luggageSize != null && !luggageUnitsMap.containsKey(luggageSize)) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'Invalid luggage_size.',
        );
      }
      if (genderPref != null &&
          !{'ANY', 'SAME_GENDER', 'WOMEN_ONLY'}.contains(genderPref)) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'Invalid gender_preference.',
        );
      }
      if (genderPref == 'WOMEN_ONLY' && user.gender != 'WOMAN') {
        throw const AeroApiException(
          403,
          'WOMEN_ONLY_ELIGIBILITY_REQUIRED',
          'WOMEN_ONLY preference requires a profile declaring WOMAN.',
        );
      }

      final flight = await Flight.db.findFirstRow(
        session,
        where: (t) => t.externalId.equals(flightId),
      );
      if (flight == null) {
        throw const AeroApiException(
          404,
          'FLIGHT_NOT_FOUND',
          'Flight not found',
        );
      }

      final mockNow = await ClockService.getMockNow(session);
      final guaranteeCutoffAt = FlightService.calculateGuaranteeCutoffTime(
        flight.scheduledDepartureAt,
      );
      final guaranteeEligible =
          mockNow.millisecondsSinceEpoch <=
          guaranteeCutoffAt.millisecondsSinceEpoch;

      final nextLuggage = luggageSize ?? user.luggageSize;
      final nextPref = genderPref ?? user.genderPreference;

      if (luggageSize != null ||
          genderPref != null ||
          destinationZoneId.isNotEmpty) {
        await AeroUser.db.updateRow(
          session,
          user.copyWith(
            luggageSize: nextLuggage,
            luggageUnits: luggageUnitsMap[nextLuggage] ?? user.luggageUnits,
            genderPreference: nextPref,
            destinationZoneId: destinationZoneId,
            updatedAt: DateTime.now().toUtc(),
          ),
        );
      }

      final trip = await Trip.db.insertRow(
        session,
        Trip(
          externalId: generateUuidV4(),
          userRowId: user.id!,
          flightRowId: flight.id!,
          userId: user.externalId,
          flightId: flight.externalId,
          destinationZoneId: destinationZoneId,
          luggageSize: nextLuggage,
          genderPreference: nextPref,
          plannedAt: mockNow,
          guaranteeCutoffAt: guaranteeCutoffAt,
          guaranteeEligible: guaranteeEligible,
          status: 'ACTIVE',
        ),
      );

      return jsonSuccess(
        {
          'trip_id': trip.externalId,
          'planned_at': trip.plannedAt.toUtc().toIso8601String(),
          'guarantee_cutoff_at': trip.guaranteeCutoffAt
              .toUtc()
              .toIso8601String(),
          'guarantee_eligible': trip.guaranteeEligible,
        },
        statusCode: 201,
        message: 'Trip plan saved and guarantee eligibility evaluated',
      );
    });
  }
}
