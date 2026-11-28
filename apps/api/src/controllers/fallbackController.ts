import { Response, NextFunction } from 'express';
import { prisma } from '../prisma.js';
import { AcceptFallbackSchema } from '@aeropool/shared';
import { AuthenticatedRequest } from '../middleware/authMiddleware.js';
import { ClockService } from '../services/clock/clockService.js';

export async function acceptFallback(
  req: AuthenticatedRequest,
  res: Response,
  next: NextFunction
): Promise<void> {
  try {
    const offerId = req.params.offer_id;
    const userId = req.user!.id;
    AcceptFallbackSchema.parse(req.body);

    const offer = await prisma.fallbackOffer.findFirst({
      where: { id: offerId, userId },
    });

    if (!offer) {
      res.status(404).json({
        success: false,
        error: { code: 'OFFER_NOT_FOUND', message: 'Fallback offer not found or does not belong to you' },
      });
      return;
    }

    const clockService = new ClockService(prisma);
    const mockNow = await clockService.getMockNow();
    const reservationRef = `FALLBACK-${offer.offerType === 'DISCOUNTED_SOLO_CAB' ? 'CAB' : 'SHTL'}-${offer.id.substring(0, 8).toUpperCase()}`;

    const updatedOffer = await prisma.$transaction(async (tx) => {
      // 1. Mark this offer as accepted
      const accepted = await tx.fallbackOffer.update({
        where: { id: offer.id },
        data: {
          status: 'ACCEPTED',
          acceptedAt: mockNow,
          reservationReference: reservationRef,
        },
      });

      // 2. Mark other offers for this user as DECLINED
      await tx.fallbackOffer.updateMany({
        where: {
          userId,
          id: { not: offer.id },
          status: 'OFFERED',
        },
        data: {
          status: 'DECLINED',
        },
      });

      // 3. Update pool member or trip status if exists
      if (offer.poolMemberId) {
        await tx.poolMember.update({
          where: { id: offer.poolMemberId },
          data: {
            guaranteeStatus: 'FALLBACK_ACCEPTED',
            fallbackStatus: 'ACCEPTED',
          },
        });
      }

      return accepted;
    });

    res.status(200).json({
      success: true,
      message: 'Fallback ride reservation confirmed',
      data: {
        offer_id: updatedOffer.id,
        status: 'ACCEPTED',
        reservation_reference: reservationRef,
        estimated_price_paise: updatedOffer.estimatedPricePaise,
        is_simulated: true,
      },
    });
  } catch (error) {
    next(error);
  }
}
