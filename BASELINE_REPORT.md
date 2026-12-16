# AeroPool Baseline Audit Report

- **Date:** 2026-12-17
- **Repository:** `https://github.com/AceHarsha/Aeropool`
- **Baseline Commit (`main`):** `4a9115e32dac868278eb9345313b3fee62a3e2ca`
- **Target Migration Branch:** `feature/serverpod-integration`
- **Existing Frontend URL:** `https://aeropool-orcin.vercel.app/`

---

## 1. Environment & Toolchain Inventory

| Component | Version / Status | Source |
|---|---|---|
| Operating System | macOS (`macos_arm64`) | Pre-installed |
| Git | `2.54.0` | Apple Git-157 |
| Node.js | `v26.13.1` | Homebrew |
| npm | `11.20.0` | Homebrew |
| Dart SDK | `3.14.4` (stable) | Pre-installed (`$HOME/.pub-cache/bin` + Homebrew) |
| Serverpod CLI | `4.2.0` | Reused from ScamSathi setup |
| Serverpod Cloud CLI (`scloud`) | `1.7.0` (`harshvardhan6282@gmail.com`) | Reused |
| Docker Engine / Compose | `29.10.2` / `5.8.1` | Running (`scamsathi_server-*` active on 8090/8091) |
| Upstash CLI | `1.9.0` (authenticated via `$HOME/.config/upstash/config.json`) | Existing free DB: `Scam_Saathi` (`ap-south-1`, free-tier limit 1/1) |

---

## 2. Current Monorepo Structure

- `apps/web/` — Next.js 14 App Router (`14.2.24` / built `14.2.35`), React 18, TypeScript, Tailwind CSS, Lucide icons, Capacitor 7.6.11 Android packaging, Graftcode `@graft/nuget-energypriceservice@1.2.0`.
- `apps/api/` — Legacy Express 4 + TypeScript backend on port `4000`, using Prisma (`6.4.1`) + SQLite (`apps/api/prisma/dev.db`).
- `packages/shared/` — `@aeropool/shared` Zod validation schemas, TypeScript DTOs, constants (`AIRPORTS`, `DESTINATION_ZONES`, `CITY_VEHICLE_TYPES`, `CITY_LOCATIONS`, `FALLBACK_OPTIONS`, `RULES`, `LUGGAGE_UNITS`).
- `scripts/` — `test.mjs`, `build-mobile.mjs`, `build-android.sh`, `qa-web.mjs`, `qa-android.mjs`.
- `tests/` — Vitest suites (`business-rules.test.ts`, `api-integration.test.ts`, `city-rides.test.ts`, `aerobot.test.ts`, `graft-energy.test.ts`) + `e2e-playwright.mjs`.

---

## 3. Baseline Test Results (Captured Prior to Migration)

Executed `node scripts/test.mjs` against ephemeral SQLite test DB:
- `tests/graft-energy.test.ts`: **1 passed** (live Graft WebSocket calculation `88.4, 1.4, 23`)
- `tests/city-rides.test.ts`: **13 passed**
- `tests/api-integration.test.ts`: **11 passed**
- `tests/business-rules.test.ts`: **20 passed**
- `tests/aerobot.test.ts`: **6 passed**
- **Total:** **5 / 5 test files passed (51 / 51 tests passed)**.

---

## 4. Audited Frontend Screens & Navigation

| Route | Screen | Core Capabilities |
|---|---|---|
| `/` | Home | Dual mode entry (`Airport Pool`, `City Rides`), IST clock, DemoTopBar, RidePreview, AeroBot |
| `/login` | Sign in & Verify | 1-click seeded demo profiles (Aarav, Neha, Riya) + easy email login (including Gmail) |
| `/trip/new` | Step 1 Trip Setup | Flight input (`AP101`/`AP102`/`AP103`/`AP999`), airport, zone, luggage, gender comfort filter |
| `/trip/flight` | Step 2 FlightSync | Synced arrival + 25-min baggage buffer + T-45 GuaranteeShield |
| `/pools` | Step 3 PoolRadar | Ranked pool matches, empty state, Create Private Pool, GuaranteeShield |
| `/pools/[id]` & `/pool-detail` | Step 4 Pool Detail | Co-traveller trust checklist (`TrustPanel`), Join Pool reservation |
| `/pools/[id]/review` & `/pool-review` | Step 5 Fare & Guarantee | Dynamic `FareSplitCard`, `GuaranteeShield`, confirmation checkboxes & `Confirm My Seat` |
| `/booking/confirmation` | Step 6 Confirmation | Booking reference, simulated pickup instructions, savings summary |
| `/guarantee/fallback` | Fallback Guarantee | `DISCOUNTED_SOLO_CAB` (₹900) and `SHARED_AIRPORT_SHUTTLE` (₹450) reservation workflow |
| `/city` | City Rides | Searchable Delhi NCR locations, geolocation hook, 5 vehicles (Bike, Auto, Mini, Sedan, SUV), quote & book |
| `/rides` | My Rides | Track city rides, advance demo ride lifecycle, cancel/rate, view airport pools & fallbacks |
| `/activity` | Activity Log | Reuses ride history audit trail |
| `/demo` | Demo Control Center | Mock IST clock (`+15m`, `+45m`, `Pass T-45`), Scenario A/B selector, Reset |
| `/profile` | Profile & Settings | Identity badge, sign out, native Android backend URL tester, link to `/energy` |
| `/energy` | Energy Calculator | Graftcode `BillingLogic.calculateMonthlyBill` live demo |

---

## 5. Security & Integrity Findings in Baseline

1. **Client-side error swallowing (`apps/web/src/lib/api.ts`)**: `request()` previously fell back to `handleMockFallback()` even on HTTP 4xx/5xx JSON errors from a live backend. In Serverpod hybrid mode, authoritative `400/401/403/409/429/503` responses must never be replaced with fake `200` responses.
2. **Legacy `mock_session_<userId>` tokens**: Needs careful distinction between end-user session auth (`Authorization: Bearer`) and server-to-server gateway auth (`X-Internal-Secret`) so browsers cannot bypass Serverpod security or mint elevated roles, while preserving seamless demo UX.
3. **Simulated vs Live Disclaimers**: All flight data, identity checks, city drivers, cab bookings, and deterministic AeroBot fallback remain explicitly marked as simulated.
