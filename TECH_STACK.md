# AeroPool Verified Technology Stack

| Layer | Technology | Verified Version | Purpose |
|---|---|---|---|
| **Web Frontend & BFF Gateway** | Next.js / React / TypeScript | `14.2.35` / `18.3.1` / `5.7.3` | Responsive UI, Tailwind CSS, same-origin `/api/v1/*`, `/api/chat`, `/api/health` |
| **Backend Runtime & Framework** | Dart SDK / Serverpod | `3.14.4` / `4.2.0` | Relic WebServer (`8084`), Health Server (`8085`), ORM, matching, pricing, guarantee, transactions |
| **Primary Database** | PostgreSQL (`serverpod/postgres:16`) | `16` | Persistent relational storage (`13` domain tables + Serverpod system tables), `FOR UPDATE` locking |
| **Cache & Rate Limiting** | Redis (`redis:6.2.6` / Upstash) | `6.2.6` / `@upstash/redis` + `@upstash/ratelimit` | Atomic Lua rate limits, AeroBot daily quotas, flight/route/search caching |
| **AI Assistant** | Google Gemini API + Deterministic NLU | `gemini-2.5-flash` | AeroBot slot extraction, T-45 explanation, injection guardrails, simulation fallback |
| **Mobile Packaging** | Capacitor Android (`com.aeropool.app`) | `7.6.11` | Static mobile bundle export (`scripts/build-mobile.mjs` -> `apps/web/out`) |
| **External Demo Widget** | Graftcode NuGet Microservice | `@graft/nuget-energypriceservice@1.2.0` | Live WebSocket green energy monthly bill calculation on `/energy` |
| **Testing & QA** | `dart test`, Vitest, Playwright | `dart test` / `3.2.7` / `1.65.1` | Unit, integration, security, concurrency, and headless browser E2E checks |
| **Legacy Fallback** | Express / Prisma / SQLite | `4.21.2` / `6.4.1` | Preserved intact for explicit `BACKEND_PROVIDER=legacy` rollback |
