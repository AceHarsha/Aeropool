import { PrismaClient } from '@prisma/client';
import { GuaranteeStatus, FALLBACK_OPTIONS } from '@aeropool/shared';

export interface GuaranteeEvaluationResult {
  guaranteeStatus: GuaranteeStatus;
  guaranteeEligible: boolean;
  cutoffAt: Date;
  timeRemainingSeconds: number;
  fallbackRequired: boolean;
  offers: Array<{
    id: string;
    offerType: string;
    providerName: string;
    estimatedPricePaise: number;
    estimatedWaitMinutes: number;
    status: string;
    isSimulated: boolean;
  }>;
}

export class GuaranteeEngine {
  constructor(private prisma: PrismaClient) {}

  /**
   * Evaluates guarantee status for a user's trip / pool membership at mockNow.
   */
  async evaluateUserGuarantee(
    userId: string,
    flightDepartureAt: Date,
    tripPlannedAt: Date,
    mockNow: Date,
    poolMemberId?: string | null,
    tripId?: string | null
  ): Promise<GuaranteeEvaluationResult> {
    // 1. Calculate T-45 cutoff from scheduled outbound flight departure
    const cutoffAt = new Date(flightDepartureAt.getTime() - 45 * 60 * 1000);

    // 2. Check if planning started before cutoff
    const guaranteeEligible = tripPlannedAt.getTime() <= cutoffAt.getTime();
    const timeRemainingSeconds = Math.max(0, Math.floor((cutoffAt.getTime() - mockNow.getTime()) / 1000));

    if (!guaranteeEligible) {
      return {
        guaranteeStatus: 'INELIGIBLE',
        guaranteeEligible: false,
        cutoffAt,
        timeRemainingSeconds: 0,
        fallbackRequired: false,
        offers: [],
      };
    }

    // 3. Check if user already accepted a fallback
    const acceptedFallback = await this.prisma.fallbackOffer.findFirst({
      where: {
        userId,
        status: 'ACCEPTED',
      },
    });
    if (acceptedFallback) {
      const existingOffers = await this.prisma.fallbackOffer.findMany({
        where: { userId },
      });
      return {
        guaranteeStatus: 'FALLBACK_ACCEPTED',
        guaranteeEligible: true,
        cutoffAt,
        timeRemainingSeconds,
        fallbackRequired: false,
        offers: existingOffers.map((o) => ({
          id: o.id,
          offerType: o.offerType,
          providerName: o.providerName,
          estimatedPricePaise: o.estimatedPricePaise,
          estimatedWaitMinutes: o.estimatedWaitMinutes,
          status: o.status,
          isSimulated: o.isSimulated,
        })),
      };
    }

    // 4. Check if user has an explicitly CONFIRMED seat in a CONFIRMED pool
    const confirmedMembership = await this.prisma.poolMember.findFirst({
      where: {
        userId,
        membershipStatus: 'CONFIRMED',
        pool: {
          status: 'CONFIRMED',
        },
      },
      include: {
        pool: true,
      },
    });

    if (confirmedMembership) {
      return {
        guaranteeStatus: 'POOL_CONFIRMED',
        guaranteeEligible: true,
        cutoffAt,
        timeRemainingSeconds,
        fallbackRequired: false,
        offers: [],
      };
    }

    // 5. If mockNow is strictly BEFORE cutoff, user is PROTECTED
    if (mockNow.getTime() < cutoffAt.getTime()) {
      return {
        guaranteeStatus: 'PROTECTED',
        guaranteeEligible: true,
        cutoffAt,
        timeRemainingSeconds,
        fallbackRequired: false,
        offers: [],
      };
    }

    // 6. Cutoff has passed and user does NOT have a confirmed pool!
    // Trigger FALLBACK_OFFERED and persist fallback offers idempotently
    const existingOffers = await this.prisma.fallbackOffer.findMany({
      where: { userId },
    });

    let currentOffers = existingOffers;
    if (existingOffers.length === 0) {
      // Create seeded fallback alternatives: DISCOUNTED_SOLO_CAB (900 INR = 90,000 paise) and SHARED_AIRPORT_SHUTTLE (450 INR = 45,000 paise)
      for (const opt of FALLBACK_OPTIONS) {
        await this.prisma.fallbackOffer.create({
          data: {
            userId,
            poolMemberId: poolMemberId || null,
            tripId: tripId || null,
            offerType: opt.type,
            providerName: opt.provider,
            estimatedPricePaise: opt.estimated_price_inr * 100,
            estimatedWaitMinutes: opt.estimated_wait_minutes,
            status: 'OFFERED',
            isSimulated: true,
            offeredAt: mockNow,
          },
        });
      }
      currentOffers = await this.prisma.fallbackOffer.findMany({
        where: { userId },
      });
    }

    // Update poolMember guarantee status if exists
    if (poolMemberId) {
      await this.prisma.poolMember.update({
        where: { id: poolMemberId },
        data: {
          guaranteeStatus: 'FALLBACK_OFFERED',
          fallbackStatus: 'OFFERED',
        },
      });
    }

    return {
      guaranteeStatus: 'FALLBACK_OFFERED',
      guaranteeEligible: true,
      cutoffAt,
      timeRemainingSeconds: 0,
      fallbackRequired: true,
      offers: currentOffers.map((o) => ({
        id: o.id,
        offerType: o.offerType,
        providerName: o.providerName,
        estimatedPricePaise: o.estimatedPricePaise,
        estimatedWaitMinutes: o.estimatedWaitMinutes,
        status: o.status,
        isSimulated: o.isSimulated,
      })),
    };
  }
}
