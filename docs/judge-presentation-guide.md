# AeroPool Judge Presentation & Live Demo Guide

## Presentation Overview for PromptWars AI VIBEATHON 2026

- **Product:** AeroPool
- **Tagline:** Your airport arrival, sorted before you land.
- **Presenter Role:** Aarav Sharma (Lead Traveller) / System Demo Lead
- **Time Allotment:** 2 Minutes Total (85-second live walkthrough + Q&A)

---

## Slide 1: The Problem (15 seconds)

> *"Landing at Delhi or Bengaluru airport at night means two things: ₹1,200 solo cab fare shock and 30 minutes in line wondering if you should wait or surge-book. Today's ride-hailing begins after you land. AeroPool fixes this by coordinating your ride before you board."*

---

## Slide 2: The Three Pillars (15 seconds)

1. **Flight Awareness:** Match passengers by estimated pickup-ready time (accounting for 25-minute baggage claim), not booking time.
2. **Trust Before Sharing:** Real identity badges, luggage fit guarantees, and reciprocal gender comfort preferences.
3. **Certainty Before Departure:** A T-45 cutoff deadline: if a shared ride doesn't form before takeoff, an automated fallback ride is guaranteed.

---

## Live Demo Walkthrough (85 seconds)

### Screen 1: Welcome & Value Proposition (`/`)
- Show clean aviation styling in navy and sky cyan.
- Tap **Get Started**.

### Screen 2: Verified Identity Layer (`/login`)
- Tap **Aarav Sharma** (1-click mock LinkedIn).
- Highlight the **VERIFIED** badge: unverified passengers cannot join pools.

### Screen 3: Trip Setup (`/trip/new`)
- Select Flight **AP101**, **Delhi IGI Airport**, **Gurugram Cyber City**, Medium Luggage.
- Tap **Sync My Flight**.

### Screen 4: FlightSync & Guarantee Cutoff (`/trip/flight`)
- Point to:
  - Flight AP101 BOM -> DEL.
  - Estimated landing time.
  - **+25 minute baggage buffer** calculating pickup-ready time.
  - **T-45 Departure Guarantee** shield showing active protection.
- Tap **Find My Pool**.

### Screen 5: PoolRadar (`/pools`)
- Show top recommended pool (95% compatible).
- Explain: Riya and Kabir are arriving on compatible flights within a 15-minute window heading to Cyber City.
- Tap **View Trust Details & Join**.

### Screen 6: TrustPanel Review (`/pools/[id]`)
- Walk through the **Safety & Compatibility Checklist**:
  - Identities verified.
  - Standard sedan luggage fits 4 units.
  - Reciprocal gender preferences satisfied.
- Tap **Join This Pool**.

### Screen 7: LiveFareSplit & Guarantee (`/pools/[id]/review`)
- Point out the numbers:
  - Solo cab was **₹1,000**.
  - Pooled ride is **₹350 per person** (**65% savings**).
  - T-45 guarantee remains active.
- Tap **Confirm My Seat**.

### Screen 8: Booking Confirmation (`/booking/confirmation`)
- Show booking reference (`AERO-DEL-...`), Terminal 3 meeting instructions, and pickup-ready time.

---

## Alternate Fallback Demo (20 seconds)

1. Navigate to `/demo`.
2. Tap **Scenario B: Fallback Guarantee**.
3. Point out that Neha is travelling to Noida with 0 matching pools.
4. Click **Pass T-45 (+76m)**: Clock advances past cutoff.
5. Status changes to **`FALLBACK_OFFERED`**.
6. Show the two alternatives: Discounted Solo Cab (₹900) and Airport Shuttle (₹450).
7. Tap **Reserve This Fallback Ride**: Instant confirmation.

---

## Judge Q&A Anticipation

- **Q: How do you prevent luggage overflow?**  
  *A: Standard sedans have a 6-unit luggage limit. Luggage is declared beforehand (Small=1, Medium=2, Large=3), and over-capacity joins are blocked.*
- **Q: What if a flight is delayed?**  
  *A: FlightSync recalculates pickup readiness dynamically. If delays exceed the 30-minute window, the guarantee engine triggers a fallback.*
- **Q: How does this make money?**  
  *A: Modest platform coordination fees (e.g., ₹40/seat) and commissions on partner fallback bookings.*
