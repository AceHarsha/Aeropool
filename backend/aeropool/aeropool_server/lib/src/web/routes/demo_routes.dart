import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../../constants/aeropool_constants.dart';
import '../../generated/protocol.dart';
import '../../models/api_exception.dart';
import '../../serializers/dto_serializers.dart';
import '../../services/auth/service_authentication.dart';
import '../../services/clock/clock_service.dart';
import '../../services/guarantee/guarantee_engine.dart';
import '../../services/redis/redis_service.dart';
import '../../services/seed/seed_service.dart';
import 'http_helpers.dart';

class DemoModule extends Route {
  final ServiceAuthentication auth;
  final AeroRedisService Function(Session) redisFactory;
  final Future<Session> Function(Request)? sessionResolver;

  DemoModule({
    required this.auth,
    required this.redisFactory,
    this.sessionResolver,
  });

  Future<Session> _session(Request r) =>
      sessionResolver != null ? sessionResolver!(r) : r.session;

  @override
  Future<Result> handleCall(Session session, Request request) async =>
      Response.notFound();

  bool _isDemoEnabled(Session session) {
    final envVal = Platform.environment['DEMO_MODE']?.trim().toLowerCase();
    if (envVal == 'false') return false;
    return true;
  }

  @override
  void injectIn(RelicRouter router) => mountRoutes(router, '');

  void mountRoutes(RelicRouter router, [String prefix = '']) {
    router
      ..post('$prefix/scenario', _selectScenario)
      ..post('$prefix/advance-clock', _advanceClock)
      ..post('$prefix/reset', _resetDemo)
      ..get('$prefix/status', _getDemoStatus)
      ..post('$prefix/rides/:id/advance', _advanceRide);
  }

  Future<Result> _selectScenario(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      if (!_isDemoEnabled(session)) {
        throw const AeroApiException(
          403,
          'DEMO_DISABLED',
          'Demo controls are disabled.',
        );
      }
      final redis = redisFactory(session);
      await redis.checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );

