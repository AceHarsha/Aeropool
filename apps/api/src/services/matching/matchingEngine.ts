import {
  DESTINATION_ZONES,
  DEFAULT_VEHICLE,
  LUGGAGE_UNITS,
  RULES,
  Gender,
  GenderPreference,
  LuggageSize,
  VerificationStatus,
  PoolMatchResult,
  PublicUserSummary,
} from '@aeropool/shared';

export interface CandidateUser {
  id: string;
  displayName: string;
  rating: number;
  ratingIsSimulated: boolean;
  verificationMethod: any;
  verificationStatus: VerificationStatus;
  verificationIsSimulated: boolean;
  gender: Gender;
  genderPreference: GenderPreference;
  luggageSize: LuggageSize;
  luggageUnits: number;
  destinationZoneId: string;
  flightId: string;
  flightNumber: string;
  arrivalAirportCode: string;
  estimatedArrivalAt: Date;
  pickupReadyAt: Date;
}

export interface CandidatePool {
  id: string;
  poolCode: string;
  airportCode: string;
  destinationZoneId: string;
  destinationZoneName: string;
  status: string;
  maxPassengers: number;
  luggageCapacityUnits: number;
  currentPassengers: number;
  estimatedPickupAt: Date;
  baseSoloFarePaise: number;
  members: Array<{
    id: string;
    userId: string;
    membershipStatus: string;
    user: CandidateUser;
    flight: {
      flightNumber: string;
      estimatedArrivalAt: Date;
      pickupReadyAt: Date;
    };
  }>;
}

export interface CompatibilityEvaluation {
  isEligible: boolean;
  rejectionReason?: string;
  score: number;
  breakdown: {
    arrivalScore: number;
    destinationScore: number;
    luggageScore: number;
    pickupScore: number;
    verificationScore: number;
  };
  reasons: string[];
}

export class MatchingEngine {
  /**
   * Evaluates hard constraints between user and candidate pool.
   */
  static evaluateHardConstraints(
    user: CandidateUser,
    pool: CandidatePool
  ): { eligible: boolean; reason?: string } {
    // 1. Same arrival airport
    if (user.arrivalAirportCode !== pool.airportCode) {
      return { eligible: false, reason: 'Different arrival airport' };
    }

    // 2. User verification status
    if (user.verificationStatus !== 'VERIFIED') {
      return { eligible: false, reason: 'Traveller verification required' };
    }

    // 3. User already in pool
    const activeMemberIds = pool.members
      .filter((m) => m.membershipStatus === 'RESERVED' || m.membershipStatus === 'CONFIRMED')
      .map((m) => m.userId);
    if (activeMemberIds.includes(user.id)) {
      return { eligible: false, reason: 'Already a member of this pool' };
    }

    // 4. Pool open status
    if (pool.status === 'CANCELLED' || pool.status === 'EXPIRED') {
      return { eligible: false, reason: 'Pool is not active' };
    }

    // 5. Available passenger seat
    if (activeMemberIds.length >= pool.maxPassengers) {
      return { eligible: false, reason: 'Pool is full' };
    }

    // 6. Arrival time window: absolute landing-time difference <= 30 minutes
    // Compare with the pool's arrival times (average or first member)
    const memberArrivals = pool.members
      .filter((m) => m.membershipStatus === 'RESERVED' || m.membershipStatus === 'CONFIRMED')
      .map((m) => m.flight.estimatedArrivalAt.getTime());

    if (memberArrivals.length > 0) {
      const avgMemberArrival = memberArrivals.reduce((a, b) => a + b, 0) / memberArrivals.length;
      const diffMinutes = Math.abs(user.estimatedArrivalAt.getTime() - avgMemberArrival) / (60 * 1000);
      if (diffMinutes > RULES.ARRIVAL_MATCHING_WINDOW_MINUTES) {
        return {
          eligible: false,
          reason: `Arrival time difference (${Math.round(diffMinutes)}m) exceeds 30-minute window`,
        };
      }
    }

    // 7. Destination zone compatibility
    const zoneConfig = DESTINATION_ZONES.find((z) => z.zone_id === pool.destinationZoneId);
    const isSameZone = user.destinationZoneId === pool.destinationZoneId;
    const isCompatibleZone = zoneConfig?.compatible_zone_ids.includes(user.destinationZoneId);

    if (!isSameZone && !isCompatibleZone) {
      return { eligible: false, reason: 'Destination zone is incompatible' };
    }

    // 8. Luggage capacity
    const currentLuggageUnits = pool.members
      .filter((m) => m.membershipStatus === 'RESERVED' || m.membershipStatus === 'CONFIRMED')
      .reduce((sum, m) => sum + (LUGGAGE_UNITS[m.user.luggageSize] || 2), 0);

    const userLuggageUnits = LUGGAGE_UNITS[user.luggageSize] || 2;
    if (currentLuggageUnits + userLuggageUnits > pool.luggageCapacityUnits) {
      return { eligible: false, reason: 'Luggage exceeds vehicle capacity' };
    }

    // 9. Reciprocal gender preferences
    const activeMembers = pool.members
      .filter((m) => m.membershipStatus === 'RESERVED' || m.membershipStatus === 'CONFIRMED')
      .map((m) => m.user);

    for (const member of activeMembers) {
      // Check user preference against member
      if (user.genderPreference === 'WOMEN_ONLY' && member.gender !== 'WOMAN') {
        return { eligible: false, reason: 'Gender preference conflict (requires women-only)' };
      }
      if (user.genderPreference === 'SAME_GENDER' && user.gender !== member.gender) {
        return { eligible: false, reason: 'Gender preference conflict (requires same gender)' };
      }

      // Check member preference against user
      if (member.genderPreference === 'WOMEN_ONLY' && user.gender !== 'WOMAN') {
        return { eligible: false, reason: 'Pool member requires women-only' };
      }
      if (member.genderPreference === 'SAME_GENDER' && member.gender !== user.gender) {
        return { eligible: false, reason: 'Pool member requires same gender' };
      }
    }

    return { eligible: true };
  }

