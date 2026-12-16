# AeroPool Migration Plan — Hybrid Serverpod + PostgreSQL + Upstash Redis Architecture

## 1. Architecture Choice: Option A — Hybrid Architecture

- **Frontend & BFF Gateway:** Preserve existing Next.js 14 (`apps/web`) UI, styling (`#2563EB`, Tailwind), responsiveness, AeroBot drawer, Graftcode `/energy`, and Capacitor 7 Android packaging (`scripts/build-mobile.mjs`). Add server-side API gateway routes (`/api/v1/[...path]`, `/api/health`, `/api/chat`) using `SERVERPOD_INTERNAL_SECRET`.
- **Backend Core:** New standalone Serverpod 4.2.0 server-only Dart backend at `backend/aeropool/` (`aeropool_server`, `aeropool_client`) running custom HTTP REST routes on Relic WebServer (`port 8084` local dev / Cloud port `8082`) and health indicators on API server (`port 8085` local dev / Cloud port `8080`).
- **Database:** Migrate Prisma SQLite (`apps/api/prisma/schema.prisma`) models to Serverpod ORM `.spy.yaml` models backed by PostgreSQL 16 (local Docker on port `8092`; Serverpod Cloud managed PostgreSQL when provisioned).
- **Redis:** Native TCP/TLS Redis in Dart via Serverpod `RedisController` (local Docker on port `8093`; dedicated Upstash TLS Redis on port `6379` when provisioned) + `@upstash/redis` & `@upstash/ratelimit` in Next.js gateway (`apps/web/src/lib/redis.ts`, `ratelimit.ts`).
- **Rollback Safety:** Express (`apps/api`) and SQLite (`dev.db`) remain intact for explicit `BACKEND_PROVIDER=legacy` rollback, while `BACKEND_PROVIDER=serverpod` never silently falls back to Express.

---

## 2. Port Allocation (Zero Conflict with ScamSathi AI)

| Service | ScamSathi AI (Untouched) | AeroPool Serverpod (Dedicated) |
|---|---|---|
| Docker PostgreSQL | `scamsathi_server-postgres-1` (`8090:5432`) | `aeropool_server-postgres-1` (`8092:5432`) |
| Docker Redis | `scamsathi_server-redis-1` (`8091:6379`) | `aeropool_server-redis-1` (`8093:6379`) |
| Test Postgres / Redis | `9090` / `9091` | Embedded Serverpod test PG / `9093` |
| Serverpod API / Health | `8080` | `8085` |
| Serverpod Insights | `8081` | `8086` |
| Serverpod Web / REST | `8082` | `8084` |
| Next.js Frontend/Gateway | `3000` | `3000` |

---

## 3. Phased Execution Plan

1. **Phase 00-03:** Protect `main`, create `feature/serverpod-integration`, audit codebase, produce baseline docs.
2. **Phase 04 & 08:** Scaffold `backend/aeropool`, isolate Docker ports/volumes, create 13 PostgreSQL `.spy.yaml` models matching Prisma schema, run `serverpod generate` & `serverpod create-migration`, apply migrations & seed deterministic demo fixtures (`SUCCESSFUL_POOL`, `NO_MATCH_FALLBACK`, City Rides catalog/drivers).
3. **Phase 05-07:** Verify Upstash CLI (confirm `Scam_Saathi` untouched and note free-tier 1-DB limit blocker for second cloud DB), install `@upstash/redis` & `@upstash/ratelimit` in `apps/web`, implement `redis.ts` & `ratelimit.ts`, configure `.env.example` and local env files.
4. **Phase 09-17:** Port all pure domain engines & transactional workflows to Dart:
   - `ServiceAuthentication` + Bearer session lookup
   - `RedisBackend` + `RateLimitService` (rate limiting, AI daily quota, `flights`/`routes`/`pools` cache with invalidation, `429`/`503` fail-closed guards)
   - `FlightService`, `MatchingEngine`, `FareEngine`, `GuaranteeEngine`, `CityRideService`, `AeroBotService`, `SeedService`
   - Transactional PostgreSQL row locking (`FOR UPDATE` / atomic updates) for last-seat concurrency & `Idempotency-Key` city bookings
   - Custom REST routes matching existing `/api/v1/*` contracts + `/`, `/health`, `/ready`
5. **Phase 18-21:** Wire Next.js BFF gateway (`/api/v1/[...path]`, `/api/health`, `/api/chat`), preserve `scripts/build-mobile.mjs` static export by omitting server `/api` during mobile packaging, execute Dart tests, Vitest parity tests, concurrency tests, security checks, and full Playwright E2E with Express turned OFF.
6. **Phase 22-32:** Prepare `scloud.yaml`, `.scloudignore`, verify Cloud readiness, generate complete documentation suite, and stage clean commit on `feature/serverpod-integration` (stopping before unauthorized Cloud project creation, Upstash paid upgrade, GitHub push, or Vercel production overwrite).
