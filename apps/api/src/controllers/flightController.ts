import { Request, Response, NextFunction } from 'express';
import { prisma } from '../prisma.js';
import {
  DESTINATION_ZONES,
  FlightSyncSchema,
  RULES,
} from '@aeropool/shared';
import {
  normalizeFlightNumber,
  calculatePickupReadyTime,
  calculateGuaranteeCutoffTime,
} from '../services/flights/flightService.js';

export async function getDestinations(req: Request, res: Response, next: NextFunction): Promise<void> {
  try {
    const airportCode = (req.query.airport_code as string) || 'DEL';
    const zones = DESTINATION_ZONES.filter((z) => z.airport === airportCode);

    res.status(200).json({
      success: true,
      data: {
        airport_code: airportCode,
        zones,
      },
    });
  } catch (error) {
    next(error);
  }
}

export async function syncFlight(req: Request, res: Response, next: NextFunction): Promise<void> {
  try {
    const { flight_number, flight_date } = FlightSyncSchema.parse(req.body);
    const normalizedNumber = normalizeFlightNumber(flight_number);

    let flight = await prisma.flight.findFirst({
      where: {
        flightNumber: normalizedNumber,
        flightDate: flight_date,
      },
    });

    // If exact date match not found, check if flight exists with demo flight number
    if (!flight) {
      flight = await prisma.flight.findFirst({
        where: {
          flightNumber: normalizedNumber,
        },
      });
    }

    if (!flight) {
      res.status(404).json({
        success: false,
        error: {
          code: 'FLIGHT_NOT_FOUND',
          message: `We couldn't find flight ${flight_number} in the demo schedule.`,
          details: {
            suggested_flight_numbers: ['AP101', 'AP102', 'AP103', 'AP999'],
            example: 'AP101',
          },
        },
      });
      return;
    }

    const pickupReadyAt = calculatePickupReadyTime(flight.estimatedArrivalAt);
    const guaranteeCutoffAt = calculateGuaranteeCutoffTime(flight.scheduledDepartureAt);

    res.status(200).json({
      success: true,
      message: 'Flight synchronized successfully',
      data: {
        flight: {
          id: flight.id,
          flightNumber: flight.flightNumber,
          flight_number: flight.flightNumber,
          airline: flight.airline,
          originAirportCode: flight.originAirportCode,
          origin_airport_code: flight.originAirportCode,
          destinationAirportCode: flight.destinationAirportCode,
          destination_airport_code: flight.destinationAirportCode,
          flightDate: flight.flightDate,
          flight_date: flight.flightDate,
          scheduledDepartureAt: flight.scheduledDepartureAt.toISOString(),
          scheduled_departure_at: flight.scheduledDepartureAt.toISOString(),
          scheduledArrivalAt: flight.scheduledArrivalAt.toISOString(),
          scheduled_arrival_at: flight.scheduledArrivalAt.toISOString(),
          estimatedArrivalAt: flight.estimatedArrivalAt.toISOString(),
          estimated_arrival_at: flight.estimatedArrivalAt.toISOString(),
          pickupReadyAt: pickupReadyAt.toISOString(),
          pickup_ready_at: pickupReadyAt.toISOString(),
          arrivalTerminal: flight.arrivalTerminal,
          arrival_terminal: flight.arrivalTerminal,
          flightStatus: flight.flightStatus,
          flight_status: flight.flightStatus,
          dataSource: 'MOCK',
          data_source: 'MOCK',
          isSimulated: true,
          is_simulated: true,
          createdAt: flight.createdAt.toISOString(),
        },
        baggage_buffer_minutes: RULES.BAGGAGE_BUFFER_MINUTES,
        pickup_ready_at: pickupReadyAt.toISOString(),
        guarantee_cutoff_at: guaranteeCutoffAt.toISOString(),
        data_source: 'MOCK',
        is_simulated: true,
      },
    });
  } catch (error) {
    next(error);
  }
}
