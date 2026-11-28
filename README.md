# AeroPool ✈️🚕

> **Your airport arrival, sorted before you land.**  
> *Flight-synced, identity-verified co-traveller pooling that guarantees a ride even if no match is found.*  
> Built for **PromptWars x Echo Engineer's AI VIBEATHON 2026** (Final Round Prototype).

---

## 🎯 Executive Summary & Value Proposition

Airport arrivals in Indian metro cities frequently entail **fare shock** (₹1,000–₹1,500 solo cab rides), **uncertain waiting times**, and **safety/trust hesitation** when sharing rides with unknown strangers.

Traditional ride-hailing begins *after* you land, when queues are long and surge pricing is active. **AeroPool reframes airport transportation as an advance arrival plan formed before flight departure:**

1. **FlightSync (F01):** Resolves flight arrival times and computes a realistic **25-minute baggage-claim buffer** so travellers are matched by pickup-ready readiness rather than raw wheels-down time.
2. **VerifiedPool & TrustPanel (F02, F06):** Verifies professional identities (simulated LinkedIn / corporate email), validates declared luggage capacity against vehicle constraints, and respects reciprocal gender comfort preferences (`ANY`, `SAME_GENDER`, `WOMEN_ONLY`).
3. **PoolRadar (F03):** Matches travellers landing within a strict **30-minute arrival window** heading to compatible destination corridors (e.g., Delhi IGI T3 to Gurugram Cyber City).
4. **LiveFareSplit (F04):** Authoritative backend pricing splits standard fares deterministically. A ₹1,000 solo ride drops to **₹350 per person** in a 3-passenger pool (**65% savings**).
5. **DepartureGuarantee (F05):** A hard decision deadline at **T-45 minutes before outbound flight departure**. If no pool confirms before cutoff, automated fallback offers (discounted solo cab at ₹900, shuttle at ₹450) are instantly available so travellers never get stranded.
6. **DemoControlCenter (F07):** Controllable server mock clock, instant scenario toggling, and fixture resets for live judging.

---

## 🏗️ Architecture & Monorepo Structure

```
aeropool/
├── apps/
│   ├── api/                     # Express REST backend + Prisma ORM + SQLite
│   │   ├── prisma/              # Schema, migrations, deterministic seeds
│   │   └── src/
│   │       ├── controllers/     # Auth, flights, trips, pools, fallback, demo
│   │       ├── services/        # Matching, fare engine, guarantee, clock
│   │       └── middleware/      # Auth, Zod validation, error handling
│   └── web/                     # Next.js 14 App Router (mobile-first PWA)
│       ├── src/app/             # 10 screens (welcome, login, setup, radar, review...)
│       ├── src/components/      # TrustPanel, FlightStatusCard, GuaranteeShield...
│       └── src/lib/             # Typed API client, session context
├── packages/
│   └── shared/                  # Domain schemas, TypeScript types, constants
├── tests/                       # Vitest business rules and API integration suite
└── docs/                        # Architecture & judge presentation notes
```

---

## 🚀 Quick Start Guide

### Prerequisites
- **Node.js** >= 18 (Tested on v26)
- **npm** >= 9

### 1. Install Dependencies
```bash
npm install
```

### 2. Configure Environment
```bash
cp .env.example .env
cp .env.example apps/api/.env
```

### 3. Initialize & Seed Database
```bash
npm run db:migrate
npm run db:seed
```

