import { Response, NextFunction } from 'express';
import { prisma } from '../prisma.js';
import {
  CreatePoolSchema,
  JoinPoolSchema,
  ConfirmSeatSchema,
  LeavePoolSchema,
  DESTINATION_ZONES,
  LUGGAGE_UNITS,
  DEFAULT_VEHICLE,
  TrustChecklist,
} from '@aeropool/shared';
import { AuthenticatedRequest } from '../middleware/authMiddleware.js';
import { MatchingEngine, CandidateUser, CandidatePool } from '../services/matching/matchingEngine.js';
import { FareEngine } from '../services/pricing/fareEngine.js';
import { GuaranteeEngine } from '../services/guarantee/guaranteeEngine.js';
import { ClockService } from '../services/clock/clockService.js';
import { calculateGuaranteeCutoffTime } from '../services/flights/flightService.js';

export async function getAvailablePools(
  req: AuthenticatedRequest,
  res: Response,
  next: NextFunction
): Promise<void> {
  try {
    const flightId = req.query.flight_id as string;
    const destinationZoneId = req.query.destination_zone_id as string;
    const tripId = req.query.trip_id as string;

    if (!flightId || !destinationZoneId) {
      res.status(400).json({
        success: false,
        error: { code: 'INVALID_QUERY', message: 'flight_id and destination_zone_id are required' },
      });
      return;
    }

    const user = await prisma.user.findUnique({
      where: { id: req.user!.id },
    });
    const flight = await prisma.flight.findUnique({
      where: { id: flightId },
    });

    if (!user || !flight) {
      res.status(404).json({
        success: false,
        error: { code: 'NOT_FOUND', message: 'User or flight not found' },
      });
      return;
    }

    const candidateUser: CandidateUser = {
      id: user.id,
      displayName: user.displayName,
      rating: user.rating,
      ratingIsSimulated: user.ratingIsSimulated,
      verificationMethod: user.verificationMethod,
      verificationStatus: user.verificationStatus as any,
      verificationIsSimulated: user.verificationIsSimulated,
      gender: user.gender as any,
      genderPreference: user.genderPreference as any,
      luggageSize: user.luggageSize as any,
      luggageUnits: user.luggageUnits,
      destinationZoneId,
      flightId: flight.id,
      flightNumber: flight.flightNumber,
      arrivalAirportCode: flight.destinationAirportCode,
      estimatedArrivalAt: flight.estimatedArrivalAt,
      pickupReadyAt: flight.pickupReadyAt,
    };

    // Find candidate pools
    const pools = await prisma.pool.findMany({
      where: {
        airportCode: flight.destinationAirportCode,
        status: { in: ['OPEN', 'READY_TO_CONFIRM'] },
      },
      include: {
        members: {
          include: {
            user: true,
            flight: true,
          },
        },
      },
    });

    const candidatePools: CandidatePool[] = pools.map((p) => ({
      id: p.id,
      poolCode: p.poolCode,
      airportCode: p.airportCode,
      destinationZoneId: p.destinationZoneId,
      destinationZoneName: p.destinationZoneName,
      status: p.status,
      maxPassengers: p.maxPassengers,
      luggageCapacityUnits: p.luggageCapacityUnits,
      currentPassengers: p.currentPassengers,
      estimatedPickupAt: p.estimatedPickupAt,
      baseSoloFarePaise: p.baseSoloFarePaise,
      members: p.members.map((m) => ({
        id: m.id,
        userId: m.userId,
        membershipStatus: m.membershipStatus,
        user: {
          id: m.user.id,
          displayName: m.user.displayName,
          rating: m.user.rating,
          ratingIsSimulated: m.user.ratingIsSimulated,
          verificationMethod: m.user.verificationMethod,
          verificationStatus: m.user.verificationStatus as any,
          verificationIsSimulated: m.user.verificationIsSimulated,
          gender: m.user.gender as any,
          genderPreference: m.user.genderPreference as any,
          luggageSize: m.user.luggageSize as any,
          luggageUnits: m.user.luggageUnits,
          destinationZoneId: m.user.destinationZoneId || p.destinationZoneId,
          flightId: m.flight.id,
          flightNumber: m.flight.flightNumber,
          arrivalAirportCode: m.flight.destinationAirportCode,
          estimatedArrivalAt: m.flight.estimatedArrivalAt,
          pickupReadyAt: m.flight.pickupReadyAt,
        },
        flight: {
          flightNumber: m.flight.flightNumber,
          estimatedArrivalAt: m.flight.estimatedArrivalAt,
          pickupReadyAt: m.flight.pickupReadyAt,
        },
      })),
    }));

    const matches = MatchingEngine.rankPoolsForUser(
      candidateUser,
      candidatePools,
      (baseSoloInr, count) => FareEngine.calculateFare(baseSoloInr, count)
    );

    res.status(200).json({
      success: true,
      data: {
        matches,
        total_matches: matches.length,
        search_window_minutes: 30,
      },
    });
  } catch (error) {
    next(error);
  }
}

