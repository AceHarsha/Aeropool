import { Response, NextFunction } from 'express';
import { prisma } from '../prisma.js';
import { TripPlanSchema, LUGGAGE_UNITS } from '@aeropool/shared';
import { AuthenticatedRequest } from '../middleware/authMiddleware.js';
import { ClockService } from '../services/clock/clockService.js';
import { calculateGuaranteeCutoffTime } from '../services/flights/flightService.js';

export async function planTrip(
  req: AuthenticatedRequest,
  res: Response,
  next: NextFunction
): Promise<void> {
  try {
    if (req.user!.verificationStatus !== 'VERIFIED') {
      res.status(403).json({ success: false, error: { code: 'VERIFICATION_REQUIRED', message: 'Complete airport demo verification first.' } }); return;
    }
    const data = TripPlanSchema.parse(req.body);
    const userId = req.user!.id;

    const flight = await prisma.flight.findUnique({
      where: { id: data.flight_id },
    });

    if (!flight) {
      res.status(404).json({
        success: false,
        error: { code: 'FLIGHT_NOT_FOUND', message: 'Flight not found' },
      });
      return;
    }

    const clockService = new ClockService(prisma);
    const mockNow = await clockService.getMockNow();

    const guaranteeCutoffAt = calculateGuaranteeCutoffTime(flight.scheduledDepartureAt);
    const guaranteeEligible = mockNow.getTime() <= guaranteeCutoffAt.getTime();

    // Update user luggage and preferences if provided
    if (data.luggage_size || data.gender_preference || data.destination_zone_id) {
      await prisma.user.update({
        where: { id: userId },
        data: {
          luggageSize: data.luggage_size || req.user!.luggageSize,
          luggageUnits: data.luggage_size ? LUGGAGE_UNITS[data.luggage_size] : req.user!.luggageUnits,
          genderPreference: data.gender_preference || req.user!.genderPreference,
          destinationZoneId: data.destination_zone_id,
        },
      });
    }

    const trip = await prisma.trip.create({
      data: {
        userId,
        flightId: data.flight_id,
        destinationZoneId: data.destination_zone_id,
        luggageSize: data.luggage_size || req.user!.luggageSize,
        genderPreference: data.gender_preference || req.user!.genderPreference,
        plannedAt: mockNow,
        guaranteeCutoffAt,
        guaranteeEligible,
        status: 'ACTIVE',
      },
    });

    res.status(201).json({
      success: true,
      message: 'Trip plan saved and guarantee eligibility evaluated',
      data: {
        trip_id: trip.id,
        planned_at: trip.plannedAt.toISOString(),
        guarantee_cutoff_at: trip.guaranteeCutoffAt.toISOString(),
        guarantee_eligible: trip.guaranteeEligible,
      },
    });
  } catch (error) {
    next(error);
  }
}
