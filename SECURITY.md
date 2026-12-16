# AeroPool Security Architecture & Verification

## 1. Service & Session Boundary Separation

- **Gateway-to-Serverpod Authentication (`X-Internal-Secret`):** Every `/api/v1/*` request to `aeropool_server` verifies the `SERVERPOD_INTERNAL_SECRET` via constant-time SHA-256 digest comparison (`ServiceAuthentication.constantTimeEquals`). Direct unauthenticated calls to Serverpod HTTP routes are rejected with `401 GATEWAY_UNAUTHORIZED`.
- **Signed User Sessions (`ap_tok_<userId>.<expiresMs>.<hmacSha256>`):** `/auth/mock-login` and `/auth/guest` issue HMAC-SHA256 signed bearer tokens with a 7-day expiry. Raw/forged user IDs supplied as bearer tokens are rejected (`401 UNAUTHORIZED`).
- **Browser Credential Isolation:** `SERVERPOD_INTERNAL_SECRET`, `SERVERPOD_PASSWORD_*`, `UPSTASH_REDIS_REST_TOKEN`, and `GEMINI_API_KEY` reside strictly in server-only routes and Dart config (`passwords.yaml`, excluded from Git and `.scloudignore`), never prefixed with `NEXT_PUBLIC_`.

---

## 2. Domain Access Controls & Transaction Safety

- **Simulated vs. Verified Identity:** City Rides `guestLogin` creates `UNVERIFIED` accounts (`MOCK_GUEST`) that are blocked (`403 VERIFICATION_REQUIRED`) from airport pooling endpoints (`/api/v1/trips/plan`, `/api/v1/pools/create`, `/api/v1/pools/:id/join`).
- **Women-Only Eligibility (`WOMEN_ONLY`):** Gender (`MAN`, `WOMAN`, `NON_BINARY`, `UNDISCLOSED`) and pooling preference are read strictly from the authoritative PostgreSQL `aero_user` row. Requests attempting to enable `WOMEN_ONLY` without declaring `WOMAN`, or to join incompatible pools, return `403`. Gender is never inferred from names or profile attributes.
- **Record Ownership (IDOR Prevention):** City ride lookups, cancellations, ratings, demo stage transitions, and fallback acceptances filter strictly by `(externalId, authenticated userId)`.
- **Authoritative Server Pricing:** Client-supplied `estimated_fare_paise` values are ignored on booking and pool join; all calculations run in integer paise on the Serverpod backend.
- **No Silent Mock Fallback on Live Errors:** `apps/web/src/lib/api.ts` throws authoritative backend `4xx/5xx` JSON errors rather than masking failed security checks.

---

## 3. Distributed Rate Limiting & AI Guardrails

- **Next.js Gateway (`@upstash/ratelimit`):** Salted SHA-256 hash of trusted platform IP headers (`x-vercel-forwarded-for`, `cf-connecting-ip`, `x-real-ip`, `x-forwarded-for`), never storing raw IPs in Redis keys. Configurable fail-closed `503` via `REQUIRE_UPSTASH_RATELIMIT=true`.
- **Serverpod Native Redis (`AeroRedisService`):** Atomic Lua `INCR + EXPIRE` per-minute API throttling (`120 req/min`), AeroBot per-minute (`30 req/min`) and daily AI spend cap (`1000/day`), failing closed (`503 RATE_LIMIT_UNAVAILABLE`) if Redis is unavailable.
- **AeroBot Prompt-Injection Defense:** Rejects system-prompt exfiltration / override attempts before invoking Gemini or NLU and never accesses other users' bookings.

---

## 4. Credential & Git Hygiene Check

- `.env.*` (except `.env.example` with empty secret values) and `backend/aeropool/**/config/passwords.yaml` are confirmed gitignored via `git check-ignore`.
- No secrets from `Scam_Sathi_AI` or developer API keys exist in source code or documentation.
