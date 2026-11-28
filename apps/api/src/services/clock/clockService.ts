import { PrismaClient } from '@prisma/client';

export class ClockService {
  constructor(private prisma: PrismaClient) {}

  async getMockNow(): Promise<Date> {
    const state = await this.prisma.demoClockState.findUnique({
      where: { id: 'singleton' },
    });
    if (state) {
      return state.mockNow;
    }
    const now = new Date();
    // round to nearest minute
    now.setSeconds(0, 0);
    return now;
  }

  async setMockNow(newTime: Date, isAdvanced = true): Promise<Date> {
    const state = await this.prisma.demoClockState.upsert({
      where: { id: 'singleton' },
      update: { mockNow: newTime, isClockAdvanced: isAdvanced },
      create: { id: 'singleton', mockNow: newTime, isClockAdvanced: isAdvanced },
    });
    return state.mockNow;
  }

  async advanceClock(minutes: number): Promise<{ previous: Date; current: Date }> {
    const previous = await this.getMockNow();
    const current = new Date(previous.getTime() + minutes * 60 * 1000);
    await this.setMockNow(current, true);
    return { previous, current };
  }

  async getState(): Promise<{ mockNow: Date; activeScenario: string; isClockAdvanced: boolean }> {
    const state = await this.prisma.demoClockState.findUnique({
      where: { id: 'singleton' },
    });
    if (state) {
      return {
        mockNow: state.mockNow,
        activeScenario: state.activeScenario,
        isClockAdvanced: state.isClockAdvanced,
      };
    }
    const now = await this.getMockNow();
    return {
      mockNow: now,
      activeScenario: 'SUCCESSFUL_POOL',
      isClockAdvanced: false,
    };
  }

  async setScenario(scenario: 'SUCCESSFUL_POOL' | 'NO_MATCH_FALLBACK'): Promise<void> {
    await this.prisma.demoClockState.upsert({
      where: { id: 'singleton' },
      update: { activeScenario: scenario },
      create: {
        id: 'singleton',
        mockNow: new Date(),
        activeScenario: scenario,
        isClockAdvanced: false,
      },
    });
  }
}
