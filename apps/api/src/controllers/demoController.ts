import { Request, Response, NextFunction } from 'express';
import { prisma } from '../prisma.js';
import { DemoScenarioSchema, AdvanceClockSchema } from '@aeropool/shared';
import { seedDatabase } from '../services/seed/seedService.js';
import { ClockService } from '../services/clock/clockService.js';
import { GuaranteeEngine } from '../services/guarantee/guaranteeEngine.js';

export async function selectScenario(req: Request, res: Response, next: NextFunction): Promise<void> {
  try {
    const { scenario } = DemoScenarioSchema.parse(req.body);
    await seedDatabase(scenario);

    const clockService = new ClockService(prisma);
    const mockNow = await clockService.getMockNow();

    const activeUser =
      scenario === 'SUCCESSFUL_POOL'
        ? await prisma.user.findUnique({ where: { email: 'aarav@example.com' } })
        : await prisma.user.findUnique({ where: { email: 'neha@example.com' } });

    const flight =
      scenario === 'SUCCESSFUL_POOL'
        ? await prisma.flight.findFirst({ where: { flightNumber: 'AP101' } })
        : await prisma.flight.findFirst({ where: { flightNumber: 'AP999' } });

    res.status(200).json({
      success: true,
      message: `Switched demo scenario to ${scenario}`,
      data: {
        scenario,
        seeded: true,
        active_user_id: activeUser?.id,
        mock_now: mockNow.toISOString(),
        flight_id: flight?.id,
      },
    });
  } catch (error) {
    next(error);
  }
}

export async function advanceClock(req: Request, res: Response, next: NextFunction): Promise<void> {
  try {
    const { minutes_forward } = AdvanceClockSchema.parse(req.body);
    const clockService = new ClockService(prisma);
    const { previous, current } = await clockService.advanceClock(minutes_forward);

    // Trigger guarantee evaluation for all pool members and trips
    const guaranteeEngine = new GuaranteeEngine(prisma);
    const poolMembers = await prisma.poolMember.findMany({
      include: { flight: true },
    });

    for (const member of poolMembers) {
      await guaranteeEngine.evaluateUserGuarantee(
        member.userId,
        member.flight.scheduledDepartureAt,
        member.plannedAt,
        current,
        member.id
      );
    }

    const trips = await prisma.trip.findMany({
      include: { flight: true },
    });

    for (const trip of trips) {
      await guaranteeEngine.evaluateUserGuarantee(
        trip.userId,
        trip.flight.scheduledDepartureAt,
        trip.plannedAt,
        current,
        null,
        trip.id
      );
    }

    res.status(200).json({
      success: true,
      message: `Simulated clock advanced by ${minutes_forward} minutes`,
      data: {
        previous_mock_now: previous.toISOString(),
        current_mock_now: current.toISOString(),
        guarantee_evaluation_triggered: true,
      },
    });
  } catch (error) {
    next(error);
  }
}

export async function resetDemo(req: Request, res: Response, next: NextFunction): Promise<void> {
  try {
    await seedDatabase('SUCCESSFUL_POOL');
    res.status(200).json({
      success: true,
      message: 'Demo fixtures and clock successfully reset to initial state',
      data: {
        reset_completed: true,
        active_scenario: 'SUCCESSFUL_POOL',
      },
    });
  } catch (error) {
    next(error);
  }
}

export async function getDemoStatus(req: Request, res: Response, next: NextFunction): Promise<void> {
  try {
    const clockService = new ClockService(prisma);
    const state = await clockService.getState();
    res.status(200).json({
      success: true,
      data: {
        mock_now: state.mockNow.toISOString(),
        active_scenario: state.activeScenario,
        is_clock_advanced: state.isClockAdvanced,
      },
    });
  } catch (error) {
    next(error);
  }
}