      final body = await readJsonBody(request);
      final scenario = (body['scenario'] as String?)?.trim() ?? '';
      if (scenario != 'SUCCESSFUL_POOL' && scenario != 'NO_MATCH_FALLBACK') {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'scenario must be SUCCESSFUL_POOL or NO_MATCH_FALLBACK.',
        );
      }

      await SeedService.seedDatabase(session, scenario: scenario);
      await redis.invalidateAllDemoCaches();

      final mockNow = await ClockService.getMockNow(session);
      final activeEmail = scenario == 'SUCCESSFUL_POOL'
          ? 'aarav@example.com'
          : 'neha@example.com';
      final flightNum = scenario == 'SUCCESSFUL_POOL' ? 'AP101' : 'AP999';

      final activeUser = await AeroUser.db.findFirstRow(
        session,
        where: (t) => t.email.equals(activeEmail),
      );
      final flight = await Flight.db.findFirstRow(
        session,
        where: (t) => t.flightNumber.equals(flightNum),
      );

      return jsonSuccess(
        {
          'scenario': scenario,
          'seeded': true,
          'active_user_id': activeUser?.externalId,
          'mock_now': mockNow.toUtc().toIso8601String(),
          'flight_id': flight?.externalId,
        },
        message: 'Switched demo scenario to $scenario',
      );
    });
  }

  Future<Result> _advanceClock(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      if (!_isDemoEnabled(session)) {
        throw const AeroApiException(
          403,
          'DEMO_DISABLED',
          'Demo controls are disabled.',
        );
      }
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );

      final body = await readJsonBody(request);
      final minutesForward = (body['minutes_forward'] as num?)?.toInt();
      if (minutesForward == null ||
          minutesForward < 0 ||
          minutesForward > 300) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'minutes_forward must be between 0 and 300.',
        );
      }

      final times = await ClockService.advanceClock(session, minutesForward);

      final poolMembers = await PoolMember.db.find(session);
      for (final member in poolMembers) {
        final user = await AeroUser.db.findFirstRow(
          session,
          where: (t) => t.externalId.equals(member.userId),
        );
        final flight = await Flight.db.findFirstRow(
          session,
          where: (t) => t.externalId.equals(member.flightId),
        );
        if (user != null && flight != null) {
          await GuaranteeEngine.evaluateUserGuarantee(
            session,
            user: user,
            flightDepartureAt: flight.scheduledDepartureAt,
            tripPlannedAt: member.plannedAt,
            mockNow: times.current,
            poolMember: member,
          );
        }
      }

      final trips = await Trip.db.find(session);
      for (final trip in trips) {
        final user = await AeroUser.db.findFirstRow(
          session,
          where: (t) => t.externalId.equals(trip.userId),
        );
        final flight = await Flight.db.findFirstRow(
          session,
          where: (t) => t.externalId.equals(trip.flightId),
        );
        if (user != null && flight != null) {
          await GuaranteeEngine.evaluateUserGuarantee(
            session,
            user: user,
            flightDepartureAt: flight.scheduledDepartureAt,
            tripPlannedAt: trip.plannedAt,
            mockNow: times.current,
            tripId: trip.externalId,
          );
        }
      }

      return jsonSuccess(
        {
          'previous_mock_now': times.previous.toUtc().toIso8601String(),
          'current_mock_now': times.current.toUtc().toIso8601String(),
          'guarantee_evaluation_triggered': true,
        },
        message: 'Simulated clock advanced by $minutesForward minutes',
      );
    });
  }

  Future<Result> _resetDemo(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      if (!_isDemoEnabled(session)) {
        throw const AeroApiException(
          403,
          'DEMO_DISABLED',
          'Demo controls are disabled.',
        );
      }
      final redis = redisFactory(session);
      await redis.checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );

      await readJsonBody(request, allowEmpty: true);
      await SeedService.seedDatabase(session, scenario: 'SUCCESSFUL_POOL');
      await redis.invalidateAllDemoCaches();

      return jsonSuccess(
        {
          'reset_completed': true,
          'active_scenario': 'SUCCESSFUL_POOL',
        },
        message: 'Demo fixtures and clock successfully reset to initial state',
      );
    });
  }

  Future<Result> _getDemoStatus(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );

      final state = await ClockService.getState(session);
      return jsonSuccess({
        'mock_now': state.mockNow.toUtc().toIso8601String(),
        'active_scenario': state.activeScenario,
        'is_clock_advanced': state.isClockAdvanced,
      });
    });
  }

  Future<Result> _advanceRide(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      if (!_isDemoEnabled(session)) {
        throw const AeroApiException(
          403,
          'DEMO_DISABLED',
          'Demo controls are disabled.',
        );
      }
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      final bookingId = request.pathParameters.raw[#id]?.trim() ?? '';
      final body = await readJsonBody(request, allowEmpty: true);
      final requestedNext = (body['next_status'] as String?)?.trim();

      const stages = [
        'REQUESTED',
        'DRIVER_ASSIGNED',
        'ARRIVING',
        'ARRIVED',
        'STARTED',
        'COMPLETED',
      ];

      final result = await session.db.transaction((tx) async {
        final booking = await RideBooking.db.findFirstRow(
          session,
          where: (t) =>
              t.externalId.equals(bookingId) & t.userId.equals(user.externalId),
          lockMode: LockMode.forUpdate,
          transaction: tx,
        );
        if (booking == null) {
          throw const AeroApiException(
            404,
            'RIDE_NOT_FOUND',
            'Ride not found.',
          );
        }

        final idx = stages.indexOf(booking.status);
        if (idx < 0 || idx + 1 >= stages.length) {
          throw const AeroApiException(
            409,
            'RIDE_ENDED',
            'This ride has ended.',
          );
        }
        final nextStatus = stages[idx + 1];
        if (requestedNext != null &&
            requestedNext.isNotEmpty &&
            requestedNext != nextStatus) {
          throw const AeroApiException(
            409,
            'INVALID_TRANSITION',
            'Ride stages must advance in order.',
          );
        }
        if (booking.scheduledAt != null &&
            booking.scheduledAt!.isAfter(DateTime.now().toUtc())) {
          throw const AeroApiException(
            409,
            'NOT_DUE_YET',
            'This scheduled ride is not due yet.',
          );
        }

        RideDriver? assignedDriver;
        if (nextStatus == 'DRIVER_ASSIGNED') {
          assignedDriver = await RideDriver.db.findFirstRow(
            session,
            where: (t) =>
                t.vehicleType.equals(booking.vehicleType) &
                t.isAvailable.equals(true) &
                t.isSimulated.equals(true),
            lockMode: LockMode.forUpdate,
            lockBehavior: LockBehavior.skipLocked,
            transaction: tx,
          );
          if (assignedDriver == null) {
            throw const AeroApiException(
              409,
              'NO_DRIVER_AVAILABLE',
              'No simulated driver is available. Try again after an active ride ends.',
            );
          }
          await RideDriver.db.updateRow(
            session,
            assignedDriver.copyWith(isAvailable: false),
            transaction: tx,
          );
        }

        if (nextStatus == 'COMPLETED' && booking.driverId != null) {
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
            status: nextStatus,
            driverRowId: assignedDriver?.id ?? booking.driverRowId,
            driverId: assignedDriver?.externalId ?? booking.driverId,
            driverName: assignedDriver?.name ?? booking.driverName,
            driverRating: assignedDriver?.rating ?? booking.driverRating,
            vehicleModel: assignedDriver?.vehicleModel ?? booking.vehicleModel,
            vehiclePlate: assignedDriver?.vehiclePlate ?? booking.vehiclePlate,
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
            status: nextStatus,
          ),
          transaction: tx,
        );

        final events = await RideStatusEvent.db.find(
          session,
          where: (t) => t.bookingId.equals(updated.externalId),
          orderBy: (t) => t.createdAt,
          transaction: tx,
        );
        return (booking: updated, events: events);
      });

      return jsonSuccess({
        'booking': DtoSerializers.rideBooking(
          result.booking,
          events: result.events,
        ),
      });
    });
  }
}
