# AeroPool Architecture Documentation (Option A — Hybrid Serverpod Architecture)

## 1. System Overview

AeroPool is a flight-synced airport ride-pooling and everyday city mobility platform built for India. Its production architecture follows **Option A (Hybrid Architecture)**:

- **Next.js 14 Frontend & BFF Gateway (`apps/web`):** Preserves the full React/Tailwind UI, Capacitor Android export, and Graftcode `/energy` calculator while proxying `/api/v1/*`, `/api/chat`, and `/api/health` through server-side Next.js Route Handlers backed by `@upstash/ratelimit` + `@upstash/redis` and authenticated with `X-Internal-Secret`.
- **Serverpod 4.2.0 Backend (`backend/aeropool/aeropool_server`):** Executes all authoritative domain rules in Dart (`MatchingEngine`, `FareEngine`, `GuaranteeEngine`, `FlightService`, `CityRideService`, `AeroBotService`, `ServiceAuthentication`, `AeroRedisService`) over Relic WebServer (`port 8084`) and Health Probes (`port 8085`).
- **PostgreSQL 16 (Serverpod ORM):** Stores `13` relational tables (`aero_user`, `flight`, `pool`, `pool_member`, `trip`, `fallback_offer`, `demo_clock_state`, `ride_location`, `ride_driver`, `ride_vehicle`, `ride_quote`, `ride_booking`, `ride_status_event`) with row-level `FOR UPDATE` seat locks and idempotency keys.
- **Redis (`AeroRedisService` + Upstash):** Native TCP/TLS Redis in Serverpod handles atomic Lua `INCR + EXPIRE` API/AeroBot rate limiting and bounded-TTL corridor/flight caching (`aeropool:<env>:*`).

---

## 2. Request & Data Flow Diagram

```text
Browser / Mobile App
   │ HTTPS (Same-origin JSON, Bearer ap_tok_<userId>.<exp>.<sig>)
   ▼
Next.js API Gateway (/api/v1/[...path], /api/chat, /api/health)
   ├── Upstash Redis REST Rate Limit (slidingWindow via @upstash/ratelimit)
   ├── Local Node Route: /api/v1/energy/monthly-bill (Graftcode WebSocket)
   └── Authenticated Proxy (X-Internal-Secret) ──▶ Serverpod WebServer (:8084)
                                                     ├── ServiceAuthentication (SHA-256 constant-time + HMAC sessions)
                                                     ├── AeroRedisService (Native TCP/TLS Lua INCR+EXPIRE + Cache)
                                                     ├── MatchingEngine & FareEngine (Integer paise + WOMEN_ONLY)
                                                     ├── GuaranteeEngine & ClockService (T-45 + Demo Reset)
                                                     ├── CityRideService (8x8 distance matrix + atomic bookings)
                                                     └── PostgreSQL 16 (Serverpod ORM + FOR UPDATE locks)
```

---

## 3. Preserved UI Routes & Rollback

All UI routes (`/`, `/login`, `/trip/new`, `/trip/flight`, `/pools`, `/pools/[id]`, `/pool-detail`, `/pool-review`, `/booking/confirmation`, `/guarantee/fallback`, `/city`, `/rides`, `/activity`, `/demo`, `/profile`, `/energy`) and Capacitor Android static export (`scripts/build-mobile.mjs`) remain intact. Legacy Express + SQLite (`apps/api`) remains untouched for explicit `BACKEND_PROVIDER=legacy` rollback.
