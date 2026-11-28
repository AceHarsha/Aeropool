import { RULES } from '@aeropool/shared';

export interface CalculatedFlightTimes {
  flightNumber: string;
  scheduledDepartureAt: Date;
  scheduledArrivalAt: Date;
  estimatedArrivalAt: Date;
  pickupReadyAt: Date;
  guaranteeCutoffAt: Date;
}

export function normalizeFlightNumber(flightNumber: string): string {
  return flightNumber.trim().toUpperCase();
}

export function calculatePickupReadyTime(estimatedArrivalAt: Date): Date {
  return new Date(estimatedArrivalAt.getTime() + RULES.BAGGAGE_BUFFER_MINUTES * 60 * 1000);
}

export function calculateGuaranteeCutoffTime(scheduledDepartureAt: Date): Date {
  return new Date(scheduledDepartureAt.getTime() - RULES.GUARANTEE_CUTOFF_MINUTES_BEFORE_DEPARTURE * 60 * 1000);
}
