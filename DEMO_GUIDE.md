# AeroPool Judge Demonstration Guide

Estimated walkthrough time: **~2 minutes**.

## Scenario 1: Primary Airport Pooling (Aarav AP101, 65% Savings)
1. Open `http://localhost:3000/` (`https://aeropool-orcin.vercel.app/`). Confirm live IST clock and `Airport Pool` + `City Rides` cards.
2. Click **Get Started** -> `/login`. Tap **Aarav Sharma** (`MOCK_LINKEDIN`, verified) or enter a sample email like `sample@gmail.com`.
3. On `/trip/new`, confirm flight **`AP101`** (`BOM -> DEL`), zone **Gurugram Cyber City**, luggage **Medium**, preference **Any**, and submit.
4. Review `/trip/flight` (`+25m` baggage claim pickup time & `T-45` cutoff shield), then tap **Find My Pool**.
5. On `/pools`, inspect **POOL-DEL-CYBER-101** (98% score, **Riya Mehta** & **Kabir Sethi**, estimated **₹350** per person vs ₹1,000 solo cab), open TrustPanel, join, and tap **Confirm My Seat**.
6. Confirmation screen displays booking reference, pickup instructions, 3-person fare split, and simulated integration disclosure.

## Scenario 2: T-45 Departure Guarantee Fallback (Neha AP999)
1. Open `/demo` (**Demo Control Center**).
2. Click **Scenario B: Fallback Guarantee** (seeds Neha Kapoor on `AP999` with `WOMEN_ONLY` preference to Noida Sector 18 — 0 eligible pool matches).
3. Click **Pass T-45 (+76m)** on the simulated clock.
4. Open `/guarantee/fallback` (or follow redirect): Serverpod evaluates cutoff -> generates idempotent `DISCOUNTED_SOLO_CAB` (₹900 simulated) and `SHARED_AIRPORT_SHUTTLE` (₹450 simulated). Accept one to persist `FALLBACK_ACCEPTED`.

## Scenario 3: Public City Rides & AeroBot
1. Open `/city` (no flight verification required). Select `Connaught Place` -> `India Gate`, compare Bike/Auto/Mini/Sedan/SUV quotes, book a simulated Bike or Auto ride, and advance its demo lifecycle stages on `/rides`.
2. Open **AeroBot AI** in the bottom-right corner and ask `"Find pool for AP101 to Cyber City"` to inspect interactive cards backed by Serverpod `/api/v1/chat`.
3. Visit `/profile` -> **Graft Green Energy Calculator** (`/energy`) to view the live `@graft/nuget-energypriceservice` computation.
