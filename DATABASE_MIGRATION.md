# AeroPool Database Migration Guide (SQLite/Prisma -> PostgreSQL/Serverpod ORM)

## 1. Migration Overview

AeroPool's persistence layer migrated from SQLite (`apps/api/prisma/dev.db`) to **PostgreSQL 16** via **Serverpod 4.2.0 ORM** (`backend/aeropool/aeropool_server/lib/src/models/*.spy.yaml`).

- **Generated Migration Version:** `20261216192223027` (`backend/aeropool/aeropool_server/migrations/20261216192223027`)
- **Legacy Preservation:** Prisma schema (`apps/api/prisma/schema.prisma`) and SQLite seed scripts remain untouched on disk for instant rollback via `BACKEND_PROVIDER=legacy`.

---

## 2. Schema Mapping Summary (13 Models)

| Legacy Prisma Model | Serverpod PostgreSQL Table | Key Constraints, Foreign Keys & Indexes |
|---|---|---|
| `User` | `aero_user` | Unique `externalId`, unique `email`, index `verificationStatus` |
| `Flight` | `flight` | Unique `externalId`, unique `(flightNumber, flightDate)`, index `(destinationAirportCode, estimatedArrivalAt)` |
| `Pool` | `pool` | Unique `externalId`, unique `poolCode`, FK `creatorUserRowId -> aero_user(id) CASCADE`, index `(airportCode, destinationZoneId, status)` |
| `PoolMember` | `pool_member` | Unique `externalId`, unique `(poolId, userId)`, FKs to `pool`, `aero_user`, `flight` (`CASCADE`), index `guaranteeStatus` |
| `Trip` | `trip` | Unique `externalId`, FKs to `aero_user` & `flight` (`CASCADE`), index `userId` |
| `FallbackOffer` | `fallback_offer` | Unique `externalId`, FKs to `aero_user` (`CASCADE`) & `pool_member` (`SET NULL`), index `userId` |
| `DemoClockState` | `demo_clock_state` | Unique `singletonKey` |
| `RideLocation` | `ride_location` | Unique `externalId`, unique `name` |
| `RideDriver` | `ride_driver` | Unique `externalId`, composite index `(vehicleType, isAvailable)` |
| `RideVehicle` | `ride_vehicle` | Unique `code` (`BIKE`, `AUTO`, `CAB_MINI`, `CAB_SEDAN`, `CAB_SUV`) |
| `RideQuote` | `ride_quote` | Unique `externalId` |
| `RideBooking` | `ride_booking` | Unique `externalId`, unique `bookingReference`, unique `(userId, idempotencyKey)`, FKs to `aero_user` & `ride_driver` |
| `RideStatusEvent` | `ride_status_event` | Unique `externalId`, FK to `ride_booking` (`CASCADE`), index `(bookingId, createdAt)` |

---

## 3. Data Integrity & Concurrency Guarantees

- **Monetary Precision:** All fares and fees are stored and computed in integer `paise` (`1 INR = 100 paise`).
- **Concurrent Seat Locking:** `PoolsModule._joinPool` locks the target `pool` row with `LockMode.forUpdate` inside `session.db.transaction(...)`, eliminating simultaneous last-seat overbooking races.
- **City Ride Idempotency & Driver Locking:** `CityRidesModule._bookRide` locks the `aero_user` row with `LockMode.forUpdate` and validates `Idempotency-Key` uniqueness; `DemoModule._advanceRide` allocates simulated drivers using `LockMode.forUpdate` with `LockBehavior.skipLocked`.

---

## 4. Applying Migrations & Rollback

```bash
cd backend/aeropool/aeropool_server
docker compose up -d postgres redis
dart bin/main.dart --mode development --role maintenance --apply-migrations
```

To restore SQLite/Express mode without dropping PostgreSQL data, set `BACKEND_PROVIDER=legacy` in `apps/web/.env.local`.
