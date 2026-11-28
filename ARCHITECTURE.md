# AeroPool Architecture Documentation

## 1. System Overview
AeroPool is an intelligent, flight-synced airport ride-pooling and city mobility platform built for the India market. It connects verified co-travellers landing on the same flight corridor, pools their cab rides to achieve up to 65% cost savings (e.g. ₹1,000 solo cab to ₹350/person in a 3-person pool), and guarantees a reliable fallback (solo cab or airport shuttle) if no pool confirms by T-45 minutes before flight arrival.

The platform also includes **City Rides** for everyday point-to-point urban transit (cab, motorcycle, auto-rickshaw) without requiring flight information, a **Demo Control Center** with a controllable simulated clock, and **AeroBot**, an AI conversational booking assistant.

---

## 2. Monorepo Structure

```
Aeropool/
├── apps/
│   ├── api/                     # Express REST backend with Prisma ORM
│   │   ├── prisma/              # SQLite schema & seed scripts
│   │   ├── src/
│   │   │   ├── controllers/     # Route handlers (auth, pools, flights, trips, city rides, demo)
│   │   │   ├── middleware/      # Auth, CORS, validation, error handler
│   │   │   ├── services/        # Matching engine, fare engine, guarantee engine, clock service
│   │   │   ├── app.ts           # Express application factory
│   │   │   └── server.ts        # HTTP listener (port 4000)
│   │   └── package.json
│   └── web/                     # Next.js 14 App Router frontend
│       ├── src/
│       │   ├── app/             # App Router pages and layouts
│       │   │   ├── layout.tsx   # Root layout (Provider, DemoTopBar, Header, MobileShell)
│       │   │   ├── page.tsx     # Landing page (Airport Pool & City Rides)
│       │   │   ├── login/       # Authentication & simulated verification
│       │   │   ├── demo/        # Demo Control Center & deterministic scenario switcher
│       │   │   ├── city/        # City Rides booking & vehicle selection
│       │   │   ├── rides/       # Booking history & active ride tracking
│       │   │   ├── activity/    # System event audit log
│       │   │   ├── profile/     # User profile & backend connection settings
│       │   │   ├── trip/        # Airport pool onboarding (flight sync, preferences)
│       │   │   ├── pools/       # Pool match discovery & live fare splitting
│       │   │   ├── guarantee/   # T-45 departure guarantee & fallback offers
│       │   │   ├── booking/     # Pool seat confirmation
│       │   │   ├── energy/      # Graftcode Energy Price Service integration
│       │   │   └── api/chat/    # AeroBot AI Assistant backend endpoint
│       │   ├── components/      # UI components (pools, city, common, trust, chatbot)
│       │   └── lib/
│       │       ├── api.ts       # Type-safe API client with automatic failover
│       │       ├── context.tsx  # React Context state provider with localStorage sync
│       │       └── aerobot.ts   # AI booking chatbot engine & rule-based parser
│       └── package.json
├── packages/
│   └── shared/                  # Shared TypeScript models, Zod schemas, constants
├── dist/android/                # Generated Android APK artifacts
└── tests/                       # Automated Vitest integration and unit tests
```

---

## 3. Frontend Routes & Component Tree