  /**
   * Calculates compatibility score (0-100) based on weighted factors.
   */
  static calculateCompatibilityScore(
    user: CandidateUser,
    pool: CandidatePool
  ): CompatibilityEvaluation {
    const hardCheck = this.evaluateHardConstraints(user, pool);
    if (!hardCheck.eligible) {
      return {
        isEligible: false,
        rejectionReason: hardCheck.reason,
        score: 0,
        breakdown: {
          arrivalScore: 0,
          destinationScore: 0,
          luggageScore: 0,
          pickupScore: 0,
          verificationScore: 0,
        },
        reasons: [],
      };
    }

    const activeMembers = pool.members.filter(
      (m) => m.membershipStatus === 'RESERVED' || m.membershipStatus === 'CONFIRMED'
    );

    // 1. Arrival score (max 30)
    let arrivalDiffMinutes = 0;
    if (activeMembers.length > 0) {
      const avgArrival =
        activeMembers.reduce((sum, m) => sum + m.flight.estimatedArrivalAt.getTime(), 0) /
        activeMembers.length;
      arrivalDiffMinutes = Math.abs(user.estimatedArrivalAt.getTime() - avgArrival) / (60 * 1000);
    }
    const arrivalScore = Math.max(
      0,
      30 * (1 - arrivalDiffMinutes / RULES.ARRIVAL_MATCHING_WINDOW_MINUTES)
    );

    // 2. Destination score (max 30)
    const isSameZone = user.destinationZoneId === pool.destinationZoneId;
    const destinationScore = isSameZone ? 30 : 22;

    // 3. Luggage score (max 20)
    const currentLuggage = activeMembers.reduce(
      (sum, m) => sum + (LUGGAGE_UNITS[m.user.luggageSize] || 2),
      0
    );
    const userLuggage = LUGGAGE_UNITS[user.luggageSize] || 2;
    const remainingAfterUser = pool.luggageCapacityUnits - (currentLuggage + userLuggage);
    const luggageScore = remainingAfterUser >= 1 ? 20 : 12;

    // 4. Pickup readiness alignment (max 10)
    let pickupDiffMinutes = 0;
    if (activeMembers.length > 0) {
      const avgPickup =
        activeMembers.reduce((sum, m) => sum + m.flight.pickupReadyAt.getTime(), 0) /
        activeMembers.length;
      pickupDiffMinutes = Math.abs(user.pickupReadyAt.getTime() - avgPickup) / (60 * 1000);
    }
    const pickupScore = Math.max(0, 10 * (1 - Math.min(pickupDiffMinutes, 30) / 30));

    // 5. Verification quality (max 10)
    const allMembersVerified = activeMembers.every((m) => m.user.verificationStatus === 'VERIFIED');
    const verificationScore = user.verificationStatus === 'VERIFIED' && allMembersVerified ? 10 : 0;

    const totalScore = Math.round(
      arrivalScore + destinationScore + luggageScore + pickupScore + verificationScore
    );

    const reasons: string[] = [];
    if (isSameZone) reasons.push('Exact destination match');
    else reasons.push('Compatible destination route');

    if (arrivalDiffMinutes <= 15) reasons.push(`Close landing times (within ${Math.round(arrivalDiffMinutes)} min)`);
    else reasons.push(`Compatible landing window (${Math.round(arrivalDiffMinutes)} min diff)`);

    if (luggageScore === 20) reasons.push('Luggage fits comfortably with spare capacity');
    else reasons.push('Luggage fits standard sedan capacity');

    if (allMembersVerified) reasons.push('All co-travellers identity-verified');

    return {
      isEligible: totalScore >= RULES.MIN_COMPATIBILITY_SCORE,
      score: totalScore,
      breakdown: {
        arrivalScore: Math.round(arrivalScore),
        destinationScore,
        luggageScore,
        pickupScore: Math.round(pickupScore),
        verificationScore,
      },
      reasons,
    };
  }

