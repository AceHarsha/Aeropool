# AeroPool API Parity Matrix

All browser-facing requests call Next.js same-origin `/api/v1/*`, `/api/chat`, and `/api/health`. In `BACKEND_PROVIDER=serverpod` mode, Next.js verifies distributed Upstash rate limits (when configured) and forwards authenticated requests (`X-Internal-Secret`) to Serverpod without silent fallback to Express.

| Method | Path | Auth (`User` + `Internal`) | Legacy Status | Serverpod Route & Parity Contract |
|---|---|---|---|---|
| `GET` | `/` & `/index.html` | Public | N/A | Serverpod project landing page linking to Vercel app |
| `GET` | `/health` | Public | Express `/health` | Serverpod service & runtime limits JSON (`200 OK`) |
| `GET` | `/ready` | Public | N/A | Verifies Postgres + Native Redis (`200 ready` / `503 degraded`) |
| `GET` | `/api/health` | Public | N/A | Next.js gateway readiness summarizing `backendProvider`, `serverpodReady`, `redisRestConfigured` |
| `POST` | `/api/v1/auth/mock-login` | Gateway Secret | `200 OK` | Issues `mock_session_<userId>` & upserts simulated verified demo user |
| `POST` | `/api/v1/auth/guest` | Gateway Secret | `200 OK` | Creates `UNVERIFIED` City Rides guest user |
| `GET` | `/api/v1/auth/me` | Bearer + Secret | `200 OK` / `401` | Returns persisted user profile |
| `PATCH` | `/api/v1/users/me/preferences` | Bearer + Secret | `200 OK` | Updates gender preference, luggage size, destination zone |
| `GET` | `/api/v1/destinations` | Bearer + Secret | `200 OK` | Returns cached/static airport destination zones |
| `POST` | `/api/v1/flights/sync` | Bearer + Secret | `200 OK` / `404` | Normalizes flight, returns 25m pickup buffer & T-45 cutoff (`MOCK`) |
| `POST` | `/api/v1/trips/plan` | Bearer + Secret | `201 Created` / `403` | Requires `VERIFIED`, evaluates T-45 eligibility, creates `Trip` |
| `GET` | `/api/v1/pools/available` | Bearer + Secret | `200 OK` | Runs Dart `MatchingEngine` + `FareEngine`, returns ranked matches |
| `POST` | `/api/v1/pools/create` | Bearer + Secret | `201 Created` | Transactional pool creation + creator `PoolMember` |
| `GET` | `/api/v1/pools/:id` | Bearer + Secret | `200 OK` / `404` | Returns pool, members summary, compatibility & trust checklist |
| `POST` | `/api/v1/pools/:id/join` | Bearer + Secret | `200 OK` / `400/403/409` | Atomic `SELECT ... FOR UPDATE` transaction preventing last-seat overbooking & enforcing women-only |
| `GET` | `/api/v1/pools/:id/fare-split` | Bearer + Secret | `200 OK` | Authoritative integer-paise fare split details |
| `GET` | `/api/v1/pools/:id/guarantee-status` | Bearer + Secret | `200 OK` / `404` | Evaluates T-45 cutoff & idempotently creates fallback offers |
| `POST` | `/api/v1/pools/:id/confirm` | Bearer + Secret | `200 OK` | Confirms member seat & transitions pool to `CONFIRMED` when `>= 2` |
| `POST` | `/api/v1/pools/:id/leave` | Bearer + Secret | `200 OK` | Transactional leave + recalculates remaining member shares |
| `POST` | `/api/v1/fallback/:offer_id/accept` | Bearer + Secret | `200 OK` / `404` | Accepts offer atomically, declines sibling offers, generates reference |
| `POST` | `/api/v1/demo/scenario` | Gateway Secret | `200 OK` | Re-seeds `SUCCESSFUL_POOL` or `NO_MATCH_FALLBACK` & clears flight/pool caches |
| `POST` | `/api/v1/demo/advance-clock` | Gateway Secret | `200 OK` | Advances `DemoClockState` & evaluates guarantees across members/trips |
| `POST` | `/api/v1/demo/reset` | Gateway Secret | `200 OK` | Resets airport demo fixtures to `SUCCESSFUL_POOL` |
| `GET` | `/api/v1/demo/status` | Gateway Secret | `200 OK` | Returns `mock_now`, `active_scenario`, `is_clock_advanced` |
| `GET` | `/api/v1/rides/vehicle-types` | Gateway Secret | `200 OK` | Lists 5 city ride vehicles (`BIKE`, `AUTO`, `CAB_MINI`, `CAB_SEDAN`, `CAB_SUV`) |
| `GET` | `/api/v1/rides/locations` | Gateway Secret | `200 OK` | Searchable Delhi NCR locations (`?q=`) |
| `POST` | `/api/v1/rides/estimate` | Gateway Secret | `200 OK` / `400` | Calculates distance & expiring 10-min `RideQuote` |
| `POST` | `/api/v1/rides/book` | Bearer + Secret | `201 Created` / `409` | Atomic booking with `Idempotency-Key`, expiring quote check, authoritatively computed fare |
| `GET` | `/api/v1/rides/history` | Bearer + Secret | `200 OK` | User's owned city rides, airport pools, accepted fallbacks |
| `GET` | `/api/v1/rides/:id` | Bearer + Secret | `200 OK` / `404` | Ownership-checked ride booking detail |
| `POST` | `/api/v1/rides/:id/cancel` | Bearer + Secret | `200 OK` / `409` | Ownership-checked cancel releasing driver if assigned |
| `POST` | `/api/v1/rides/:id/rate` | Bearer + Secret | `200 OK` / `409` | Ownership-checked rating (`1..5`) for `COMPLETED` rides |
| `POST` | `/api/v1/demo/rides/:id/advance` | Bearer + Secret | `200 OK` / `403/409` | Demo-only lifecycle stage advancement & simulated driver assignment |
| `POST` | `/api/chat` & `/api/v1/chat` | Gateway Secret | `200 OK` / `429/400` | AeroBot orchestration in Dart (Gemini live if key present + deterministic fallback) |
| `GET` | `/api/v1/energy/monthly-bill` | Public / Node | `200 OK` | Handled natively in Node/Next.js for Graftcode `.NET WebSocket` |
