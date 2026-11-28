# AeroPool Technical Architecture & System Specification

## 1. Domain Entities & Database Schema

AeroPool is built on a clean relational architecture modeled with Prisma and SQLite:

```mermaid
erDiagram
    User ||--o{ PoolMember : "participates in"
    User ||--o{ Pool : "creates"
    User ||--o{ Trip : "plans"
    User ||--o{ FallbackOffer : "receives"
    Flight ||--o{ PoolMember : "associated with"
    Flight ||--o{ Trip : "referenced by"
    Pool ||--o{ PoolMember : "contains"
    PoolMember ||--o{ FallbackOffer : "links to"

    User {
        string id PK
        string fullName
        string displayName
        string email UK
        string verificationMethod
        string verificationStatus
        boolean verificationIsSimulated
        string gender
        string genderPreference
        string luggageSize
        int luggageUnits
        string destinationZoneId
        float rating
    }

    Flight {
        string id PK
        string flightNumber
        string airline
        string originAirportCode
        string destinationAirportCode
        string flightDate
        datetime scheduledDepartureAt
        datetime scheduledArrivalAt
        datetime estimatedArrivalAt
        datetime pickupReadyAt
        string arrivalTerminal
        string flightStatus
    }

    Pool {
        string id PK
        string poolCode UK
        string createdByUserId FK
        string airportCode
        string destinationZoneId
        string destinationZoneName
        string status
        string vehicleType
        int maxPassengers
        int luggageCapacityUnits
        int currentPassengers
        datetime estimatedPickupAt
        int estimatedTotalFarePaise
        int estimatedIndividualFarePaise
        int baseSoloFarePaise
        string pickupZone
    }

    PoolMember {
        string id PK
        string poolId FK
        string userId FK
        string flightId FK
        string membershipStatus
        datetime joinedAt
        datetime confirmedAt
        datetime plannedAt
        datetime guaranteeCutoffAt
        boolean guaranteeEligible
        string guaranteeStatus
        int estimatedFarePaise
        string fallbackStatus
    }

    FallbackOffer {
        string id PK
        string userId FK
        string poolMemberId FK
        string offerType
        string providerName
        int estimatedPricePaise
        int estimatedWaitMinutes
        string status
        datetime offeredAt
        datetime acceptedAt
        string reservationReference
    }
```

---

## 2. The Departure Guarantee State Machine

```mermaid
stateDiagram-v2
    [*] --> TRIP_PLANNED: /trips/plan
    TRIP_PLANNED --> INELIGIBLE: Planned after T-45 cutoff
    TRIP_PLANNED --> PROTECTED: Planned before T-45 cutoff

    PROTECTED --> POOL_CONFIRMED: Seat confirmed in pool before T-45
    PROTECTED --> FALLBACK_OFFERED: T-45 cutoff passes with no confirmed pool

    FALLBACK_OFFERED --> FALLBACK_ACCEPTED: User accepts solo cab or shuttle
    FALLBACK_OFFERED --> EXPIRED: Trip completes or cancelled

    POOL_CONFIRMED --> [*]: Arrival pickup completed
    FALLBACK_ACCEPTED --> [*]: Fallback pickup completed
```

---

## 3. Matching & Compatibility Engine

The deterministic matching engine executes in two stages:

### Stage 1: Hard Constraints (Binary Pass/Fail)
1. **Airport Matching:** `user.arrivalAirport == pool.airportCode`
2. **Arrival Window:** `abs(user.estimatedArrivalAt - pool.avgArrivalAt) <= 30 minutes`
3. **Route Compatibility:** `user.destinationZoneId in pool.compatibleZoneIds`
4. **Passenger Capacity:** `pool.currentPassengers + 1 <= pool.maxPassengers (4)`
5. **Luggage Capacity:** `sum(memberLuggageUnits) + userLuggageUnits <= 6 units`
   - Small bag = 1 unit
   - Medium suitcase = 2 units
   - Large luggage = 3 units
6. **Reciprocal Gender Preferences:**
   - `ANY`: No restrictions
   - `SAME_GENDER`: All members must match gender
   - `WOMEN_ONLY`: All members and candidates must be `WOMAN`
7. **Verification Gate:** `user.verificationStatus == 'VERIFIED'`

### Stage 2: Compatibility Scoring (0 to 100)
- **Arrival Time Alignment (30 pts):** `30 * (1 - abs_arrival_diff_min / 30)`
- **Destination Alignment (30 pts):** `30` (exact zone) or `22` (compatible corridor)
- **Luggage Comfort (20 pts):** `20` (spare capacity >= 1) or `12` (exact fit)
- **Pickup Readiness (10 pts):** `10 * (1 - min(abs_pickup_diff_min, 30) / 30)`
- **Verification Quality (10 pts):** `10` when both sides verified
- **Threshold:** Pools scoring `>= 60` are presented to travellers ranked by score and fare.

---

## 4. LiveFareSplit Formula

- **For $n = 1$:** $\text{Total Fare} = \text{Base Solo Fare}$
- **For $n \ge 2$:** $\text{Total Fare} = \text{Base Solo Fare} + 50 \times (n - 2)$
- **Individual Share:** $\lfloor\text{Total Fare} / n\rfloor$, with remainder paise deterministically allocated by member ID.
- **Example Route (Delhi IGI to Gurugram Cyber City, Base = ₹1,000):**
  - $n = 1$: ₹1,000 / person (0% savings)
  - $n = 2$: ₹500 / person (50% savings)
  - $n = 3$: ₹350 / person (65% savings)
  - $n = 4$: ₹275 / person (72.5% savings)
