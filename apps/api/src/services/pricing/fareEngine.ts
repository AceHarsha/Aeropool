import { FareSplitDetails } from '@aeropool/shared';

export interface FareCalculationResult {
  totalFarePaise: number;
  individualFarePaise: number;
  savingsAmountPaise: number;
  savingsPercent: number;
  shares: Array<{ memberId: string; farePaise: number }>;
}

export class FareEngine {
  /**
   * For n = 1, total_fare = base_solo_fare.
   * For n >= 2, total_fare = base_solo_fare + 50 * (n - 2).
   * All internal calculations done in paise (1 INR = 100 paise).
   */
  static calculateFare(
    baseSoloFareInr: number,
    passengerCount: number,
    memberIds: string[] = []
  ): FareCalculationResult {
    const baseSoloFarePaise = Math.round(baseSoloFareInr * 100);

    if (passengerCount <= 0) {
      return {
        totalFarePaise: 0,
        individualFarePaise: 0,
        savingsAmountPaise: 0,
        savingsPercent: 0,
        shares: [],
      };
    }

    let totalFarePaise: number;
    if (passengerCount === 1) {
      totalFarePaise = baseSoloFarePaise;
    } else {
      // additional detour charge 50 INR = 5000 paise per extra passenger beyond 2
      const additionalDetourChargePaise = 50 * 100;
      totalFarePaise = baseSoloFarePaise + additionalDetourChargePaise * (passengerCount - 2);
    }

    // Allocate in integer paise deterministically
    const baseShare = Math.floor(totalFarePaise / passengerCount);
    const remainder = totalFarePaise % passengerCount;

    // Distribute remainder paise deterministically
    const sortedMemberIds = [...memberIds].sort();
    const shares: Array<{ memberId: string; farePaise: number }> = [];

    for (let i = 0; i < passengerCount; i++) {
      const memberId = sortedMemberIds[i] || `member-${i + 1}`;
      const extraPaise = i < remainder ? 1 : 0;
      shares.push({
        memberId,
        farePaise: baseShare + extraPaise,
      });
    }

    // Individual standard display fare (average share)
    const individualFarePaise = Math.round(totalFarePaise / passengerCount);
    const savingsAmountPaise = Math.max(0, baseSoloFarePaise - individualFarePaise);
    const savingsPercent = Number(
      ((savingsAmountPaise / baseSoloFarePaise) * 100).toFixed(1)
    );

    return {
      totalFarePaise,
      individualFarePaise,
      savingsAmountPaise,
      savingsPercent,
      shares,
    };
  }

  static getFareSplitDetails(
    poolId: string,
    baseSoloFareInr: number,
    passengerCount: number,
    memberIds: string[]
  ): FareSplitDetails {
    const result = this.calculateFare(baseSoloFareInr, passengerCount, memberIds);
    return {
      pool_id: poolId,
      passenger_count: passengerCount,
      solo_fare_paise: Math.round(baseSoloFareInr * 100),
      pool_total_fare_paise: result.totalFarePaise,
      fare_per_person_paise: result.individualFarePaise,
      individual_shares: result.shares.map((s) => ({
        member_id: s.memberId,
        fare_paise: s.farePaise,
      })),
      savings_amount_paise: result.savingsAmountPaise,
      savings_percent: result.savingsPercent,
      currency: 'INR',
      is_estimate: true,
    };
  }
}