| Route | Primary Component | Purpose |
|---|---|---|
| `/` | `HomeScreen` | Hero section, service selection (Airport Pool vs City Rides), trust metrics, value proposition |
| `/login` | `LoginScreen` | 1-click seeded demo profiles (Aarav, Neha, Riya) and corporate email verification |
| `/demo` | `DemoControlScreen` | Deterministic demo switcher (Successful Pool vs Fallback), +15m / +45m / T-45 clock controls |
| `/city` | `CityBooking` | City transit booking (Cab, Bike, Auto), instant pricing quotes, simulated driver assignment |
| `/rides` | `CityRidesHistory` | Active ride tracking with simulation controls, past pool & city bookings |
| `/activity` | `CityActivity` | Timestamped transaction and status transition log |
| `/profile` | `Profile` | User verification badge, simulated session control, backend URL config, Graft Energy link |
| `/trip/new` | `TripSetupScreen` | Flight corridor selection, baggage size, reciprocal gender preference |
| `/trip/flight` | `FlightStatusCard` | Flight schedule preview, baggage claim buffer (25 min), T-45 cutoff status |
| `/pools` | `PoolMatchScreen` | Discovered compatible pools, compatibility score (0-100), savings breakdown |
| `/pools/[id]` | `PoolDetail` | Co-traveller trust badges, luggage fit, route waypoint preview |
| `/pools/[id]/review` | `PoolReview` | Terms acceptance, demo disclosure, seat reservation |
| `/booking/confirmation` | `BookingConfirmationScreen` | Confirmed pool pass, pickup gate directions, live fare split |
| `/guarantee/fallback` | `FallbackScreen` | Solo cab (₹900) and airport shuttle (₹450) guaranteed fallback options |
| `/energy` | `EnergyPage` | Graftcode EnergyPriceService live calculation integration |

---

## 4. State Flow & Auth Session Architecture

### Authentication & Session Lifecycle
```
[ User Action on /login ]
   │
   ├─► Click Seeded Profile (Aarav / Neha / Riya) OR Submit Work Email
   │
   ▼
[ api.mockLogin() ]
   │
   ├─► Calls POST /api/v1/auth/mock-login
   │   (Validates via Zod MockLoginSchema, finds or creates user in SQLite/memory)
   │
   ▼
[ Session Storage ]
   ├─► localStorage['aeropool_token'] = session_token
   ├─► localStorage['aeropool_user']  = JSON.stringify(user)
   └─► AeroPoolContext.setUser(user)
   │
   ▼
[ Router Navigation ]
   └─► Redirects to /trip/new (for airport pool) or /city (for city rides)
```

### Context & Persistence Layer (`AeroPoolContext`)
- **SSR Safe Guards**: Initial state is hydrated in `useEffect` on client mount to prevent SSR hydration mismatches.
- **Auto-Sync to LocalStorage**: State changes for `user`, `flight`, `tripId`, `activePoolId`, and `activeBooking` automatically sync to `localStorage`.
- **Clock Synchronization**:
  - Polling interval periodically checks `/api/v1/demo/status` for backend mock clock updates.
  - Client-side seconds ticker advances the displayed IST time every 1,000ms with timezone `Asia/Kolkata`.

---

## 5. Responsive Design Architecture
- **Mobile (`< 768px`)**: Single-column vertical layout with fixed bottom navigation tab bar.
- **Tablet (`768px - 1199px`)**: Centered 2-column grid layout with expanded navigation and accessible touch targets.
- **Desktop (`>= 1200px`)**:
  - Full-width top header with integrated navigation (Home, My Rides, Activity, Profile, Demo Controls).
  - Bottom tab bar hidden.
  - Multi-column layouts: Hero split with service cards on Home, 2-column split on Login (Profile cards + Trust panel), side-by-side list/detail view for Rides and Activity, and Form + Route preview for City Rides.
  - Centered `max-w-7xl` container without artificial mobile letterboxing.

---

## 6. AeroBot AI Booking Assistant Architecture
- **Floating Launcher**: Bottom-right floating badge on desktop, responsive bottom sheet on mobile.
- **Intent & Slot Filling Engine**:
  - Conversational parameter extraction (mode, flight number, pickup, drop, luggage, gender preference, vehicle).
  - Quick-reply chips for prompt responses.
- **Real App Function Calling**:
  - `search_pools`: Fetches active compatible pools.
  - `get_fare_estimate`: Calculates route fares and split savings.
  - `create_booking`: Confirms airport pool or city ride with immediate updates in `/rides`.
  - `cancel_booking`: Cancels active rides with event recording.
  - `explain_t45_guarantee`: Explains T-45 cutoff and fallback rules.
- **Dual Engine Execution**:
  - Server-side route `/api/chat` with Gemini/Claude tool-calling when API key is configured.
  - Built-in deterministic rule-based fallback when offline or no API key is set, guaranteeing 100% demo availability.