### 4. Run Development Servers
```bash
npm run dev
```
- **Web Interface:** [http://localhost:3000](http://localhost:3000)
- **API Server:** [http://localhost:4000/api/v1](http://localhost:4000/api/v1)

---

## 🧪 Automated Testing & Verification

AeroPool includes 31 automated tests covering 100% of the required business rules and API workflows:

```bash
# Run all unit and integration tests
npm run test

# Run TypeScript typechecks across all workspaces
npm run typecheck

# Full production build test
npm run build
```

### Test Suite Highlights:
- **Pricing:** 1-passenger (₹1,000), 2-passenger (₹500), 3-passenger (₹350, 65% savings), 4-passenger (₹275, 72.5% savings), integer paise remainder consistency.
- **Flight & Timing:** 25-minute baggage claim buffer, T-45 outbound departure cutoff, cross-midnight flights.
- **Matching Hard Constraints:** Arrival window (<=30 min eligible, >30 min rejected), airport equality, destination corridors, luggage units (<=6 max capacity), reciprocal gender preferences, unverified traveller rejection.
- **Guarantee State Transitions:** `PROTECTED` -> `POOL_CONFIRMED` on confirmation; `PROTECTED` -> `FALLBACK_OFFERED` on clock advance past cutoff; fallback offer idempotency.

---

## ⏱️ Judge Demonstration Scripts

### Script A: 85-Second Successful Pooling Journey

| Time | Screen | Action | Key Talking Point |
|---|---|---|---|
| **00:00 - 00:10** | `WelcomeScreen` (`/`) | Tap **Get Started** | *"AeroPool arranges your airport arrival before your flight takes off."* |
| **00:10 - 00:20** | `LoginScreen` (`/login`) | Tap **Aarav Sharma** (1-click mock LinkedIn) | *"Trust-first identity verification recorded before joining any vehicle."* |
| **00:20 - 00:32** | `TripSetupScreen` (`/trip/new`) | Select Flight AP101, Delhi IGI, Cyber City, Medium Luggage. Tap **Sync My Flight** | *"FlightSync calculates pickup-ready time (+25 min baggage buffer) rather than raw landing time."* |
| **00:32 - 00:44** | `PoolRadarScreen` (`/pools`) | Tap **View Pool** on top Cyber City card | *"Matching engine finds verified passengers landing within 30 mins heading in the same direction."* |
| **00:44 - 00:56** | `PoolDetailScreen` (`/pools/[id]`) | Review **TrustPanel** and tap **Join This Pool** | *"All safety checks pass: identity verified, luggage fits sedan capacity, gender comfort satisfied."* |
| **00:56 - 01:10** | `FareGuaranteeScreen` (`/pools/[id]/review`) | Review split fare & guarantee card | *"Solo fare was ₹1,000. With 3 travellers, it is ₹350 each (65% savings), backed by Departure Guarantee."* |
| **01:10 - 01:25** | `BookingConfirmationScreen` (`/booking/confirmation`) | Tap **Confirm My Seat** | *"Booking confirmed with Terminal 3 pickup reference and zero arrival anxiety."* |

---

### Script B: 25-Second Fallback Guarantee Demonstration

1. Open **Demo Control Center** (`/demo`) and click **Scenario B: Fallback Guarantee**.
2. Automatically logs in as **Neha Kapoor** (AP999, Delhi to Noida Sector 18, 0 compatible pools).
3. Status is **`PROTECTED`** before cutoff.
4. Click **Pass T-45 (+76m)**: Server advances simulated clock past T-45 before departure.
5. Guarantee engine detects unmatched deadline and triggers **`FALLBACK_OFFERED`**.
6. View `/guarantee/fallback`: Discounted Solo Cab (₹900) & Airport Shuttle (₹450) appear.
7. Click **Reserve Fallback**: Reservation confirmed (`FALLBACK-CAB-...`), status becomes **`FALLBACK_ACCEPTED`**.

---

## 🛡️ Product Integrity & Simulation Disclaimers

In compliance with hackathon prototype rules:
- **Real Capabilities:** SQLite persistence, deterministic rule-based matching, compatibility scoring, vehicle luggage math, dynamic paise-accurate fare split, and server-side clock evaluation.
- **Simulated Capabilities:** Airline feeds, corporate SSO/LinkedIn OAuth, and cab dispatch reservations are simulated demo workflows clearly labeled throughout the UI. No live payment is charged.

---

## 📜 Available NPM Scripts

- `npm run dev`: Concurrently runs Express API (:4000) and Next.js Web (:3000).
- `npm run build`: Compiles shared library, API backend, and Next.js static pages.
- `npm run test`: Executes Vitest test suite.
- `npm run typecheck`: Runs TypeScript compiler across all workspaces.
- `npm run db:migrate`: Pushes Prisma schema to local SQLite database.
- `npm run db:seed`: Seeds deterministic flights, users, and scenarios relative to current clock.

## Android APK and City Rides expansion

The installable debug APK is **`dist/android/AeroPool-debug.apk`**. Its Android package is `com.aeropool.app`, version `1.0.0`. See [ANDROID_BUILD_GUIDE.md](ANDROID_BUILD_GUIDE.md) for transfer, installation, LAN backend connectivity, native build steps, migrations and QA.

Home now offers **Airport Pool** and **City Rides**, with Home / My Rides / Activity / Profile navigation. The original FlightSync, VerifiedPool, PoolRadar, LiveFareSplit, TrustPanel, departure guarantee, successful-pool and fallback demonstrations remain. The website's dynamic pool routes remain supported; Android bundles equivalent static client routes.

City Rides supports Bike, Auto Rickshaw, Mini, Sedan and SUV without flight or corporate onboarding. Guest users can search seeded locations or enter an address, compare estimates, choose cash/mock UPI, and book a simulated ride. Driver assignment, ordered demo stages, cancellation confirmation, database-backed history, ratings, future scheduling, ride-again and local Home/Work/favorite shortcuts are included. No actual transport or payment is arranged.

The backend adds `/api/v1/auth/guest`, all requested `/api/v1/rides/*` endpoints, and demo-only `/api/v1/demo/rides/:id/advance`. Quotes, tariffs and status events persist alongside bookings, drivers and locations. Server-side fare calculations, booking transactions, user-scoped idempotency keys, availability checks and ownership validation protect the new workflow. Seeded route estimates and custom-address illustrative distances are labeled explicitly.

Additional commands:

```bash
npm run db:seed:city  # add/update missing City fixtures without deleting records
npm test             # 44 tests against an isolated temporary database
npm run typecheck
npm run build
NEXT_PUBLIC_API_BASE_URL=http://YOUR_MAC_IP:4000/api/v1 npm run android:build
```

This APK defaults to the Mac's LAN API at `http://10.16.200.224:4000/api/v1`. Keep the backend running and the phone on the same network, or use **Profile → Backend connection** to test/save another reachable backend address. The client is bundled locally, but bookings require the API. No hosted production backend or real dispatch integration is included. Mock login remains a demonstration system.

The source and original database were backed up before migration. Tests do not reset the live database. Airport scenario resets now preserve City Rides histories and user records. The additive SQL migration is included under `apps/api/prisma/migrations`; existing PascalCase table names are intentionally retained.