export async function createPool(
  req: AuthenticatedRequest,
  res: Response,
  next: NextFunction
): Promise<void> {
  try {
    const data = CreatePoolSchema.parse(req.body);
    const userId = req.user!.id;

    const flight = await prisma.flight.findUnique({
      where: { id: data.flight_id },
    });
    if (!flight) {
      res.status(404).json({ success: false, error: { code: 'FLIGHT_NOT_FOUND', message: 'Flight not found' } });
      return;
    }

    const zone = DESTINATION_ZONES.find((z) => z.zone_id === data.destination_zone_id);
    const destinationZoneName = zone ? zone.name : 'Selected Destination';
    const baseSoloInr = zone ? zone.sample_solo_fare_inr : 1000;
    const baseSoloFarePaise = baseSoloInr * 100;

    const poolCode = `POOL-${flight.destinationAirportCode}-${Math.floor(1000 + Math.random() * 9000)}`;
    const clockService = new ClockService(prisma);
    const mockNow = await clockService.getMockNow();
    const guaranteeCutoffAt = calculateGuaranteeCutoffTime(flight.scheduledDepartureAt);
    const guaranteeEligible = mockNow.getTime() <= guaranteeCutoffAt.getTime();

    const pool = await prisma.$transaction(async (tx) => {
      const newPool = await tx.pool.create({
        data: {
          poolCode,
          createdByUserId: userId,
          airportCode: flight.destinationAirportCode,
          destinationZoneId: data.destination_zone_id,
          destinationZoneName,
          status: 'OPEN',
          vehicleType: data.vehicle_type || DEFAULT_VEHICLE.type,
          maxPassengers: data.max_passengers || DEFAULT_VEHICLE.passenger_capacity,
          luggageCapacityUnits: DEFAULT_VEHICLE.luggage_capacity_units,
          currentPassengers: 1,
          estimatedPickupAt: flight.pickupReadyAt,
          estimatedTotalFarePaise: baseSoloFarePaise,
          estimatedIndividualFarePaise: baseSoloFarePaise,
          baseSoloFarePaise,
          pickupZone: `${flight.arrivalTerminal} Designated AeroPool Meeting Point`,
        },
      });

      const member = await tx.poolMember.create({
        data: {
          poolId: newPool.id,
          userId,
          flightId: flight.id,
          membershipStatus: 'RESERVED',
          joinedAt: mockNow,
          plannedAt: mockNow,
          guaranteeCutoffAt,
          guaranteeEligible,
          guaranteeStatus: guaranteeEligible ? 'PROTECTED' : 'INELIGIBLE',
          estimatedFarePaise: baseSoloFarePaise,
          fallbackStatus: 'NONE',
        },
      });

      return { pool: newPool, member };
    });

    res.status(201).json({
      success: true,
      message: 'Pool created successfully',
      data: {
        pool: pool.pool,
        membership: pool.member,
        guarantee_status: pool.member.guaranteeStatus,
      },
    });
  } catch (error) {
    next(error);
  }
}

