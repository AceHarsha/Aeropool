import 'package:serverpod/serverpod.dart';

import '../../constants/aeropool_constants.dart';
import '../../generated/protocol.dart';
import '../flights/flight_service.dart';
import '../pricing/fare_engine.dart';
import '../rides/city_ride_service.dart';

class SeedService {
  static Future<void> seedDatabase(
    Session session, {
    String scenario = 'SUCCESSFUL_POOL',
  }) async {
    final now = DateTime.now().toUtc();
    final mockNow = DateTime.utc(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute,
    );
    final flightDate = mockNow.toIso8601String().split('T').first;
    DateTime offsetDate(int minutes) => mockNow.add(Duration(minutes: minutes));

    await session.db.transaction((tx) async {
      // Reset only airport demonstration fixtures while preserving unrelated records
      await FallbackOffer.db.deleteWhere(
        session,
        where: (t) => t.userId.inSet({'user-aarav-uuid', 'user-neha-uuid'}),
        transaction: tx,
      );
      await PoolMember.db.deleteWhere(
        session,
        where: (t) => t.poolId.equals('pool-cyber-seeded-uuid'),
        transaction: tx,
      );
      await Pool.db.deleteWhere(
        session,
        where: (t) => t.externalId.equals('pool-cyber-seeded-uuid'),
        transaction: tx,
      );
      await Trip.db.deleteWhere(
        session,
        where: (t) => t.userId.inSet({'user-aarav-uuid', 'user-neha-uuid'}),
        transaction: tx,
      );
      await DemoClockState.db.deleteWhere(
        session,
        where: (t) => t.singletonKey.equals('singleton'),
        transaction: tx,
      );

      await DemoClockState.db.insertRow(
        session,
        DemoClockState(
          singletonKey: 'singleton',
          mockNow: mockNow,
          activeScenario: scenario,
          isClockAdvanced: false,
          updatedAt: now,
        ),
        transaction: tx,
      );

      // 1. Upsert Flights
      Future<Flight> upsertFlight({
        required String id,
        required String flightNumber,
        required String origin,
        required int depOffset,
        required int arrOffset,
      }) async {
        final dep = offsetDate(depOffset);
        final arr = offsetDate(arrOffset);
        final ready = FlightService.calculatePickupReadyTime(arr);

        final existing = await Flight.db.findFirstRow(
          session,
          where: (t) => t.externalId.equals(id),
          transaction: tx,
        );
        if (existing != null) {
          return Flight.db.updateRow(
            session,
            existing.copyWith(
              flightNumber: flightNumber,
              airline: 'AeroPool Demo Air',
              originAirportCode: origin,
              destinationAirportCode: 'DEL',
              flightDate: flightDate,
              scheduledDepartureAt: dep,
              scheduledArrivalAt: arr,
              estimatedArrivalAt: arr,
              pickupReadyAt: ready,
              arrivalTerminal: 'T3',
              flightStatus: 'SCHEDULED',
              dataSource: 'MOCK',
              isSimulated: true,
            ),
            transaction: tx,
          );
        }

        // Also guard against same flightNumber+flightDate collision
        final existingPair = await Flight.db.findFirstRow(
          session,
          where: (t) =>
              t.flightNumber.equals(flightNumber) &
              t.flightDate.equals(flightDate),
          transaction: tx,
        );
        if (existingPair != null) {
          return Flight.db.updateRow(
            session,
            existingPair.copyWith(
              scheduledDepartureAt: dep,
              scheduledArrivalAt: arr,
              estimatedArrivalAt: arr,
              pickupReadyAt: ready,
            ),
            transaction: tx,
          );
        }

        return Flight.db.insertRow(
          session,
          Flight(
            externalId: id,
            flightNumber: flightNumber,
            airline: 'AeroPool Demo Air',
            originAirportCode: origin,
            destinationAirportCode: 'DEL',
            flightDate: flightDate,
            scheduledDepartureAt: dep,
            scheduledArrivalAt: arr,
            estimatedArrivalAt: arr,
            pickupReadyAt: ready,
            arrivalTerminal: 'T3',
            flightStatus: 'SCHEDULED',
            dataSource: 'MOCK',
            isSimulated: true,
          ),
          transaction: tx,
        );
      }

      await upsertFlight(
        id: 'flight-ap101-uuid',
        flightNumber: 'AP101',
        origin: 'BOM',
        depOffset: 120,
        arrOffset: 240,
      );
      final ap102 = await upsertFlight(
        id: 'flight-ap102-uuid',
        flightNumber: 'AP102',
        origin: 'BLR',
        depOffset: 140,
        arrOffset: 250,
      );
      final ap103 = await upsertFlight(
        id: 'flight-ap103-uuid',
        flightNumber: 'AP103',
        origin: 'HYD',
        depOffset: 130,
        arrOffset: 255,
      );
      final ap999 = await upsertFlight(
        id: 'flight-ap999-uuid',
        flightNumber: 'AP999',
        origin: 'BOM',
        depOffset: 120,
        arrOffset: 240,
      );

      // 2. Upsert Demo Users
      Future<AeroUser> upsertUser({
        required String id,
        required String fullName,
        required String email,
        required String verificationMethod,
        String? corporateDomain,
        String? linkedinProfileUrl,
        required String gender,
        required String genderPreference,
        required String luggageSize,
        required int luggageUnits,
        required String destinationZoneId,
        required double rating,
        required int completedRides,
      }) async {
        final existing = await AeroUser.db.findFirstRow(
          session,
          where: (t) => t.externalId.equals(id) | t.email.equals(email),
          transaction: tx,
        );
        if (existing != null) return existing;
        return AeroUser.db.insertRow(
          session,
          AeroUser(
            externalId: id,
            fullName: fullName,
            displayName: fullName,
            email: email,
            verificationMethod: verificationMethod,
            verificationStatus: 'VERIFIED',
            verificationIsSimulated: true,
            corporateDomain: corporateDomain,
            linkedinProfileUrl: linkedinProfileUrl,
            gender: gender,
            genderPreference: genderPreference,
            luggageSize: luggageSize,
            luggageUnits: luggageUnits,
            destinationZoneId: destinationZoneId,
            rating: rating,
            ratingIsSimulated: true,
            completedRides: completedRides,
          ),
          transaction: tx,
        );
      }

      await upsertUser(
        id: 'user-aarav-uuid',
        fullName: 'Aarav Sharma',
        email: 'aarav@example.com',
        verificationMethod: 'MOCK_LINKEDIN',
        linkedinProfileUrl: 'https://linkedin.com/in/aarav-sharma-demo',
        gender: 'MAN',
        genderPreference: 'ANY',
        luggageSize: 'MEDIUM',
        luggageUnits: 2,
        destinationZoneId: 'DEL_GUR_CYBER',
        rating: 4.9,
        completedRides: 8,
      );

      final riya = await upsertUser(
        id: 'user-riya-uuid',
        fullName: 'Riya Mehta',
        email: 'riya@example.com',
        verificationMethod: 'MOCK_CORPORATE_EMAIL',
        corporateDomain: 'techcorp.com',
        gender: 'WOMAN',
        genderPreference: 'ANY',
        luggageSize: 'SMALL',
        luggageUnits: 1,
        destinationZoneId: 'DEL_GUR_CYBER',
        rating: 4.8,
        completedRides: 14,
      );

      final kabir = await upsertUser(
        id: 'user-kabir-uuid',
        fullName: 'Kabir Sethi',
        email: 'kabir@example.com',
        verificationMethod: 'MOCK_LINKEDIN',
        linkedinProfileUrl: 'https://linkedin.com/in/kabir-sethi-demo',
        gender: 'MAN',
        genderPreference: 'ANY',
        luggageSize: 'SMALL',
        luggageUnits: 1,
        destinationZoneId: 'DEL_GUR_CYBER',
        rating: 4.9,
        completedRides: 6,
      );

      final neha = await upsertUser(
        id: 'user-neha-uuid',
        fullName: 'Neha Kapoor',
        email: 'neha@example.com',
        verificationMethod: 'MOCK_CORPORATE_EMAIL',
        corporateDomain: 'consulting.in',
        gender: 'WOMAN',
        genderPreference: 'WOMEN_ONLY',
        luggageSize: 'MEDIUM',
        luggageUnits: 2,
        destinationZoneId: 'DEL_NOIDA_18',
        rating: 4.7,
        completedRides: 11,
      );

      // 3. Scenario Fixtures
      if (scenario == 'SUCCESSFUL_POOL') {
        const baseSoloInr = 1000;
        final fareDetails = FareEngine.calculateFare(
          baseSoloInr,
          2,
          [riya.externalId, kabir.externalId],
        );

        final cyberPool = await Pool.db.insertRow(
          session,
          Pool(
            externalId: 'pool-cyber-seeded-uuid',
            poolCode: 'POOL-DEL-CYBER-101',
            createdByUserId: riya.externalId,
            creatorUserRowId: riya.id!,
            airportCode: 'DEL',
            destinationZoneId: 'DEL_GUR_CYBER',
            destinationZoneName: 'Gurugram Cyber City',
            status: 'READY_TO_CONFIRM',
            vehicleType: 'Standard sedan',
            maxPassengers: 4,
            luggageCapacityUnits: AeroRules.defaultLuggageCapacityUnits,
            currentPassengers: 2,
            estimatedPickupAt: ap102.pickupReadyAt,
            estimatedTotalFarePaise: fareDetails.totalFarePaise,
            estimatedIndividualFarePaise: fareDetails.individualFarePaise,
            baseSoloFarePaise: baseSoloInr * 100,
            pickupZone:
                'Delhi IGI Terminal 3, designated demo pickup meeting point',
          ),
          transaction: tx,
        );

        await PoolMember.db.insertRow(
          session,
          PoolMember(
            externalId: 'member-riya-uuid',
            poolRowId: cyberPool.id!,
            userRowId: riya.id!,
            flightRowId: ap102.id!,
            poolId: cyberPool.externalId,
            userId: riya.externalId,
            flightId: ap102.externalId,
            membershipStatus: 'CONFIRMED',
            joinedAt: offsetDate(-10),
            confirmedAt: offsetDate(-5),
            plannedAt: offsetDate(-15),
            guaranteeCutoffAt: FlightService.calculateGuaranteeCutoffTime(
              ap102.scheduledDepartureAt,
            ),
            guaranteeEligible: true,
            guaranteeStatus: 'POOL_CONFIRMED',
            estimatedFarePaise: fareDetails.individualFarePaise,
            fallbackStatus: 'NONE',
          ),
          transaction: tx,
        );

        await PoolMember.db.insertRow(
          session,
          PoolMember(
            externalId: 'member-kabir-uuid',
            poolRowId: cyberPool.id!,
            userRowId: kabir.id!,
            flightRowId: ap103.id!,
            poolId: cyberPool.externalId,
            userId: kabir.externalId,
            flightId: ap103.externalId,
            membershipStatus: 'CONFIRMED',
            joinedAt: offsetDate(-8),
            confirmedAt: offsetDate(-4),
            plannedAt: offsetDate(-12),
            guaranteeCutoffAt: FlightService.calculateGuaranteeCutoffTime(
              ap103.scheduledDepartureAt,
            ),
            guaranteeEligible: true,
            guaranteeStatus: 'POOL_CONFIRMED',
            estimatedFarePaise: fareDetails.individualFarePaise,
            fallbackStatus: 'NONE',
          ),
          transaction: tx,
        );
      } else if (scenario == 'NO_MATCH_FALLBACK') {
        await Trip.db.insertRow(
          session,
          Trip(
            externalId: 'trip-neha-uuid',
            userRowId: neha.id!,
            flightRowId: ap999.id!,
            userId: neha.externalId,
            flightId: ap999.externalId,
            destinationZoneId: 'DEL_NOIDA_18',
            luggageSize: 'MEDIUM',
            genderPreference: 'WOMEN_ONLY',
            plannedAt: offsetDate(-10),
            guaranteeCutoffAt: FlightService.calculateGuaranteeCutoffTime(
              ap999.scheduledDepartureAt,
            ),
            guaranteeEligible: true,
            status: 'ACTIVE',
          ),
          transaction: tx,
        );
      }
    });

    await CityRideService.seedCityData(session);
  }
}
