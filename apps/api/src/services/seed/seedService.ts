import { PrismaClient } from '@prisma/client';
import { FareEngine } from '../pricing/fareEngine.js';
import { calculatePickupReadyTime, calculateGuaranteeCutoffTime } from '../flights/flightService.js';

export async function seedDatabase(
  scenario: 'SUCCESSFUL_POOL' | 'NO_MATCH_FALLBACK' = 'SUCCESSFUL_POOL',
  customPrisma?: PrismaClient
) {
  const prisma = customPrisma || new PrismaClient();
  console.log(`Starting seed with scenario: ${scenario}...`);

  // Reset only airport demonstration fixtures. Keep users, City Rides and unrelated records.
  await prisma.fallbackOffer.deleteMany({ where: { userId: { in: ['user-aarav-uuid', 'user-neha-uuid'] } } });
  await prisma.poolMember.deleteMany({ where: { poolId: 'pool-cyber-seeded-uuid' } });
  await prisma.pool.deleteMany({ where: { id: 'pool-cyber-seeded-uuid' } });
  await prisma.trip.deleteMany({ where: { userId: { in: ['user-aarav-uuid', 'user-neha-uuid'] } } });
  await prisma.demoClockState.deleteMany({ where: { id: 'singleton' } });

  // Anchor mockNow to current runtime server time rounded to minute
  const mockNow = new Date();
  mockNow.setSeconds(0, 0);

  // Initialize DemoClockState
  await prisma.demoClockState.create({
    data: {
      id: 'singleton',
      mockNow,
      activeScenario: scenario,
      isClockAdvanced: false,
    },
  });

  const flightDate = mockNow.toISOString().split('T')[0];
  const offsetDate = (minutes: number) => new Date(mockNow.getTime() + minutes * 60 * 1000);

  // 1. Create Flights
  const ap101Departure = offsetDate(120);
  const ap101Arrival = offsetDate(240);
  const ap101 = await prisma.flight.upsert({ where: { id: 'flight-ap101-uuid' }, update: {
      id: 'flight-ap101-uuid',
      flightNumber: 'AP101',
      airline: 'AeroPool Demo Air',
      originAirportCode: 'BOM',
      destinationAirportCode: 'DEL',
      flightDate,
      scheduledDepartureAt: ap101Departure,
      scheduledArrivalAt: ap101Arrival,
      estimatedArrivalAt: ap101Arrival,
      pickupReadyAt: calculatePickupReadyTime(ap101Arrival),
      arrivalTerminal: 'T3',
      flightStatus: 'SCHEDULED',
      dataSource: 'MOCK',
      isSimulated: true,
    }, create: {
      id: 'flight-ap101-uuid',
      flightNumber: 'AP101',
      airline: 'AeroPool Demo Air',
      originAirportCode: 'BOM',
      destinationAirportCode: 'DEL',
      flightDate,
      scheduledDepartureAt: ap101Departure,
      scheduledArrivalAt: ap101Arrival,
      estimatedArrivalAt: ap101Arrival,
      pickupReadyAt: calculatePickupReadyTime(ap101Arrival),
      arrivalTerminal: 'T3',
      flightStatus: 'SCHEDULED',
      dataSource: 'MOCK',
      isSimulated: true,
    } });

  const ap102Departure = offsetDate(140);
  const ap102Arrival = offsetDate(250);
  const ap102 = await prisma.flight.upsert({ where: { id: 'flight-ap102-uuid' }, update: {
      id: 'flight-ap102-uuid',
      flightNumber: 'AP102',
      airline: 'AeroPool Demo Air',
      originAirportCode: 'BLR',
      destinationAirportCode: 'DEL',
      flightDate,
      scheduledDepartureAt: ap102Departure,
      scheduledArrivalAt: ap102Arrival,
      estimatedArrivalAt: ap102Arrival,
      pickupReadyAt: calculatePickupReadyTime(ap102Arrival),
      arrivalTerminal: 'T3',
      flightStatus: 'SCHEDULED',
      dataSource: 'MOCK',
      isSimulated: true,
    }, create: {
      id: 'flight-ap102-uuid',
      flightNumber: 'AP102',
      airline: 'AeroPool Demo Air',
      originAirportCode: 'BLR',
      destinationAirportCode: 'DEL',
      flightDate,
      scheduledDepartureAt: ap102Departure,
      scheduledArrivalAt: ap102Arrival,
      estimatedArrivalAt: ap102Arrival,
      pickupReadyAt: calculatePickupReadyTime(ap102Arrival),
      arrivalTerminal: 'T3',
      flightStatus: 'SCHEDULED',
      dataSource: 'MOCK',
      isSimulated: true,
    } });

  const ap103Departure = offsetDate(130);
  const ap103Arrival = offsetDate(255);
  const ap103 = await prisma.flight.upsert({ where: { id: 'flight-ap103-uuid' }, update: {
      id: 'flight-ap103-uuid',
      flightNumber: 'AP103',
      airline: 'AeroPool Demo Air',
      originAirportCode: 'HYD',
      destinationAirportCode: 'DEL',
      flightDate,
      scheduledDepartureAt: ap103Departure,
      scheduledArrivalAt: ap103Arrival,
      estimatedArrivalAt: ap103Arrival,
      pickupReadyAt: calculatePickupReadyTime(ap103Arrival),
      arrivalTerminal: 'T3',
      flightStatus: 'SCHEDULED',
      dataSource: 'MOCK',
      isSimulated: true,
    }, create: {
      id: 'flight-ap103-uuid',
      flightNumber: 'AP103',
      airline: 'AeroPool Demo Air',
      originAirportCode: 'HYD',
      destinationAirportCode: 'DEL',
      flightDate,
      scheduledDepartureAt: ap103Departure,
      scheduledArrivalAt: ap103Arrival,
      estimatedArrivalAt: ap103Arrival,
      pickupReadyAt: calculatePickupReadyTime(ap103Arrival),
      arrivalTerminal: 'T3',
      flightStatus: 'SCHEDULED',
      dataSource: 'MOCK',
      isSimulated: true,
    } });

  const ap999Departure = offsetDate(120);
  const ap999Arrival = offsetDate(240);
  const ap999 = await prisma.flight.upsert({ where: { id: 'flight-ap999-uuid' }, update: {
      id: 'flight-ap999-uuid',
      flightNumber: 'AP999',
      airline: 'AeroPool Demo Air',
      originAirportCode: 'BOM',
      destinationAirportCode: 'DEL',
      flightDate,
      scheduledDepartureAt: ap999Departure,
      scheduledArrivalAt: ap999Arrival,
      estimatedArrivalAt: ap999Arrival,
      pickupReadyAt: calculatePickupReadyTime(ap999Arrival),
      arrivalTerminal: 'T3',
      flightStatus: 'SCHEDULED',
      dataSource: 'MOCK',
      isSimulated: true,
    }, create: {
      id: 'flight-ap999-uuid',
      flightNumber: 'AP999',
      airline: 'AeroPool Demo Air',
      originAirportCode: 'BOM',
      destinationAirportCode: 'DEL',
      flightDate,
      scheduledDepartureAt: ap999Departure,
      scheduledArrivalAt: ap999Arrival,
      estimatedArrivalAt: ap999Arrival,
      pickupReadyAt: calculatePickupReadyTime(ap999Arrival),
      arrivalTerminal: 'T3',
      flightStatus: 'SCHEDULED',
      dataSource: 'MOCK',
      isSimulated: true,
    } });

  // 2. Create Demo Users
  const aarav = await prisma.user.upsert({ where: { id: 'user-aarav-uuid' }, update: {}, create: {
      id: 'user-aarav-uuid',
      fullName: 'Aarav Sharma',
      displayName: 'Aarav Sharma',
      email: 'aarav@example.com',
      verificationMethod: 'MOCK_LINKEDIN',
      verificationStatus: 'VERIFIED',
      verificationIsSimulated: true,
      corporateDomain: null,
      linkedinProfileUrl: 'https://linkedin.com/in/aarav-sharma-demo',
      gender: 'MAN',
      genderPreference: 'ANY',
      luggageSize: 'MEDIUM',
      luggageUnits: 2,
      destinationZoneId: 'DEL_GUR_CYBER',
      rating: 4.9,
      ratingIsSimulated: true,
      completedRides: 8,
    } });

  const riya = await prisma.user.upsert({ where: { id: 'user-riya-uuid' }, update: {}, create: {
      id: 'user-riya-uuid',
      fullName: 'Riya Mehta',
      displayName: 'Riya Mehta',
      email: 'riya@example.com',
      verificationMethod: 'MOCK_CORPORATE_EMAIL',
      verificationStatus: 'VERIFIED',
      verificationIsSimulated: true,
      corporateDomain: 'techcorp.com',
      linkedinProfileUrl: null,
      gender: 'WOMAN',
      genderPreference: 'ANY',
      luggageSize: 'SMALL',
      luggageUnits: 1,
      destinationZoneId: 'DEL_GUR_CYBER',
      rating: 4.8,
      ratingIsSimulated: true,
      completedRides: 14,
    } });

  const kabir = await prisma.user.upsert({ where: { id: 'user-kabir-uuid' }, update: {}, create: {
      id: 'user-kabir-uuid',
      fullName: 'Kabir Sethi',
      displayName: 'Kabir Sethi',
      email: 'kabir@example.com',
      verificationMethod: 'MOCK_LINKEDIN',
      verificationStatus: 'VERIFIED',
      verificationIsSimulated: true,
      corporateDomain: null,
      linkedinProfileUrl: 'https://linkedin.com/in/kabir-sethi-demo',
      gender: 'MAN',
      genderPreference: 'ANY',
      luggageSize: 'SMALL',
      luggageUnits: 1,
      destinationZoneId: 'DEL_GUR_CYBER',
      rating: 4.9,
      ratingIsSimulated: true,
      completedRides: 6,
    } });

  const neha = await prisma.user.upsert({ where: { id: 'user-neha-uuid' }, update: {}, create: {
      id: 'user-neha-uuid',
      fullName: 'Neha Kapoor',
      displayName: 'Neha Kapoor',
      email: 'neha@example.com',
      verificationMethod: 'MOCK_CORPORATE_EMAIL',
      verificationStatus: 'VERIFIED',
      verificationIsSimulated: true,
      corporateDomain: 'consulting.in',
      linkedinProfileUrl: null,
      gender: 'WOMAN',
      genderPreference: 'WOMEN_ONLY',
      luggageSize: 'MEDIUM',
      luggageUnits: 2,
      destinationZoneId: 'DEL_NOIDA_18',
      rating: 4.7,
      ratingIsSimulated: true,
      completedRides: 11,
    } });

  // 3. Scenario Setup
  if (scenario === 'SUCCESSFUL_POOL') {
    const baseSoloInr = 1000;
    const initialPassengerCount = 2;
    const fareDetails = FareEngine.calculateFare(baseSoloInr, initialPassengerCount, [
      riya.id,
      kabir.id,
    ]);

    const cyberPool = await prisma.pool.create({
      data: {
        id: 'pool-cyber-seeded-uuid',
        poolCode: 'POOL-DEL-CYBER-101',
        createdByUserId: riya.id,
        airportCode: 'DEL',
        destinationZoneId: 'DEL_GUR_CYBER',
        destinationZoneName: 'Gurugram Cyber City',
        status: 'READY_TO_CONFIRM',
        vehicleType: 'Standard sedan',
        maxPassengers: 4,
        luggageCapacityUnits: 6,
        currentPassengers: 2,
        estimatedPickupAt: ap102.pickupReadyAt,
        estimatedTotalFarePaise: fareDetails.totalFarePaise,
        estimatedIndividualFarePaise: fareDetails.individualFarePaise,
        baseSoloFarePaise: baseSoloInr * 100,
        pickupZone: 'Delhi IGI Terminal 3, designated demo pickup meeting point',
      },
    });

    await prisma.poolMember.create({
      data: {
        id: 'member-riya-uuid',
        poolId: cyberPool.id,
        userId: riya.id,
        flightId: ap102.id,
        membershipStatus: 'CONFIRMED',
        joinedAt: offsetDate(-10),
        confirmedAt: offsetDate(-5),
        plannedAt: offsetDate(-15),
        guaranteeCutoffAt: calculateGuaranteeCutoffTime(ap102.scheduledDepartureAt),
        guaranteeEligible: true,
        guaranteeStatus: 'POOL_CONFIRMED',
        estimatedFarePaise: fareDetails.individualFarePaise,
        fallbackStatus: 'NONE',
      },
    });

    await prisma.poolMember.create({
      data: {
        id: 'member-kabir-uuid',
        poolId: cyberPool.id,
        userId: kabir.id,
        flightId: ap103.id,
        membershipStatus: 'CONFIRMED',
        joinedAt: offsetDate(-8),
        confirmedAt: offsetDate(-4),
        plannedAt: offsetDate(-12),
        guaranteeCutoffAt: calculateGuaranteeCutoffTime(ap103.scheduledDepartureAt),
        guaranteeEligible: true,
        guaranteeStatus: 'POOL_CONFIRMED',
        estimatedFarePaise: fareDetails.individualFarePaise,
        fallbackStatus: 'NONE',
      },
    });
  } else if (scenario === 'NO_MATCH_FALLBACK') {
    const plannedAt = offsetDate(-10);
    const guaranteeCutoffAt = calculateGuaranteeCutoffTime(ap999.scheduledDepartureAt);

    await prisma.trip.create({
      data: {
        id: 'trip-neha-uuid',
        userId: neha.id,
        flightId: ap999.id,
        destinationZoneId: 'DEL_NOIDA_18',
        luggageSize: 'MEDIUM',
        genderPreference: 'WOMEN_ONLY',
        plannedAt,
        guaranteeCutoffAt,
        guaranteeEligible: true,
        status: 'ACTIVE',
      },
    });
  }

  console.log(`Seeding complete for scenario ${scenario}!`);
}