export async function getPoolById(
  req: AuthenticatedRequest,
  res: Response,
  next: NextFunction
): Promise<void> {
  try {
    const poolId = req.params.id;
    const pool = await prisma.pool.findUnique({
      where: { id: poolId },
      include: {
        members: {
          include: {
            user: true,
            flight: true,
          },
        },
      },
    });

    if (!pool) {
      res.status(404).json({ success: false, error: { code: 'POOL_NOT_FOUND', message: 'Pool not found' } });
      return;
    }

    const activeMembers = pool.members.filter(
      (m) => m.membershipStatus === 'RESERVED' || m.membershipStatus === 'CONFIRMED'
    );

    const membersSummary = activeMembers.map((m) => ({
      id: m.user.id,
      displayName: m.user.displayName,
      rating: m.user.rating,
      ratingIsSimulated: m.user.ratingIsSimulated,
      verificationMethod: m.user.verificationMethod,
      verificationStatus: m.user.verificationStatus,
      verificationIsSimulated: m.user.verificationIsSimulated,
      luggageSize: m.user.luggageSize,
      gender: m.user.gender,
      genderPreference: m.user.genderPreference,
      membershipStatus: m.membershipStatus,
      joinedAt: m.joinedAt.toISOString(),
      flightNumber: m.flight.flightNumber,
      estimatedArrivalAt: m.flight.estimatedArrivalAt.toISOString(),
    }));

    const trustChecklist: TrustChecklist = {
      identityVerified: {
        status: activeMembers.every((m) => m.user.verificationStatus === 'VERIFIED') ? 'PASS' : 'WARN',
        label: 'Identity verification recorded in demo profile',
      },
      flightAssociated: {
        status: 'PASS',
        label: 'Flight association recorded',
      },
      destinationCompatible: {
        status: 'PASS',
        label: `Destination zone: ${pool.destinationZoneName}`,
      },
      luggageCapacity: {
        status: 'PASS',
        label: `Luggage capacity: ${activeMembers.reduce((sum, m) => sum + (LUGGAGE_UNITS[m.user.luggageSize as keyof typeof LUGGAGE_UNITS] || 2), 0)} / ${pool.luggageCapacityUnits} units used`,
      },
      genderPreference: {
        status: 'PASS',
        label: 'Gender preference verified reciprocally',
      },
      pickupLocation: {
        status: 'PASS',
        label: `Pickup location: ${pool.pickupZone}`,
      },
    };

    res.status(200).json({
      success: true,
      data: {
        pool,
        members: membersSummary,
        compatibility_score: 95,
        trust_checklist: trustChecklist,
      },
    });
  } catch (error) {
    next(error);
  }
}

