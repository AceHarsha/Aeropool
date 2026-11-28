import { describe, it, expect } from 'vitest';
import { FareEngine } from '../apps/api/src/services/pricing/fareEngine.js';
import { RULES, DESTINATION_ZONES, LUGGAGE_UNITS } from '@aeropool/shared';

import {
  calculatePickupReadyTime as calcPickup,
  calculateGuaranteeCutoffTime as calcCutoff,
} from '../apps/api/src/services/flights/flightService.js';
import {
  MatchingEngine as Matcher,
  CandidateUser,
  CandidatePool,
} from '../apps/api/src/services/matching/matchingEngine.js';

describe('AeroPool Business Rules & Quality Gates', () => {
  describe('F04: FareEngine & Split Pricing', () => {
    it('calculates single-person solo fare correctly (₹1,000)', () => {
      const result = FareEngine.calculateFare(1000, 1, ['u1']);
      expect(result.totalFarePaise).toBe(100000);
      expect(result.individualFarePaise).toBe(100000);
      expect(result.savingsPercent).toBe(0);
    });

    it('calculates two-person shared fare correctly (₹500 each, 50% savings)', () => {
      const result = FareEngine.calculateFare(1000, 2, ['u1', 'u2']);
      expect(result.totalFarePaise).toBe(100000);
      expect(result.individualFarePaise).toBe(50000);
      expect(result.savingsPercent).toBe(50);
      expect(result.shares.reduce((sum, s) => sum + s.farePaise, 0)).toBe(100000);
    });

    it('calculates three-person fare correctly (₹350 each, 65% savings)', () => {
      // 1000 + 50 * (3 - 2) = 1050 INR = 105,000 paise. 105,000 / 3 = 35,000 paise = ₹350.
      const result = FareEngine.calculateFare(1000, 3, ['u1', 'u2', 'u3']);
      expect(result.totalFarePaise).toBe(105000);
      expect(result.individualFarePaise).toBe(35000);
      expect(result.savingsPercent).toBe(65);
      expect(result.shares.reduce((sum, s) => sum + s.farePaise, 0)).toBe(105000);
    });

    it('calculates four-person fare correctly (₹275 each, 72.5% savings)', () => {
      // 1000 + 50 * (4 - 2) = 1100 INR = 110,000 paise. 110,000 / 4 = 27,500 paise = ₹275.
      const result = FareEngine.calculateFare(1000, 4, ['u1', 'u2', 'u3', 'u4']);
      expect(result.totalFarePaise).toBe(110000);
      expect(result.individualFarePaise).toBe(27500);
      expect(result.savingsPercent).toBe(72.5);
      expect(result.shares.reduce((sum, s) => sum + s.farePaise, 0)).toBe(110000);
    });

    it('ensures sum of allocated integer shares equals total fare with no remainder loss', () => {
      // Test odd amounts that produce remainders in paise
      const result = FareEngine.calculateFare(1001, 3, ['a', 'b', 'c']);
      const sumShares = result.shares.reduce((sum, s) => sum + s.farePaise, 0);
      expect(sumShares).toBe(result.totalFarePaise);
    });
  });

  describe('F01: FlightSync & Timing Rules', () => {
    it('adds 25-minute baggage claim buffer to arrival time (15:00 -> 15:25)', () => {
      const arrival = new Date('2026-11-28T15:00:00Z');
      const pickup = calcPickup(arrival);
      expect(pickup.toISOString()).toBe('2026-11-28T15:25:00.000Z');
    });

    it('calculates guarantee cutoff at exactly T-45 before departure (12:00 -> 11:15)', () => {
      const departure = new Date('2026-11-28T12:00:00Z');
      const cutoff = calcCutoff(departure);
      expect(cutoff.toISOString()).toBe('2026-11-28T11:15:00.000Z');
    });

    it('handles cross-midnight flights correctly in UTC and offsets', () => {
      const departure = new Date('2026-11-28T23:30:00Z');
      const arrival = new Date('2026-11-29T02:00:00Z');
      const cutoff = calcCutoff(departure);
      const pickup = calcPickup(arrival);

      expect(cutoff.toISOString()).toBe('2026-11-28T22:45:00.000Z');
      expect(pickup.toISOString()).toBe('2026-11-29T02:25:00.000Z');
    });
  });

  describe('F03 & F06: MatchingEngine & Hard Constraints', () => {
    const mockBaseUser: CandidateUser = {
      id: 'test-user',
      displayName: 'Test User',
      rating: 4.9,
      ratingIsSimulated: true,
      verificationMethod: 'MOCK_LINKEDIN',
      verificationStatus: 'VERIFIED',
      verificationIsSimulated: true,
      gender: 'MAN',
      genderPreference: 'ANY',
      luggageSize: 'MEDIUM',
      luggageUnits: 2,
      destinationZoneId: 'DEL_GUR_CYBER',
      flightId: 'f1',
      flightNumber: 'AP101',
      arrivalAirportCode: 'DEL',
      estimatedArrivalAt: new Date('2026-11-28T15:00:00Z'),
      pickupReadyAt: new Date('2026-11-28T15:25:00Z'),
    };

    const mockBasePool: CandidatePool = {
      id: 'pool-1',
      poolCode: 'POOL-1',
      airportCode: 'DEL',
      destinationZoneId: 'DEL_GUR_CYBER',
      destinationZoneName: 'Gurugram Cyber City',
      status: 'OPEN',
      maxPassengers: 4,
      luggageCapacityUnits: 6,
      currentPassengers: 1,
      estimatedPickupAt: new Date('2026-11-28T15:25:00Z'),
      baseSoloFarePaise: 100000,
      members: [
        {
          id: 'm1',
          userId: 'other-user',
          membershipStatus: 'CONFIRMED',
          user: {
            id: 'other-user',
            displayName: 'Riya',
            rating: 4.8,
            ratingIsSimulated: true,
            verificationMethod: 'MOCK_CORPORATE_EMAIL',
            verificationStatus: 'VERIFIED',
            verificationIsSimulated: true,
            gender: 'WOMAN',
            genderPreference: 'ANY',
            luggageSize: 'SMALL',
            luggageUnits: 1,
            destinationZoneId: 'DEL_GUR_CYBER',
            flightId: 'f2',
            flightNumber: 'AP102',
            arrivalAirportCode: 'DEL',
            estimatedArrivalAt: new Date('2026-11-28T15:10:00Z'),
            pickupReadyAt: new Date('2026-11-28T15:35:00Z'),
          },
          flight: {
            flightNumber: 'AP102',
            estimatedArrivalAt: new Date('2026-11-28T15:10:00Z'),
            pickupReadyAt: new Date('2026-11-28T15:35:00Z'),
          },
        },
      ],
    };

    it('matches when arrival difference is within window (10 minutes diff -> eligible)', () => {
      const check = Matcher.evaluateHardConstraints(mockBaseUser, mockBasePool);
      expect(check.eligible).toBe(true);
    });

    it('matches when arrival difference is exactly at matching boundary (30 minutes -> eligible)', () => {
      const userAt30m: CandidateUser = {
        ...mockBaseUser,
        estimatedArrivalAt: new Date('2026-11-28T15:40:00Z'), // 30 mins after 15:10
      };
      const check = Matcher.evaluateHardConstraints(userAt30m, mockBasePool);
      expect(check.eligible).toBe(true);
    });

    it('rejects when arrival difference is outside matching window (31 minutes -> rejected)', () => {
      const userAt31m: CandidateUser = {
        ...mockBaseUser,
        estimatedArrivalAt: new Date('2026-11-28T15:41:00Z'), // 31 mins after 15:10
      };
      const check = Matcher.evaluateHardConstraints(userAt31m, mockBasePool);
      expect(check.eligible).toBe(false);
      expect(check.reason).toContain('exceeds 30-minute window');
    });

    it('rejects candidates arriving at different airports (DEL vs BOM -> rejected)', () => {
      const bomUser: CandidateUser = {
        ...mockBaseUser,
        arrivalAirportCode: 'BOM',
      };
      const check = Matcher.evaluateHardConstraints(bomUser, mockBasePool);
      expect(check.eligible).toBe(false);
      expect(check.reason).toBe('Different arrival airport');
    });

    it('accepts same destination zone (DEL_GUR_CYBER and DEL_GUR_CYBER -> eligible)', () => {
      const check = Matcher.evaluateHardConstraints(mockBaseUser, mockBasePool);
      expect(check.eligible).toBe(true);
    });

    it('rejects incompatible destination zones (DEL_GUR_CYBER and DEL_NOIDA_18 -> rejected)', () => {
      const noidaUser: CandidateUser = {
        ...mockBaseUser,
        destinationZoneId: 'DEL_NOIDA_18',
      };
      const check = Matcher.evaluateHardConstraints(noidaUser, mockBasePool);
      expect(check.eligible).toBe(false);
      expect(check.reason).toContain('Destination zone is incompatible');
    });

    it('rejects luggage overflow when combined luggage exceeds vehicle capacity (> 6 units -> rejected)', () => {
      const heavyPool: CandidatePool = {
        ...mockBasePool,
        members: [
          {
            ...mockBasePool.members[0],
            user: { ...mockBasePool.members[0].user, luggageSize: 'LARGE' }, // 3 units
          },
          {
            id: 'm2',
            userId: 'user-2',
            membershipStatus: 'CONFIRMED',
            user: { ...mockBasePool.members[0].user, id: 'u2', luggageSize: 'LARGE' }, // 3 units
            flight: mockBasePool.members[0].flight,
          },
        ],
      }; // Already 6 units
      const largeUser: CandidateUser = {
        ...mockBaseUser,
        luggageSize: 'LARGE', // 3 units -> total 9 units > 6
      };
      const check = Matcher.evaluateHardConstraints(largeUser, heavyPool);
      expect(check.eligible).toBe(false);
      expect(check.reason).toContain('Luggage exceeds vehicle capacity');
    });

    it('rejects unverified travellers', () => {
      const unverifiedUser: CandidateUser = {
        ...mockBaseUser,
        verificationStatus: 'UNVERIFIED',
      };
      const check = Matcher.evaluateHardConstraints(unverifiedUser, mockBasePool);
      expect(check.eligible).toBe(false);
      expect(check.reason).toContain('verification required');
    });

    it('rejects duplicate pool join when user is already an active member', () => {
      const alreadyMemberPool: CandidatePool = {
        ...mockBasePool,
        members: [
          {
            ...mockBasePool.members[0],
            userId: mockBaseUser.id,
          },
        ],
      };
      const check = Matcher.evaluateHardConstraints(mockBaseUser, alreadyMemberPool);
      expect(check.eligible).toBe(false);
      expect(check.reason).toContain('Already a member');
    });

    it('enforces reciprocal gender preference (WOMEN_ONLY rejects MAN)', () => {
      const womenOnlyPool: CandidatePool = {
        ...mockBasePool,
        members: [
          {
            ...mockBasePool.members[0],
            user: {
              ...mockBasePool.members[0].user,
              gender: 'WOMAN',
              genderPreference: 'WOMEN_ONLY',
            },
          },
        ],
      };
      const manUser: CandidateUser = {
        ...mockBaseUser,
        gender: 'MAN',
        genderPreference: 'ANY',
      };
      const check = Matcher.evaluateHardConstraints(manUser, womenOnlyPool);
      expect(check.eligible).toBe(false);
      expect(check.reason).toContain('women-only');
    });

    it('rejects candidate when pool is already at maximum passenger capacity (4 passengers)', () => {
      const fullPool: CandidatePool = {
        ...mockBasePool,
        maxPassengers: 4,
        members: [
          mockBasePool.members[0],
          { ...mockBasePool.members[0], id: 'm2', userId: 'u2' },
          { ...mockBasePool.members[0], id: 'm3', userId: 'u3' },
          { ...mockBasePool.members[0], id: 'm4', userId: 'u4' },
        ],
      };
      const check = Matcher.evaluateHardConstraints(mockBaseUser, fullPool);
      expect(check.eligible).toBe(false);
      expect(check.reason).toContain('Pool is full');
    });

    it('ensures compatibility score is at least 60 for displayable matches', () => {
      const evalResult = Matcher.calculateCompatibilityScore(mockBaseUser, mockBasePool);
      expect(evalResult.isEligible).toBe(true);
      expect(evalResult.score).toBeGreaterThanOrEqual(RULES.MIN_COMPATIBILITY_SCORE);
    });
  });
});
