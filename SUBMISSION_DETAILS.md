# Submission Details — AeroPool (Serverpod + PostgreSQL + Upstash Redis)

- **Project Title:** AeroPool - Intelligent and Sustainable Urban Mobility
- **Tagline:** Your airport arrival, sorted before you land.
- **GitHub Repository:** `https://github.com/AceHarsha/Aeropool`
- **GitHub Branch:** `main` (`origin/main` at `2e80c04`) and `feature/serverpod-integration` (local HEAD `2621f36`, ahead of `origin/main` by docs + report alignment)
- **Vercel Frontend URL (Existing Production):** `https://aeropool-orcin.vercel.app/` (unmodified)
- **Serverpod Cloud URL:** `NOT DEPLOYED` (pending new `aeropool` project provisioning approval & Upstash second free-tier or billing approval)

---

## Verified Technologies Actually Implemented

- **Backend:** Serverpod `4.2.0` (Dart `3.14.4`) at `backend/aeropool/aeropool_server` handling custom REST APIs (`/api/v1/*`), liveness/readiness (`/health`, `/ready`, `/readyz`), project landing (`/`), and dependency health indicators.
- **Database:** PostgreSQL `16` (`13` migrated domain tables, migration `20261216192223027`) with Serverpod ORM relations, unique constraints, composite indexes, `SELECT ... FOR UPDATE` pool seat locking, idempotent City Ride bookings, and `SKIP LOCKED` simulated driver allocation.
- **Redis:** Native TCP Redis via Serverpod `RedisController` (`aeropool_redis` locally; TLS-ready `SERVERPOD_REDIS_REQUIRE_SSL=true` in production) executing atomic Lua `INCR + EXPIRE` rate limiting, AeroBot daily quotas, and bounded-TTL metadata caching + Next.js `@upstash/redis` & `@upstash/ratelimit` BFF gateway protection.
- **Frontend & Mobile:** Preserved Next.js 14 App Router UI, `#2563EB` branding, responsive desktop/mobile views, AeroBot drawer, Graftcode `/energy`, and Capacitor 7 Android export (`apps/web/out`).

---

## Simulated vs. Real Capabilities (Integrity Disclosure)

- **Real Implemented Logic:** PostgreSQL persistence & ACID row locks, deterministic airport compatibility scoring (`0-100`), integer-paise fare splitting (`3-person = ₹350/person`, `65% savings`), T-45 departure cutoff evaluation, fallback offer state machine, Redis rate limiting/caching, HMAC-signed session tokens, constant-time gateway auth, and prompt-injection filtering.
- **Simulated Integrations:** Flight schedules (`AP101`/`AP102`/`AP103`/`AP999`), corporate email / LinkedIn / guest identity checks, City Ride drivers, airport fallback cabs/shuttles, and AeroBot deterministic NLU fallback when `GEMINI_API_KEY` is unset.

---

## 2-Minute Judge Q&A Prep

1. **How does Serverpod prevent concurrent double-booking of the last seat?**
   Inside `PoolsModule._joinPool`, `Pool.db.findFirstRow(..., lockMode: LockMode.forUpdate, transaction: tx)` acquires an exclusive PostgreSQL row lock before evaluating remaining passenger/luggage capacity and inserting `PoolMember`. Verified via parallel `Promise.all` live HTTP requests returning `[200, 409]`.
2. **How are client prices and women-only restrictions enforced against direct API calls?**
   Client price fields are discarded; fares calculate from `baseSoloFarePaise` or `RideVehicle` rows in PostgreSQL. `WOMEN_ONLY` eligibility is checked against stored `AeroUser.gender` inside `UpdatePreferencesRoute`, `TripPlanRoute`, and `PoolsModule._joinPool` transactions.
3. **Why use Hybrid Architecture instead of rewriting Next.js in Flutter?**
   It preserves the polished Next.js UI, Capacitor Android packaging, and existing Vercel UX while moving all business rules, atomic PostgreSQL transactions, Redis quotas, and AI orchestration into Serverpod on Dart.
