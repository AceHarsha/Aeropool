import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../../constants/aeropool_constants.dart';
import '../../generated/protocol.dart';
import '../../models/api_exception.dart';
import '../../serializers/dto_serializers.dart';
import '../../services/auth/service_authentication.dart';
import '../../services/redis/redis_service.dart';
import '../../services/rides/city_ride_service.dart';
import 'http_helpers.dart';

class CityRidesModule extends Route {
  final ServiceAuthentication auth;
  final AeroRedisService Function(Session) redisFactory;
  final Future<Session> Function(Request)? sessionResolver;

  CityRidesModule({
    required this.auth,
    required this.redisFactory,
    this.sessionResolver,
  });

  Future<Session> _session(Request r) =>
      sessionResolver != null ? sessionResolver!(r) : r.session;

  @override
  Future<Result> handleCall(Session session, Request request) async =>
      Response.notFound();

  @override
  void injectIn(RelicRouter router) => mountRoutes(router, '');

  void mountRoutes(RelicRouter router, [String prefix = '']) {
    router
      ..get('$prefix/vehicle-types', _getVehicleTypes)
      ..get('$prefix/locations', _getLocations)
      ..post('$prefix/estimate', _estimateRide)
      ..post('$prefix/book', _bookRide)
      ..get('$prefix/history', _getRideHistory)
      ..get('$prefix/:id', _getBookingById)
      ..post('$prefix/:id/cancel', _cancelRide)
      ..post('$prefix/:id/rate', _rateRide);
  }

  Future<RideBooking> _findOwnedBooking(
    Session session,
    String bookingId,
    String userId, {
    Transaction? transaction,
    LockMode? lockMode,
  }) async {
    final booking = await RideBooking.db.findFirstRow(
      session,
      where: (t) => t.externalId.equals(bookingId) & t.userId.equals(userId),
      transaction: transaction,
      lockMode: lockMode,
    );
    if (booking == null) {
      throw const AeroApiException(404, 'RIDE_NOT_FOUND', 'Ride not found.');
    }
    return booking;
  }

  Future<List<RideStatusEvent>> _eventsForBooking(
    Session session,
    String bookingExternalId, {
    Transaction? transaction,
  }) {
    return RideStatusEvent.db.find(
      session,
      where: (t) => t.bookingId.equals(bookingExternalId),
      orderBy: (t) => t.createdAt,
      transaction: transaction,
    );
  }

