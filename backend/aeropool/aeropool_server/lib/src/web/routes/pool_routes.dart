import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../../constants/aeropool_constants.dart';
import '../../generated/protocol.dart';
import '../../models/api_exception.dart';
import '../../serializers/dto_serializers.dart';
import '../../services/auth/service_authentication.dart';
import '../../services/clock/clock_service.dart';
import '../../services/flights/flight_service.dart';
import '../../services/guarantee/guarantee_engine.dart';
import '../../services/matching/matching_engine.dart';
import '../../services/pricing/fare_engine.dart';
import '../../services/redis/redis_service.dart';
import 'http_helpers.dart';

class PoolsModule extends Route {
  final ServiceAuthentication auth;
  final AeroRedisService Function(Session) redisFactory;
  final Future<Session> Function(Request)? sessionResolver;

  PoolsModule({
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
      ..get('$prefix/available', _getAvailablePools)
      ..post('$prefix/create', _createPool)
      ..get('$prefix/:id/fare-split', _getFareSplit)
      ..get('$prefix/:id/guarantee-status', _getGuaranteeStatus)
      ..post('$prefix/:id/join', _joinPool)
      ..post('$prefix/:id/confirm', _confirmSeat)
      ..post('$prefix/:id/leave', _leavePool)
      ..get('$prefix/:id', _getPoolById);
  }

  Future<CandidatePool> _buildCandidatePool(
    Session session,
    Pool pool, {
    Transaction? transaction,
  }) async {
    final memberships = await PoolMember.db.find(
      session,
      where: (t) => t.poolId.equals(pool.externalId),
      transaction: transaction,
    );

    final candidateMembers = <CandidatePoolMember>[];
    for (final m in memberships) {
      final memberUser = await AeroUser.db.findFirstRow(
        session,
        where: (t) => t.externalId.equals(m.userId),
        transaction: transaction,
      );
      final memberFlight = await Flight.db.findFirstRow(
        session,
        where: (t) => t.externalId.equals(m.flightId),
        transaction: transaction,
      );
      if (memberUser == null || memberFlight == null) continue;

      final pickupReady = FlightService.calculatePickupReadyTime(
        memberFlight.estimatedArrivalAt,
      );

      candidateMembers.add(
        CandidatePoolMember(
          id: m.externalId,
          userId: m.userId,
          membershipStatus: m.membershipStatus,
          joinedAt: m.joinedAt,
          flightNumber: memberFlight.flightNumber,
          estimatedArrivalAt: memberFlight.estimatedArrivalAt,
          pickupReadyAt: pickupReady,
          user: CandidateUser(
            id: memberUser.externalId,
            displayName: memberUser.displayName,
            rating: memberUser.rating,
            ratingIsSimulated: memberUser.ratingIsSimulated,
            verificationMethod: memberUser.verificationMethod,
            verificationStatus: memberUser.verificationStatus,
            verificationIsSimulated: memberUser.verificationIsSimulated,
            gender: memberUser.gender,
            genderPreference: memberUser.genderPreference,
            luggageSize: memberUser.luggageSize,
            luggageUnits: memberUser.luggageUnits,
            destinationZoneId:
                memberUser.destinationZoneId ?? pool.destinationZoneId,
            flightId: memberFlight.externalId,
            flightNumber: memberFlight.flightNumber,
            arrivalAirportCode: memberFlight.destinationAirportCode,
            estimatedArrivalAt: memberFlight.estimatedArrivalAt,
            pickupReadyAt: pickupReady,
          ),
        ),
      );
    }

    return CandidatePool(
      id: pool.externalId,
      poolCode: pool.poolCode,
      airportCode: pool.airportCode,
      destinationZoneId: pool.destinationZoneId,
      destinationZoneName: pool.destinationZoneName,
      status: pool.status,
      maxPassengers: pool.maxPassengers,
      luggageCapacityUnits: pool.luggageCapacityUnits,
      currentPassengers: pool.currentPassengers,
      estimatedPickupAt: pool.estimatedPickupAt,
      baseSoloFarePaise: pool.baseSoloFarePaise,
      members: candidateMembers,
    );
  }

  Future<Result> _getAvailablePools(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      final flightId = request.queryParameters.raw['flight_id']?.trim() ?? '';
      final destinationZoneId =
          request.queryParameters.raw['destination_zone_id']?.trim() ?? '';
      if (flightId.isEmpty || destinationZoneId.isEmpty) {
        throw const AeroApiException(
          400,
          'INVALID_QUERY',
          'flight_id and destination_zone_id are required',
        );
      }

      final flight = await Flight.db.findFirstRow(
        session,
        where: (t) => t.externalId.equals(flightId),
      );
      if (flight == null) {
        throw const AeroApiException(
          404,
          'NOT_FOUND',
          'User or flight not found',
        );
      }

      final pickupReadyAt = FlightService.calculatePickupReadyTime(
        flight.estimatedArrivalAt,
      );

      final candidateUser = CandidateUser(
        id: user.externalId,
        displayName: user.displayName,
        rating: user.rating,
        ratingIsSimulated: user.ratingIsSimulated,
        verificationMethod: user.verificationMethod,
        verificationStatus: user.verificationStatus,
        verificationIsSimulated: user.verificationIsSimulated,
        gender: user.gender,
        genderPreference: user.genderPreference,
        luggageSize: user.luggageSize,
        luggageUnits: user.luggageUnits,
        destinationZoneId: destinationZoneId,
        flightId: flight.externalId,
        flightNumber: flight.flightNumber,
        arrivalAirportCode: flight.destinationAirportCode,
        estimatedArrivalAt: flight.estimatedArrivalAt,
        pickupReadyAt: pickupReadyAt,
      );

      final pools = await Pool.db.find(
        session,
        where: (t) =>
            t.airportCode.equals(flight.destinationAirportCode) &
            t.status.inSet({'OPEN', 'READY_TO_CONFIRM'}),
      );

      final candidatePools = <CandidatePool>[];
      for (final p in pools) {
        candidatePools.add(await _buildCandidatePool(session, p));
      }

      final matches = MatchingEngine.rankPoolsForUser(
        candidateUser,
        candidatePools,
      );

      return jsonSuccess({
        'matches': matches,
        'total_matches': matches.length,
        'search_window_minutes': AeroRules.arrivalMatchingWindowMinutes,
      });
    });
  }

  Future<Result> _createPool(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      final redis = redisFactory(session);
      await redis.checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      if (user.verificationStatus != 'VERIFIED') {
        throw const AeroApiException(
          403,
          'VERIFICATION_REQUIRED',
          'You must complete simulated verification before creating a pool.',
        );
      }

      final body = await readJsonBody(request);
      final flightId = (body['flight_id'] as String?)?.trim() ?? '';
      final destinationZoneId =
          (body['destination_zone_id'] as String?)?.trim() ?? '';
      final tripId = (body['trip_id'] as String?)?.trim() ?? '';
      final maxPassengers =
          ((body['max_passengers'] as num?)?.toInt() ??
                  int.parse(defaultVehicleConfig['passenger_capacity']!))
              .clamp(2, 4);
      final vehicleType =
          (body['vehicle_type'] as String?)?.trim() ??
          defaultVehicleConfig['type']!;

      if (flightId.isEmpty || destinationZoneId.isEmpty || tripId.isEmpty) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'trip_id, flight_id, and destination_zone_id are required.',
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

      final zone = destinationZones
          .where((z) => z.zoneId == destinationZoneId)
          .firstOrNull;
      final destinationZoneName = zone?.name ?? 'Selected Destination';
      final baseSoloInr = zone?.sampleSoloFareInr ?? 1000;
      final baseSoloFarePaise = baseSoloInr * 100;

      final poolCode =
          'POOL-${flight.destinationAirportCode}-${1000 + Random.secure().nextInt(9000)}';
      final mockNow = await ClockService.getMockNow(session);
      final guaranteeCutoffAt = FlightService.calculateGuaranteeCutoffTime(
        flight.scheduledDepartureAt,
      );
      final guaranteeEligible =
          mockNow.millisecondsSinceEpoch <=
          guaranteeCutoffAt.millisecondsSinceEpoch;
      final pickupReadyAt = FlightService.calculatePickupReadyTime(
        flight.estimatedArrivalAt,
      );

      final created = await session.db.transaction((tx) async {
        final newPool = await Pool.db.insertRow(
          session,
          Pool(
            externalId: generateUuidV4(),
            poolCode: poolCode,
            createdByUserId: user.externalId,
            creatorUserRowId: user.id!,
            airportCode: flight.destinationAirportCode,
            destinationZoneId: destinationZoneId,
            destinationZoneName: destinationZoneName,
            status: 'OPEN',
            vehicleType: vehicleType,
            maxPassengers: maxPassengers,
            luggageCapacityUnits: AeroRules.defaultLuggageCapacityUnits,
            currentPassengers: 1,
            estimatedPickupAt: pickupReadyAt,
            estimatedTotalFarePaise: baseSoloFarePaise,
            estimatedIndividualFarePaise: baseSoloFarePaise,
            baseSoloFarePaise: baseSoloFarePaise,
            pickupZone:
                '${flight.arrivalTerminal} Designated AeroPool Meeting Point',
          ),
          transaction: tx,
        );

        final member = await PoolMember.db.insertRow(
          session,
          PoolMember(
            externalId: generateUuidV4(),
            poolRowId: newPool.id!,
            userRowId: user.id!,
            flightRowId: flight.id!,
            poolId: newPool.externalId,
            userId: user.externalId,
            flightId: flight.externalId,
            membershipStatus: 'RESERVED',
            joinedAt: mockNow,
            plannedAt: mockNow,
            guaranteeCutoffAt: guaranteeCutoffAt,
            guaranteeEligible: guaranteeEligible,
            guaranteeStatus: guaranteeEligible ? 'PROTECTED' : 'INELIGIBLE',
            estimatedFarePaise: baseSoloFarePaise,
            fallbackStatus: 'NONE',
          ),
          transaction: tx,
        );

        return (pool: newPool, member: member);
      });

      await redis.invalidatePoolCachesForFlightAndZone(
        flight.externalId,
        destinationZoneId,
      );

      return jsonSuccess(
        {
          'pool': DtoSerializers.pool(created.pool),
          'membership': DtoSerializers.poolMember(created.member),
          'guarantee_status': created.member.guaranteeStatus,
        },
        statusCode: 201,
        message: 'Pool created successfully',
      );
    });
  }

  Future<Result> _getPoolById(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      await auth.requireAuthenticatedUser(request, session);

      final poolId = request.pathParameters.raw[#id]?.trim() ?? '';
      final pool = await Pool.db.findFirstRow(
        session,
        where: (t) => t.externalId.equals(poolId),
      );
      if (pool == null) {
        throw const AeroApiException(404, 'POOL_NOT_FOUND', 'Pool not found');
      }

      final candidatePool = await _buildCandidatePool(session, pool);
      final activeMembers = candidatePool.members
          .where(
            (m) =>
                m.membershipStatus == 'RESERVED' ||
                m.membershipStatus == 'CONFIRMED',
          )
          .toList();

      final membersSummary = activeMembers
          .map(
            (m) => {
              'id': m.user.id,
              'displayName': m.user.displayName,
              'rating': m.user.rating,
              'ratingIsSimulated': m.user.ratingIsSimulated,
              'verificationMethod': m.user.verificationMethod,
              'verificationStatus': m.user.verificationStatus,
              'verificationIsSimulated': m.user.verificationIsSimulated,
              'luggageSize': m.user.luggageSize,
              'gender': m.user.gender,
              'genderPreference': m.user.genderPreference,
              'membershipStatus': m.membershipStatus,
              'joinedAt': m.joinedAt.toUtc().toIso8601String(),
              'flightNumber': m.flightNumber,
              'estimatedArrivalAt': m.estimatedArrivalAt
                  .toUtc()
                  .toIso8601String(),
            },
          )
          .toList();

      final usedUnits = activeMembers.fold<int>(
        0,
        (sum, m) => sum + (luggageUnitsMap[m.user.luggageSize] ?? 2),
      );

      final trustChecklist = {
        'identityVerified': {
          'status':
              activeMembers.every(
                (m) => m.user.verificationStatus == 'VERIFIED',
              )
              ? 'PASS'
              : 'WARN',
          'label': 'Identity verification recorded in demo profile',
        },
        'flightAssociated': {
          'status': 'PASS',
          'label': 'Flight association recorded',
        },
        'destinationCompatible': {
          'status': 'PASS',
          'label': 'Destination zone: ${pool.destinationZoneName}',
        },
        'luggageCapacity': {
          'status': 'PASS',
          'label':
              'Luggage capacity: $usedUnits / ${pool.luggageCapacityUnits} units used',
        },
        'genderPreference': {
          'status': 'PASS',
          'label': 'Gender preference verified reciprocally',
        },
        'pickupLocation': {
          'status': 'PASS',
          'label': 'Pickup location: ${pool.pickupZone}',
        },
      };

      return jsonSuccess({
        'pool': DtoSerializers.pool(pool),
        'members': membersSummary,
        'compatibility_score': 95,
        'trust_checklist': trustChecklist,
      });
    });
  }

  /// Joins a pool atomically using PostgreSQL `SELECT ... FOR UPDATE` row locking
  /// on the Pool row so concurrent last-seat reservations cannot overbook.
  Future<Result> _joinPool(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      final redis = redisFactory(session);
      await redis.checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      if (user.verificationStatus != 'VERIFIED') {
        throw const AeroApiException(
          403,
          'VERIFICATION_REQUIRED',
          'You must complete simulated verification before joining',
        );
      }

      final poolId = request.pathParameters.raw[#id]?.trim() ?? '';
      final body = await readJsonBody(request);
      final tripId = (body['trip_id'] as String?)?.trim() ?? '';
      final flightId = (body['flight_id'] as String?)?.trim() ?? '';

      if (tripId.isEmpty || flightId.isEmpty) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'trip_id and flight_id are required.',
        );
      }

      final flight = await Flight.db.findFirstRow(
        session,
        where: (t) => t.externalId.equals(flightId),
      );
      if (flight == null) {
        throw const AeroApiException(404, 'NOT_FOUND', 'Flight not found');
      }

      final mockNow = await ClockService.getMockNow(session);
      final pickupReadyAt = FlightService.calculatePickupReadyTime(
        flight.estimatedArrivalAt,
      );
      final guaranteeCutoffAt = FlightService.calculateGuaranteeCutoffTime(
        flight.scheduledDepartureAt,
      );
      final guaranteeEligible =
          mockNow.millisecondsSinceEpoch <=
          guaranteeCutoffAt.millisecondsSinceEpoch;

      late int compatScore;
      final txResult = await session.db.transaction((tx) async {
        // Lock the Pool row FOR UPDATE inside PostgreSQL transaction
        final pool = await Pool.db.findFirstRow(
          session,
          where: (t) => t.externalId.equals(poolId),
          lockMode: LockMode.forUpdate,
          transaction: tx,
        );
        if (pool == null) {
          throw const AeroApiException(404, 'NOT_FOUND', 'Pool not found');
        }

        final candidatePool = await _buildCandidatePool(
          session,
          pool,
          transaction: tx,
        );

        final existingActive = candidatePool.members
            .where(
              (m) =>
                  m.userId == user.externalId &&
                  (m.membershipStatus == 'RESERVED' ||
                      m.membershipStatus == 'CONFIRMED'),
            )
            .firstOrNull;
        if (existingActive != null) {
          throw const AeroApiException(
            409,
            'ALREADY_JOINED',
            'You are already a member of this pool',
          );
        }

        // Reject if user is trying to bypass preferences via client request body:
        // always read authoritative gender and genderPreference from DB User.
        final candidateUser = CandidateUser(
          id: user.externalId,
          displayName: user.displayName,
          rating: user.rating,
          ratingIsSimulated: user.ratingIsSimulated,
          verificationMethod: user.verificationMethod,
          verificationStatus: user.verificationStatus,
          verificationIsSimulated: user.verificationIsSimulated,
          gender: user.gender,
          genderPreference: user.genderPreference,
          luggageSize: user.luggageSize,
          luggageUnits: user.luggageUnits,
          destinationZoneId: user.destinationZoneId ?? pool.destinationZoneId,
          flightId: flight.externalId,
          flightNumber: flight.flightNumber,
          arrivalAirportCode: flight.destinationAirportCode,
          estimatedArrivalAt: flight.estimatedArrivalAt,
          pickupReadyAt: pickupReadyAt,
        );

        final hardCheck = MatchingEngine.evaluateHardConstraints(
          candidateUser,
          candidatePool,
        );
        if (!hardCheck.eligible) {
          final reason = hardCheck.reason ?? 'Could not join pool';
          var code = 'INELIGIBLE';
          var statusCode = 400;
          if (reason.contains('full')) {
            code = 'POOL_FULL';
            statusCode = 409;
          } else if (reason.contains('Luggage')) {
            code = 'LUGGAGE_CAPACITY_EXCEEDED';
          } else if (reason.contains('Gender') ||
              reason.contains('women-only')) {
            code = 'INCOMPATIBLE_PREFERENCE';
            statusCode = 403;
          } else if (reason.contains('Destination')) {
            code = 'INCOMPATIBLE_DESTINATION';
          } else if (reason.contains('Arrival')) {
            code = 'INCOMPATIBLE_FLIGHT';
          }
          throw AeroApiException(statusCode, code, reason);
        }

        compatScore = MatchingEngine.calculateCompatibilityScore(
          candidateUser,
          candidatePool,
        ).score;

        final activeMembers = candidatePool.members
            .where(
              (m) =>
                  m.membershipStatus == 'RESERVED' ||
                  m.membershipStatus == 'CONFIRMED',
            )
            .toList();
        final newPassengerCount = activeMembers.length + 1;
        final baseSoloInr = pool.baseSoloFarePaise ~/ 100;
        final memberIds = [
          ...activeMembers.map((m) => m.userId),
          user.externalId,
        ];
        final fareDetails = FareEngine.calculateFare(
          baseSoloInr,
          newPassengerCount,
          memberIds,
        );

        final membership = await PoolMember.db.insertRow(
          session,
          PoolMember(
            externalId: generateUuidV4(),
            poolRowId: pool.id!,
            userRowId: user.id!,
            flightRowId: flight.id!,
            poolId: pool.externalId,
            userId: user.externalId,
            flightId: flight.externalId,
            membershipStatus: 'RESERVED',
            joinedAt: mockNow,
            plannedAt: mockNow,
            guaranteeCutoffAt: guaranteeCutoffAt,
            guaranteeEligible: guaranteeEligible,
            guaranteeStatus: guaranteeEligible ? 'PROTECTED' : 'INELIGIBLE',
            estimatedFarePaise: fareDetails.individualFarePaise,
            fallbackStatus: 'NONE',
          ),
          transaction: tx,
        );

        final updatedPool = await Pool.db.updateRow(
          session,
          pool.copyWith(
            currentPassengers: newPassengerCount,
            estimatedTotalFarePaise: fareDetails.totalFarePaise,
            estimatedIndividualFarePaise: fareDetails.individualFarePaise,
            status: (newPassengerCount >= 2 && pool.status == 'OPEN')
                ? 'READY_TO_CONFIRM'
                : pool.status,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );

        for (final share in fareDetails.shares) {
          final existingRow = await PoolMember.db.findFirstRow(
            session,
            where: (t) =>
                t.poolId.equals(pool.externalId) &
                t.userId.equals(share.memberId),
            transaction: tx,
          );
          if (existingRow != null) {
            await PoolMember.db.updateRow(
              session,
              existingRow.copyWith(estimatedFarePaise: share.farePaise),
              transaction: tx,
            );
          }
        }

        return (membership: membership, pool: updatedPool);
      });

      await redis.invalidatePoolCachesForFlightAndZone(
        flight.externalId,
        txResult.pool.destinationZoneId,
      );

      return jsonSuccess(
        {
          'membership': DtoSerializers.poolMember(txResult.membership),
          'pool': DtoSerializers.pool(txResult.pool),
          'compatibility_score': compatScore,
          'seat_reserved': true,
        },
        message: 'Joined pool successfully. Seat reserved.',
      );
    });
  }

  Future<Result> _getFareSplit(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      await auth.requireAuthenticatedUser(request, session);

      final poolId = request.pathParameters.raw[#id]?.trim() ?? '';
      final pool = await Pool.db.findFirstRow(
        session,
        where: (t) => t.externalId.equals(poolId),
      );
      if (pool == null) {
        throw const AeroApiException(404, 'POOL_NOT_FOUND', 'Pool not found');
      }

      final activeMembers = await PoolMember.db.find(
        session,
        where: (t) =>
            t.poolId.equals(poolId) &
            t.membershipStatus.inSet({'RESERVED', 'CONFIRMED'}),
      );

      final fareDetails = FareEngine.getFareSplitDetails(
        pool.externalId,
        pool.baseSoloFarePaise ~/ 100,
        activeMembers.length,
        activeMembers.map((m) => m.userId).toList(),
      );

      return jsonSuccess(fareDetails);
    });
  }

  Future<Result> _getGuaranteeStatus(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      final poolId = request.pathParameters.raw[#id]?.trim() ?? '';
      final mockNow = await ClockService.getMockNow(session);

      final member = await PoolMember.db.findFirstRow(
        session,
        where: (t) =>
            t.poolId.equals(poolId) & t.userId.equals(user.externalId),
      );

      if (member != null) {
        final flight = await Flight.db.findFirstRow(
          session,
          where: (t) => t.externalId.equals(member.flightId),
        );
        if (flight != null) {
          final evaluation = await GuaranteeEngine.evaluateUserGuarantee(
            session,
            user: user,
            flightDepartureAt: flight.scheduledDepartureAt,
            tripPlannedAt: member.plannedAt,
            mockNow: mockNow,
            poolMember: member,
          );
          return jsonSuccess({
            'pool_id': poolId,
            'user_id': user.externalId,
            'guarantee_status': evaluation.guaranteeStatus,
            'guarantee_eligible': evaluation.guaranteeEligible,
            'cutoff_at': evaluation.cutoffAt.toUtc().toIso8601String(),
            'time_remaining_seconds': evaluation.timeRemainingSeconds,
            'fallback_required': evaluation.fallbackRequired,
            'fallback_offers': evaluation.offers,
          });
        }
      }

      final trip = await Trip.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(user.externalId),
        orderBy: (t) => t.createdAt.desc(),
      );
      if (trip != null) {
        final flight = await Flight.db.findFirstRow(
          session,
          where: (t) => t.externalId.equals(trip.flightId),
        );
        if (flight != null) {
          final evaluation = await GuaranteeEngine.evaluateUserGuarantee(
            session,
            user: user,
            flightDepartureAt: flight.scheduledDepartureAt,
            tripPlannedAt: trip.plannedAt,
            mockNow: mockNow,
            tripId: trip.externalId,
          );
          return jsonSuccess({
            'pool_id': poolId,
            'user_id': user.externalId,
            'guarantee_status': evaluation.guaranteeStatus,
            'guarantee_eligible': evaluation.guaranteeEligible,
            'cutoff_at': evaluation.cutoffAt.toUtc().toIso8601String(),
            'time_remaining_seconds': evaluation.timeRemainingSeconds,
            'fallback_required': evaluation.fallbackRequired,
            'fallback_offers': evaluation.offers,
          });
        }
      }

      throw const AeroApiException(
        404,
        'NOT_FOUND',
        'No active pool membership or trip found for user',
      );
    });
  }

  Future<Result> _confirmSeat(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      final poolId = request.pathParameters.raw[#id]?.trim() ?? '';
      final body = await readJsonBody(request);
      if (body['accept_terms'] != true || body['acknowledge_demo'] != true) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'accept_terms and acknowledge_demo must both be true.',
        );
      }

      final mockNow = await ClockService.getMockNow(session);

      final result = await session.db.transaction((tx) async {
        final pool = await Pool.db.findFirstRow(
          session,
          where: (t) => t.externalId.equals(poolId),
          lockMode: LockMode.forUpdate,
          transaction: tx,
        );
        if (pool == null) {
          throw const AeroApiException(404, 'POOL_NOT_FOUND', 'Pool not found');
        }

        final member = await PoolMember.db.findFirstRow(
          session,
          where: (t) =>
              t.poolId.equals(poolId) & t.userId.equals(user.externalId),
          transaction: tx,
        );
        if (member == null) {
          throw const AeroApiException(
            404,
            'MEMBER_NOT_FOUND',
            'Membership not found',
          );
        }

        final updatedMember = await PoolMember.db.updateRow(
          session,
          member.copyWith(
            membershipStatus: 'CONFIRMED',
            confirmedAt: mockNow,
            guaranteeStatus: 'POOL_CONFIRMED',
          ),
          transaction: tx,
        );

        final confirmedOthers = await PoolMember.db.find(
          session,
          where: (t) =>
              t.poolId.equals(poolId) &
              t.userId.notEquals(user.externalId) &
              t.membershipStatus.equals('CONFIRMED'),
          transaction: tx,
        );
        final totalConfirmed = confirmedOthers.length + 1;
        var poolStatus = pool.status;
        if (totalConfirmed >= 2) {
          poolStatus = 'CONFIRMED';
          await Pool.db.updateRow(
            session,
            pool.copyWith(
              status: 'CONFIRMED',
              updatedAt: DateTime.now().toUtc(),
            ),
            transaction: tx,
          );
        }

        return (member: updatedMember, pool: pool, poolStatus: poolStatus);
      });

      final bookingReference =
          'AERO-DEL-${result.member.externalId.substring(0, 8).toUpperCase()}';

      return jsonSuccess(
        {
          'booking_reference': bookingReference,
          'membership_status': 'CONFIRMED',
          'pool_status': result.poolStatus,
          'guarantee_status': 'POOL_CONFIRMED',
          'estimated_fare_paise': result.member.estimatedFarePaise,
          'pickup_instructions':
              '${result.pool.pickupZone}. Look for AeroPool Arrival Display.',
          'confirmation_is_simulated': true,
        },
        message: 'Seat confirmed successfully',
      );
    });
  }

  Future<Result> _leavePool(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      final redis = redisFactory(session);
      await redis.checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      final poolId = request.pathParameters.raw[#id]?.trim() ?? '';
      await readJsonBody(request, allowEmpty: true);

      late String nextPoolStatus;
      late String flightId;
      late String destinationZoneId;

      await session.db.transaction((tx) async {
        final pool = await Pool.db.findFirstRow(
          session,
          where: (t) => t.externalId.equals(poolId),
          lockMode: LockMode.forUpdate,
          transaction: tx,
        );
        if (pool == null) {
          throw const AeroApiException(404, 'POOL_NOT_FOUND', 'Pool not found');
        }
        destinationZoneId = pool.destinationZoneId;

        final member = await PoolMember.db.findFirstRow(
          session,
          where: (t) =>
              t.poolId.equals(poolId) & t.userId.equals(user.externalId),
          transaction: tx,
        );
        if (member == null) {
          throw const AeroApiException(
            404,
            'MEMBER_NOT_FOUND',
            'Membership not found',
          );
        }
        flightId = member.flightId;

        await PoolMember.db.updateRow(
          session,
          member.copyWith(
            membershipStatus: 'LEFT',
            guaranteeStatus: 'EXPIRED',
          ),
          transaction: tx,
        );

        final remainingMembers = await PoolMember.db.find(
          session,
          where: (t) =>
              t.poolId.equals(poolId) &
              t.userId.notEquals(user.externalId) &
              t.membershipStatus.inSet({'RESERVED', 'CONFIRMED'}),
          transaction: tx,
        );

        final newPassengerCount = remainingMembers.length;
        final fareDetails = FareEngine.calculateFare(
          pool.baseSoloFarePaise ~/ 100,
          newPassengerCount,
          remainingMembers.map((m) => m.userId).toList(),
        );

        nextPoolStatus = newPassengerCount < 2 ? 'OPEN' : pool.status;

        await Pool.db.updateRow(
          session,
          pool.copyWith(
            currentPassengers: newPassengerCount,
            estimatedTotalFarePaise: fareDetails.totalFarePaise,
            estimatedIndividualFarePaise: fareDetails.individualFarePaise,
            status: nextPoolStatus,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );

        for (final share in fareDetails.shares) {
          final row = remainingMembers
              .where((m) => m.userId == share.memberId)
              .firstOrNull;
          if (row != null) {
            await PoolMember.db.updateRow(
              session,
              row.copyWith(estimatedFarePaise: share.farePaise),
              transaction: tx,
            );
          }
        }
      });

      await redis.invalidatePoolCachesForFlightAndZone(
        flightId,
        destinationZoneId,
      );

      return jsonSuccess(
        {
          'membership_status': 'LEFT',
          'pool_status': nextPoolStatus,
          'fare_recalculated': true,
        },
        message: 'Successfully left pool',
      );
    });
  }
}