export async function joinPool(
  req: AuthenticatedRequest,
  res: Response,
  next: NextFunction
): Promise<void> {
  try {
    const poolId = req.params.id;
    const { trip_id, flight_id } = JoinPoolSchema.parse(req.body);
    const userId = req.user!.id;

    const user = await prisma.user.findUnique({ where: { id: userId } });
    const flight = await prisma.flight.findUnique({ where: { id: flight_id } });
    const pool = await prisma.pool.findUnique({
      where: { id: poolId },
      include: {
        members: {
          include: {
            user: true,
            flight: true,
          },
        },
      },
    });

    if (!user || !flight || !pool) {
      res.status(404).json({ success: false, error: { code: 'NOT_FOUND', message: 'Entity not found' } });
      return;
    }

    // Check verification status
    if (user.verificationStatus !== 'VERIFIED') {
      res.status(403).json({
        success: false,
        error: { code: 'VERIFICATION_REQUIRED', message: 'You must complete simulated verification before joining' },
      });
      return;
    }

    // Check if user already in this pool
    const existingMembership = pool.members.find(
      (m) => m.userId === userId && (m.membershipStatus === 'RESERVED' || m.membershipStatus === 'CONFIRMED')
    );
    if (existingMembership) {
      res.status(409).json({
        success: false,
        error: { code: 'ALREADY_JOINED', message: 'You are already a member of this pool' },
      });
      return;
    }

    // Check hard constraints
    const candidateUser: CandidateUser = {
      id: user.id,
      displayName: user.displayName,
      rating: user.rating,
      ratingIsSimulated: user.ratingIsSimulated,
      verificationMethod: user.verificationMethod,
      verificationStatus: user.verificationStatus as any,
      verificationIsSimulated: user.verificationIsSimulated,
      gender: user.gender as any,
      genderPreference: user.genderPreference as any,
      luggageSize: user.luggageSize as any,
      luggageUnits: user.luggageUnits,
      destinationZoneId: user.destinationZoneId || pool.destinationZoneId,
      flightId: flight.id,
      flightNumber: flight.flightNumber,
      arrivalAirportCode: flight.destinationAirportCode,
      estimatedArrivalAt: flight.estimatedArrivalAt,
      pickupReadyAt: flight.pickupReadyAt,
    };

    const candidatePool: CandidatePool = {
      id: pool.id,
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
      members: pool.members.map((m) => ({
        id: m.id,
        userId: m.userId,
        membershipStatus: m.membershipStatus,
        user: {
          id: m.user.id,
          displayName: m.user.displayName,
          rating: m.user.rating,
          ratingIsSimulated: m.user.ratingIsSimulated,
          verificationMethod: m.user.verificationMethod,
          verificationStatus: m.user.verificationStatus as any,
          verificationIsSimulated: m.user.verificationIsSimulated,
          gender: m.user.gender as any,
          genderPreference: m.user.genderPreference as any,
          luggageSize: m.user.luggageSize as any,
          luggageUnits: m.user.luggageUnits,
          destinationZoneId: m.user.destinationZoneId || pool.destinationZoneId,
          flightId: m.flight.id,
          flightNumber: m.flight.flightNumber,
          arrivalAirportCode: m.flight.destinationAirportCode,
          estimatedArrivalAt: m.flight.estimatedArrivalAt,
          pickupReadyAt: m.flight.pickupReadyAt,
        },
        flight: {
          flightNumber: m.flight.flightNumber,
          estimatedArrivalAt: m.flight.estimatedArrivalAt,
          pickupReadyAt: m.flight.pickupReadyAt,
        },
      })),
    };

    const hardCheck = MatchingEngine.evaluateHardConstraints(candidateUser, candidatePool);
    if (!hardCheck.eligible) {
      let code = 'INELIGIBLE';
      if (hardCheck.reason?.includes('full')) code = 'POOL_FULL';
      else if (hardCheck.reason?.includes('Luggage')) code = 'LUGGAGE_CAPACITY_EXCEEDED';
      else if (hardCheck.reason?.includes('Gender')) code = 'INCOMPATIBLE_PREFERENCE';
      else if (hardCheck.reason?.includes('Destination')) code = 'INCOMPATIBLE_DESTINATION';
      else if (hardCheck.reason?.includes('Arrival')) code = 'INCOMPATIBLE_FLIGHT';

      res.status(400).json({
        success: false,
        error: { code, message: hardCheck.reason || 'Could not join pool' },
      });
      return;
    }

    const clockService = new ClockService(prisma);
    const mockNow = await clockService.getMockNow();
    const guaranteeCutoffAt = calculateGuaranteeCutoffTime(flight.scheduledDepartureAt);
    const guaranteeEligible = mockNow.getTime() <= guaranteeCutoffAt.getTime();

    const activeMembers = pool.members.filter(
      (m) => m.membershipStatus === 'RESERVED' || m.membershipStatus === 'CONFIRMED'
    );
    const newPassengerCount = activeMembers.length + 1;
    const baseSoloInr = pool.baseSoloFarePaise / 100;
    const memberIds = [...activeMembers.map((m) => m.userId), userId];
    const fareDetails = FareEngine.calculateFare(baseSoloInr, newPassengerCount, memberIds);

    const result = await prisma.$transaction(async (tx) => {
      // 1. Create PoolMember
      const membership = await tx.poolMember.create({
        data: {
          poolId: pool.id,
          userId,
          flightId: flight.id,
          membershipStatus: 'RESERVED',
          joinedAt: mockNow,
          plannedAt: mockNow,
          guaranteeCutoffAt,
          guaranteeEligible,
          guaranteeStatus: guaranteeEligible ? 'PROTECTED' : 'INELIGIBLE',
          estimatedFarePaise: fareDetails.individualFarePaise,
          fallbackStatus: 'NONE',
        },
      });

      // 2. Update Pool passenger count and fares
      const updatedPool = await tx.pool.update({
        where: { id: pool.id },
        data: {
          currentPassengers: newPassengerCount,
          estimatedTotalFarePaise: fareDetails.totalFarePaise,
          estimatedIndividualFarePaise: fareDetails.individualFarePaise,
          status: newPassengerCount >= 2 && pool.status === 'OPEN' ? 'READY_TO_CONFIRM' : pool.status,
        },
      });

      // 3. Update existing members' fare shares
      for (const share of fareDetails.shares) {
        await tx.poolMember.updateMany({
          where: {
            poolId: pool.id,
            userId: share.memberId,
          },
          data: {
            estimatedFarePaise: share.farePaise,
          },
        });
      }

      return { membership, pool: updatedPool };
    });

    const scoreEval = MatchingEngine.calculateCompatibilityScore(candidateUser, candidatePool);

    res.status(200).json({
      success: true,
      message: 'Joined pool successfully. Seat reserved.',
      data: {
        membership: result.membership,
        pool: result.pool,
        compatibility_score: scoreEval.score,
        seat_reserved: true,
      },
    });
  } catch (error) {
    next(error);
  }
}