  /**
   * Filters and ranks candidate pools for a user.
   */
  static rankPoolsForUser(
    user: CandidateUser,
    pools: CandidatePool[],
    fareCalculator: (baseSoloFareInr: number, count: number) => { individualFarePaise: number }
  ): PoolMatchResult[] {
    const results: Array<PoolMatchResult & { pickupDiff: number }> = [];

    for (const pool of pools) {
      const evalResult = this.calculateCompatibilityScore(user, pool);
      if (!evalResult.isEligible) continue;

      const activeMembers = pool.members.filter(
        (m) => m.membershipStatus === 'RESERVED' || m.membershipStatus === 'CONFIRMED'
      );
      const newPassengerCount = activeMembers.length + 1;
      const baseSoloInr = pool.baseSoloFarePaise / 100;
      const fareInfo = fareCalculator(baseSoloInr, newPassengerCount);

      const avgPickup =
        activeMembers.length > 0
          ? activeMembers.reduce((sum, m) => sum + m.flight.pickupReadyAt.getTime(), 0) /
            activeMembers.length
          : pool.estimatedPickupAt.getTime();

      const pickupDiff = Math.abs(user.pickupReadyAt.getTime() - avgPickup);

      const membersPreview: PublicUserSummary[] = activeMembers.map((m) => ({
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
        membershipStatus: m.membershipStatus as any,
        joinedAt: new Date().toISOString(),
        flightNumber: m.flight.flightNumber,
        estimatedArrivalAt: m.flight.estimatedArrivalAt.toISOString(),
      }));

      const avgRating =
        activeMembers.length > 0
          ? Number(
              (
                activeMembers.reduce((sum, m) => sum + m.user.rating, 0) / activeMembers.length
              ).toFixed(1)
            )
          : 5.0;

      results.push({
        pool_id: pool.id,
        pool_code: pool.poolCode,
        compatibility_score: evalResult.score,
        member_count: activeMembers.length,
        available_seats: pool.maxPassengers - activeMembers.length,
        estimated_fare_paise: fareInfo.individualFarePaise,
        pickup_ready_at: new Date(Math.max(user.pickupReadyAt.getTime(), avgPickup)).toISOString(),
        trust_summary: {
          verified_members_count: activeMembers.filter(
            (m) => m.user.verificationStatus === 'VERIFIED'
          ).length,
          average_rating: avgRating,
          gender_compatibility: true,
          luggage_fit: true,
        },
        match_reasons: evalResult.reasons,
        members_preview: membersPreview,
        pickupDiff,
      });
    }

    // Ranking:
    // 1. Highest compatibility score
    // 2. Lowest estimated fare
    // 3. Smallest pickup ready diff
    // 4. Stable pool ID tie breaker
    results.sort((a, b) => {
      if (b.compatibility_score !== a.compatibility_score) {
        return b.compatibility_score - a.compatibility_score;
      }
      if (a.estimated_fare_paise !== b.estimated_fare_paise) {
        return a.estimated_fare_paise - b.estimated_fare_paise;
      }
      if (a.pickupDiff !== b.pickupDiff) {
        return a.pickupDiff - b.pickupDiff;
      }
      return a.pool_id.localeCompare(b.pool_id);
    });

    return results.map(({ pickupDiff, ...rest }) => rest);
  }
}