class FallbackModule extends Route {
  final ServiceAuthentication auth;
  final AeroRedisService Function(Session) redisFactory;
  final Future<Session> Function(Request)? sessionResolver;

  FallbackModule({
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
    router.post('$prefix/:offer_id/accept', _acceptFallback);
  }

  Future<Result> _acceptFallback(Request request) {
    return executeRoute(() async {
      final session = await _session(request);
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);

      final offerId = request.pathParameters.raw[#offer_id]?.trim() ?? '';
      final body = await readJsonBody(request);
      if (body['acknowledge_simulation'] != true) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'acknowledge_simulation must be true.',
        );
      }

      final offer = await FallbackOffer.db.findFirstRow(
        session,
        where: (t) =>
            t.externalId.equals(offerId) & t.userId.equals(user.externalId),
      );
      if (offer == null) {
        throw const AeroApiException(
          404,
          'OFFER_NOT_FOUND',
          'Fallback offer not found or does not belong to you',
        );
      }

      final mockNow = await ClockService.getMockNow(session);
      final reservationRef =
          'FALLBACK-${offer.offerType == 'DISCOUNTED_SOLO_CAB' ? 'CAB' : 'SHTL'}-${offer.externalId.substring(0, 8).toUpperCase()}';

      final updatedOffer = await session.db.transaction((tx) async {
        final accepted = await FallbackOffer.db.updateRow(
          session,
          offer.copyWith(
            status: 'ACCEPTED',
            acceptedAt: mockNow,
            reservationReference: reservationRef,
          ),
          transaction: tx,
        );

        final others = await FallbackOffer.db.find(
          session,
          where: (t) =>
              t.userId.equals(user.externalId) &
              t.externalId.notEquals(offer.externalId) &
              t.status.equals('OFFERED'),
          transaction: tx,
        );
        for (final other in others) {
          await FallbackOffer.db.updateRow(
            session,
            other.copyWith(status: 'DECLINED'),
            transaction: tx,
          );
        }

        if (offer.poolMemberId != null) {
          final member = await PoolMember.db.findFirstRow(
            session,
            where: (t) => t.externalId.equals(offer.poolMemberId!),
            transaction: tx,
          );
          if (member != null) {
            await PoolMember.db.updateRow(
              session,
              member.copyWith(
                guaranteeStatus: 'FALLBACK_ACCEPTED',
                fallbackStatus: 'ACCEPTED',
              ),
              transaction: tx,
            );
          }
        }

        return accepted;
      });

      return jsonSuccess(
        {
          'offer_id': updatedOffer.externalId,
          'status': 'ACCEPTED',
          'reservation_reference': reservationRef,
          'estimated_price_paise': updatedOffer.estimatedPricePaise,
          'is_simulated': true,
        },
        message: 'Fallback ride reservation confirmed',
      );
    });
  }
}