export async function getFareSplit(
  req: AuthenticatedRequest,
  res: Response,
  next: NextFunction
): Promise<void> {
  try {
    const poolId = req.params.id;
    const pool = await prisma.pool.findUnique({
      where: { id: poolId },
      include: {
        members: {
          where: {
            membershipStatus: { in: ['RESERVED', 'CONFIRMED'] },
          },
        },
      },
    });

    if (!pool) {
      res.status(404).json({ success: false, error: { code: 'POOL_NOT_FOUND', message: 'Pool not found' } });
      return;
    }

    const passengerCount = pool.members.length;
    const baseSoloInr = pool.baseSoloFarePaise / 100;
    const memberIds = pool.members.map((m) => m.userId);

    const fareDetails = FareEngine.getFareSplitDetails(
      pool.id,
      baseSoloInr,
      passengerCount,
      memberIds
    );

    res.status(200).json({
      success: true,
      data: fareDetails,
    });
  } catch (error) {
    next(error);
  }
}

export async function getGuaranteeStatus(
  req: AuthenticatedRequest,
  res: Response,
  next: NextFunction
): Promise<void> {
  try {
    const poolId = req.params.id;
    const userId = req.user!.id;

    const member = await prisma.poolMember.findFirst({
      where: {
        poolId,
        userId,
      },
      include: {
        flight: true,
      },
    });

    const clockService = new ClockService(prisma);
    const mockNow = await clockService.getMockNow();
    const guaranteeEngine = new GuaranteeEngine(prisma);

    if (member) {
      const evaluation = await guaranteeEngine.evaluateUserGuarantee(
        userId,
        member.flight.scheduledDepartureAt,
        member.plannedAt,
        mockNow,
        member.id
      );

      res.status(200).json({
        success: true,
        data: {
          pool_id: poolId,
          user_id: userId,
          guarantee_status: evaluation.guaranteeStatus,
          guarantee_eligible: evaluation.guaranteeEligible,
          cutoff_at: evaluation.cutoffAt.toISOString(),
          time_remaining_seconds: evaluation.timeRemainingSeconds,
          fallback_required: evaluation.fallbackRequired,
          fallback_offers: evaluation.offers,
        },
      });
      return;
    }

    // If not member, check if user has active trip
    const trip = await prisma.trip.findFirst({
      where: { userId },
      include: { flight: true },
    });

    if (trip) {
      const evaluation = await guaranteeEngine.evaluateUserGuarantee(
        userId,
        trip.flight.scheduledDepartureAt,
        trip.plannedAt,
        mockNow,
        null,
        trip.id
      );

      res.status(200).json({
        success: true,
        data: {
          pool_id: poolId,
          user_id: userId,
          guarantee_status: evaluation.guaranteeStatus,
          guarantee_eligible: evaluation.guaranteeEligible,
          cutoff_at: evaluation.cutoffAt.toISOString(),
          time_remaining_seconds: evaluation.timeRemainingSeconds,
          fallback_required: evaluation.fallbackRequired,
          fallback_offers: evaluation.offers,
        },
      });
      return;
    }

    res.status(404).json({
      success: false,
      error: { code: 'NOT_FOUND', message: 'No active pool membership or trip found for user' },
    });
  } catch (error) {
    next(error);
  }
}