  Future<Result> _getVehicleTypes(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      return jsonSuccess({
        'vehicle_types': cityVehicleTypes.map((v) => v.toJson()).toList(),
      });
    });
  }

  Future<Result> _getLocations(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );

      final q = (request.queryParameters.raw['q'] ?? '').trim();
      final locations = await RideLocation.db.find(
        session,
        where: q.isNotEmpty
            ? (t) => t.name.ilike('%$q%') | t.area.ilike('%$q%')
            : null,
        orderBy: (t) => t.isPopular.desc(),
      );

      return jsonSuccess({
        'locations': locations
            .map(
              (l) => {
                'id': l.externalId,
                'name': l.name,
                'address': l.address,
                'area': l.area,
                'city': l.city,
                'lat': l.lat,
                'lng': l.lng,
                'isPopular': l.isPopular,
                'createdAt': l.createdAt.toUtc().toIso8601String(),
              },
            )
            .toList(),
      });
    });
  }

  Future<Result> _estimateRide(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );

      final body = await readJsonBody(request);
      final rawPickup = (body['pickup_location'] as String?)?.trim() ?? '';
      final rawDrop = (body['drop_location'] as String?)?.trim() ?? '';
      if (rawPickup.length < 2 ||
          rawPickup.length > 200 ||
          rawDrop.length < 2 ||
          rawDrop.length > 200) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'pickup_location and drop_location must be between 2 and 200 characters.',
        );
      }

      final pickup = CityRideService.normalizeLocation(rawPickup);
      final drop = CityRideService.normalizeLocation(rawDrop);
      final distance = CityRideService.calculateCityDistance(pickup, drop);
      final estimates = await CityRideService.estimatesFromDatabase(
        session,
        distance,
      );
      final expiresAt = DateTime.now().toUtc().add(const Duration(minutes: 10));

      final quote = await RideQuote.db.insertRow(
        session,
        RideQuote(
          externalId: generateUuidV4(),
          pickupLocationName: pickup,
          dropLocationName: drop,
          distanceKm: distance,
          estimatesJson: jsonEncode(estimates),
          expiresAt: expiresAt,
        ),
      );

      return jsonSuccess({
        'quote_id': quote.externalId,
        'expires_at': quote.expiresAt.toUtc().toIso8601String(),
        'pickup_location': pickup,
        'drop_location': drop,
        'distance_km': distance,
        'distance_source': CityRideService.distanceSource(pickup, drop),
        'estimates': estimates,
      });
    });
  }

  Future<Result> _bookRide(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      final body = await readJsonBody(request);
      final rawPickup = (body['pickup_location'] as String?)?.trim() ?? '';
      final rawDrop = (body['drop_location'] as String?)?.trim() ?? '';
      final vehicleType = (body['vehicle_type'] as String?)?.trim() ?? '';
      final paymentMethod =
          (body['payment_method'] as String?)?.trim() ?? 'CASH';
      final quoteId = (body['quote_id'] as String?)?.trim();
      final scheduledAtRaw = (body['scheduled_at'] as String?)?.trim();

      final key =
          (body['idempotency_key'] as String?)?.trim() ??
          request.headers['idempotency-key']?.firstOrNull?.trim() ??
          '';
      if (key.length < 8 || key.length > 100) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'A valid Idempotency-Key (8-100 chars) is required.',
        );
      }

      if (rawPickup.length < 2 || rawDrop.length < 2) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'pickup_location and drop_location are required.',
        );
      }
      if (!{
        'BIKE',
        'AUTO',
        'CAB_MINI',
        'CAB_SEDAN',
        'CAB_SUV',
      }.contains(vehicleType)) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'Invalid vehicle_type.',
        );
      }
      if (!{'CASH', 'MOCK_UPI'}.contains(paymentMethod)) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'Invalid payment_method.',
        );
      }

      DateTime? scheduledAt;
      if (scheduledAtRaw != null && scheduledAtRaw.isNotEmpty) {
        scheduledAt = DateTime.tryParse(scheduledAtRaw)?.toUtc();
        if (scheduledAt == null) {
          throw const AeroApiException(
            400,
            'VALIDATION_ERROR',
            'Invalid scheduled_at ISO-8601 timestamp.',
          );
        }
      }

      final pickup = CityRideService.normalizeLocation(rawPickup);
      final drop = CityRideService.normalizeLocation(rawDrop);

      final result = await session.db.transaction((tx) async {
        // Lock user row to serialize concurrent idempotent/booking submissions
        await AeroUser.db.findById(
          session,
          user.id!,
          lockMode: LockMode.forUpdate,
          transaction: tx,
        );

        final existing = await RideBooking.db.findFirstRow(
          session,
          where: (t) =>
              t.userId.equals(user.externalId) & t.idempotencyKey.equals(key),
          transaction: tx,
        );
        if (existing != null) {
          if (existing.pickupLocationName != pickup ||
              existing.dropLocationName != drop ||
              existing.vehicleType != vehicleType ||
              existing.paymentMethod != paymentMethod ||
              existing.scheduledAt?.toUtc().toIso8601String() !=
                  scheduledAt?.toUtc().toIso8601String()) {
            throw const AeroApiException(
              409,
              'IDEMPOTENCY_CONFLICT',
              'This submission key belongs to a different ride.',
            );
          }
          final events = await _eventsForBooking(
            session,
            existing.externalId,
            transaction: tx,
          );
          return (booking: existing, events: events);
        }

        final distance = CityRideService.calculateCityDistance(pickup, drop);
        if (scheduledAt != null &&
            scheduledAt.millisecondsSinceEpoch <
                DateTime.now().toUtc().millisecondsSinceEpoch + 60000) {
          throw const AeroApiException(
            400,
            'INVALID_SCHEDULE_TIME',
            'Schedule at least one minute in the future.',
          );
        }

        final config = await RideVehicle.db.findFirstRow(
          session,
          where: (t) => t.code.equals(vehicleType),
          transaction: tx,
        );
        if (config == null) {
          throw const AeroApiException(
            400,
            'UNKNOWN_VEHICLE',
            'Unsupported vehicle configuration.',
          );
        }

        // Server-authoritative fare calculation (ignores any client-supplied price)
        var fare =
            config.baseFarePaise +
            (config.perKmPaise * distance).round() +
            config.platformFeePaise;

        if (quoteId != null && quoteId.isNotEmpty) {
          final quote = await RideQuote.db.findFirstRow(
            session,
            where: (t) => t.externalId.equals(quoteId),
            transaction: tx,
          );
          if (quote == null ||
              quote.expiresAt.isBefore(DateTime.now().toUtc()) ||
              quote.pickupLocationName != pickup ||
              quote.dropLocationName != drop) {
            throw const AeroApiException(
              409,
              'QUOTE_EXPIRED',
              'Quote expired or changed. Please request a new estimate.',
            );
          }
          final parsedEstimates =
              jsonDecode(quote.estimatesJson) as List<dynamic>;
          final matched = parsedEstimates
              .cast<Map<String, dynamic>>()
              .where((x) => x['vehicleType'] == vehicleType)
              .firstOrNull;
          if (matched != null) {
            fare = (matched['estimatedFarePaise'] as num).toInt();
          }
        }

        final matchedLocs = await RideLocation.db.find(
          session,
          where: (t) => t.name.inSet({pickup, drop}),
          transaction: tx,
        );
        final pickupLocId = matchedLocs
            .where((l) => l.name == pickup)
            .firstOrNull
            ?.externalId;
        final dropLocId = matchedLocs
            .where((l) => l.name == drop)
            .firstOrNull
            ?.externalId;

        final bookingExternalId = generateUuidV4();
        final bookingRef =
            'CITY-${bookingExternalId.replaceAll('-', '').substring(0, 12).toUpperCase()}';

        final created = await RideBooking.db.insertRow(
          session,
          RideBooking(
            externalId: bookingExternalId,
            bookingReference: bookingRef,
            userRowId: user.id!,
            userId: user.externalId,
            pickupLocationName: pickup,
            dropLocationName: drop,
            pickupLocationId: pickupLocId,
            dropLocationId: dropLocId,
            vehicleType: vehicleType,
            vehicleName: config.name,
            distanceKm: distance,
            estimatedFarePaise: fare,
            estimatedWaitMinutes: config.waitMinutes,
            paymentMethod: paymentMethod,
            scheduledAt: scheduledAt,
            quoteId: quoteId,
            idempotencyKey: key,
            status: 'REQUESTED',
            isSimulated: true,
          ),
          transaction: tx,
        );

        final evt = await RideStatusEvent.db.insertRow(
          session,
          RideStatusEvent(
            externalId: generateUuidV4(),
            bookingRowId: created.id!,
            bookingId: created.externalId,
            status: 'REQUESTED',
          ),
          transaction: tx,
        );

        return (booking: created, events: [evt]);
      });

      return jsonSuccess(
        {
          'booking': DtoSerializers.rideBooking(
            result.booking,
            events: result.events,
          ),
        },
        statusCode: 201,
      );
    });
  }

  Future<Result> _getBookingById(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      final bookingId = request.pathParameters.raw[#id]?.trim() ?? '';
      final booking = await _findOwnedBooking(
        session,
        bookingId,
        user.externalId,
      );
      final events = await _eventsForBooking(session, booking.externalId);

      return jsonSuccess({
        'booking': DtoSerializers.rideBooking(booking, events: events),
      });
    });
  }

  Future<Result> _getRideHistory(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      final rides = await RideBooking.db.find(
        session,
        where: (t) => t.userId.equals(user.externalId),
        orderBy: (t) => t.createdAt.desc(),
      );

      final rideDtos = <Map<String, dynamic>>[];
      for (final r in rides) {
        final events = await _eventsForBooking(session, r.externalId);
        rideDtos.add(DtoSerializers.rideBooking(r, events: events));
      }

      final memberships = await PoolMember.db.find(
        session,
        where: (t) => t.userId.equals(user.externalId),
      );
      final airportList = <Map<String, dynamic>>[];
      for (final m in memberships) {
        final pool = await Pool.db.findFirstRow(
          session,
          where: (t) => t.externalId.equals(m.poolId),
        );
        airportList.add({
          ...DtoSerializers.poolMember(m),
          if (pool != null) 'pool': DtoSerializers.pool(pool),
        });
      }

      final acceptedFallbacks = await FallbackOffer.db.find(
        session,
        where: (t) =>
            t.userId.equals(user.externalId) & t.status.equals('ACCEPTED'),
      );

      return jsonSuccess({
        'rides': rideDtos,
        'airport': airportList,
        'fallbacks': acceptedFallbacks
            .map(
              (o) => {
                'id': o.externalId,
                'userId': o.userId,
                'offerType': o.offerType,
                'providerName': o.providerName,
                'estimatedPricePaise': o.estimatedPricePaise,
                'estimatedWaitMinutes': o.estimatedWaitMinutes,
                'status': o.status,
                'isSimulated': o.isSimulated,
                'reservationReference': o.reservationReference,
                'acceptedAt': o.acceptedAt?.toUtc().toIso8601String(),
              },
            )
            .toList(),
      });
    });
  }

  Future<Result> _cancelRide(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      final bookingId = request.pathParameters.raw[#id]?.trim() ?? '';
      final body = await readJsonBody(request, allowEmpty: true);
      final reason =
          (body['reason'] as String?)?.trim() ?? 'Cancelled by passenger';

      final result = await session.db.transaction((tx) async {
        final booking = await _findOwnedBooking(
          session,
          bookingId,
          user.externalId,
          transaction: tx,
          lockMode: LockMode.forUpdate,
        );
        if (booking.status == 'COMPLETED') {
          throw const AeroApiException(
            409,
            'ALREADY_COMPLETED',
            'Completed rides cannot be cancelled.',
          );
        }
        if (booking.status == 'CANCELLED') {
          final events = await _eventsForBooking(
            session,
            booking.externalId,
            transaction: tx,
          );
          return (booking: booking, events: events);
        }

        if (booking.driverId != null) {
          final driver = await RideDriver.db.findFirstRow(
            session,
            where: (t) => t.externalId.equals(booking.driverId!),
            lockMode: LockMode.forUpdate,
            transaction: tx,
          );
          if (driver != null) {
            await RideDriver.db.updateRow(
              session,
              driver.copyWith(isAvailable: true),
              transaction: tx,
            );
          }
        }

        final updated = await RideBooking.db.updateRow(
          session,
          booking.copyWith(
            status: 'CANCELLED',
            cancelledAt: DateTime.now().toUtc(),
            cancellationReason: reason,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );

        await RideStatusEvent.db.insertRow(
          session,
          RideStatusEvent(
            externalId: generateUuidV4(),
            bookingRowId: updated.id!,
            bookingId: updated.externalId,
            status: 'CANCELLED',
          ),
          transaction: tx,
        );

        final events = await _eventsForBooking(
          session,
          updated.externalId,
          transaction: tx,
        );
        return (booking: updated, events: events);
      });

      return jsonSuccess(
        {
          'booking': DtoSerializers.rideBooking(
            result.booking,
            events: result.events,
          ),
        },
        message: 'Simulated ride cancelled. No payment was taken.',
      );
    });
  }

  Future<Result> _rateRide(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      final bookingId = request.pathParameters.raw[#id]?.trim() ?? '';
      final body = await readJsonBody(request);
      final rating = (body['rating'] as num?)?.toInt();
      if (rating == null || rating < 1 || rating > 5) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'rating must be an integer between 1 and 5.',
        );
      }

      final booking = await _findOwnedBooking(
        session,
        bookingId,
        user.externalId,
      );
      if (booking.status != 'COMPLETED') {
        throw const AeroApiException(
          409,
          'NOT_COMPLETED',
          'Only completed rides can be rated.',
        );
      }

      final updated = await RideBooking.db.updateRow(
        session,
        booking.copyWith(
          userRating: rating,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
      final events = await _eventsForBooking(session, updated.externalId);

      return jsonSuccess({
        'booking': DtoSerializers.rideBooking(updated, events: events),
      });
    });
  }
}