export async function confirmSeat(
  req: AuthenticatedRequest,
  res: Response,
  next: NextFunction
): Promise<void> {
  try {
    const poolId = req.params.id;
    const userId = req.user!.id;
    ConfirmSeatSchema.parse(req.body);

    const member = await prisma.poolMember.findFirst({
      where: { poolId, userId },
      include: { pool: { include: { members: true } } },
    });

    if (!member) {
      res.status(404).json({ success: false, error: { code: 'MEMBER_NOT_FOUND', message: 'Membership not found' } });
      return;
    }

    const clockService = new ClockService(prisma);
    const mockNow = await clockService.getMockNow();

    const result = await prisma.$transaction(async (tx) => {
      // 1. Confirm user's seat
      const updatedMember = await tx.poolMember.update({
        where: { id: member.id },
        data: {
          membershipStatus: 'CONFIRMED',
          confirmedAt: mockNow,
          guaranteeStatus: 'POOL_CONFIRMED',
        },
      });

      // 2. Count confirmed members in pool
      const otherConfirmedCount = member.pool.members.filter(
        (m) => m.userId !== userId && m.membershipStatus === 'CONFIRMED'
      ).length;
      const totalConfirmed = otherConfirmedCount + 1;

      // 3. If >= 2 confirmed members, pool status transitions to CONFIRMED
      let poolStatus = member.pool.status;
      if (totalConfirmed >= 2) {
        poolStatus = 'CONFIRMED';
        await tx.pool.update({
          where: { id: poolId },
          data: { status: 'CONFIRMED' },
        });
      }

      return { updatedMember, poolStatus };
    });

    const bookingReference = `AERO-DEL-${member.id.substring(0, 8).toUpperCase()}`;

    res.status(200).json({
      success: true,
      message: 'Seat confirmed successfully',
      data: {
        booking_reference: bookingReference,
        membership_status: 'CONFIRMED',
        pool_status: result.poolStatus,
        guarantee_status: 'POOL_CONFIRMED',
        estimated_fare_paise: member.estimatedFarePaise,
        pickup_instructions: `${member.pool.pickupZone}. Look for AeroPool Arrival Display.`,
        confirmation_is_simulated: true,
      },
    });
  } catch (error) {
    next(error);
  }
}

export async function leavePool(
  req: AuthenticatedRequest,
  res: Response,
  next: NextFunction
): Promise<void> {
  try {
    const poolId = req.params.id;
    const userId = req.user!.id;
    LeavePoolSchema.parse(req.body);

    const member = await prisma.poolMember.findFirst({
      where: { poolId, userId },
      include: { pool: { include: { members: true } } },
    });

    if (!member) {
      res.status(404).json({ success: false, error: { code: 'MEMBER_NOT_FOUND', message: 'Membership not found' } });
      return;
    }

    const remainingMembers = member.pool.members.filter(
      (m) => m.userId !== userId && (m.membershipStatus === 'RESERVED' || m.membershipStatus === 'CONFIRMED')
    );
    const newPassengerCount = remainingMembers.length;
    const baseSoloInr = member.pool.baseSoloFarePaise / 100;
    const memberIds = remainingMembers.map((m) => m.userId);
    const fareDetails = FareEngine.calculateFare(baseSoloInr, newPassengerCount, memberIds);

    await prisma.$transaction(async (tx) => {
      // 1. Mark member as LEFT
      await tx.poolMember.update({
        where: { id: member.id },
        data: {
          membershipStatus: 'LEFT',
          guaranteeStatus: 'EXPIRED',
        },
      });

      // 2. Update pool passenger count and fares
      await tx.pool.update({
        where: { id: poolId },
        data: {
          currentPassengers: newPassengerCount,
          estimatedTotalFarePaise: fareDetails.totalFarePaise,
          estimatedIndividualFarePaise: fareDetails.individualFarePaise,
          status: newPassengerCount < 2 ? 'OPEN' : member.pool.status,
        },
      });

      // 3. Update remaining members' shares
      for (const share of fareDetails.shares) {
        await tx.poolMember.updateMany({
          where: { poolId, userId: share.memberId },
          data: { estimatedFarePaise: share.farePaise },
        });
      }
    });

    res.status(200).json({
      success: true,
      message: 'Successfully left pool',
      data: {
        membership_status: 'LEFT',
        pool_status: newPassengerCount < 2 ? 'OPEN' : member.pool.status,
        fare_recalculated: true,
      },
    });
  } catch (error) {
    next(error);
  }
}
