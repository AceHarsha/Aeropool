# AeroPool Deployment Guide (Hybrid Serverpod + Vercel + Upstash Redis)

---

## 1. Local Development Runbook

### Prerequisites
- Dart SDK `3.14.4` + Serverpod CLI `4.2.0` + `scloud` CLI `1.7.0`
- Node.js `v26.13.1` + npm `11.20.0`
- Docker Desktop (`aeropool_postgres` on port `8092`, `aeropool_redis` on port `8093`, isolated from ScamSathi AI ports `8090`/`8091`)

### Step-by-Step Startup
```bash
# 1. Start dedicated local Postgres & Redis containers
cd backend/aeropool/aeropool_server
docker compose up -d postgres redis

# 2. Apply PostgreSQL migrations (first time / after schema changes)
dart bin/main.dart --mode development --role maintenance --apply-migrations

# 3. Start Serverpod backend (WebServer :8084, API/Readyz :8085, Insights :8086)
dart bin/main.dart --mode development

# 4. In another terminal, configure apps/web/.env.local and run Next.js
cd ../../..
npm run build --workspace=apps/web
cd apps/web && npx next start -p 3000
```

Verify readiness:
```bash
curl -fsS http://127.0.0.1:8084/ready   # {"status":"ready","dependencies":{"postgres":true,"redis":true,...}}
curl -fsS http://127.0.0.1:3000/api/health
```

---

## 2. Cloud Provisioning Blockers (Approval Required)

As verified during autonomous execution:
1. **Serverpod Cloud Project (`scloud`):** `scloud project list` shows only `scam-sathi-ai` (no dedicated `aeropool` project exists yet, and creating a new project requires user approval).
2. **Upstash Redis Dedicated Database:** Account `harshvardhan6282@gmail.com` currently has `1/1` free database (`Scam_Saathi` in `ap-south-1`). Attempting to create a second free database returned: `"You cannot have more than 1 database(s). You can add a payment method to create more in pay as you go plan."`

Per safety policy, no ScamSathi cloud resources were modified, no paid resources were purchased, and Vercel production (`https://aeropool-orcin.vercel.app/`) was left untouched.

---

## 3. Exact Commands Once Approved & Provisioned

```bash
cd backend/aeropool/aeropool_server

# 1. Provision & link dedicated AeroPool Serverpod Cloud project
scloud project create aeropool
scloud db enable --project aeropool   # or enable managed Postgres via scloud launch

# 2. Configure dedicated AeroPool Upstash Redis (TLS TCP)
scloud password set --project aeropool redis "<AEROPOOL_UPSTASH_PASSWORD>"
scloud variable set --project aeropool SERVERPOD_REDIS_ENABLED "true"
scloud variable set --project aeropool SERVERPOD_REDIS_HOST "<AEROPOOL_UPSTASH_HOST>"
scloud variable set --project aeropool SERVERPOD_REDIS_PORT "<AEROPOOL_UPSTASH_PORT>"
scloud variable set --project aeropool SERVERPOD_REDIS_REQUIRE_SSL "true"
scloud variable set --project aeropool SERVERPOD_REDIS_USER "default"

# 3. Configure shared service secret & optional Gemini key
scloud variable set --project aeropool --secret SERVERPOD_INTERNAL_SECRET "<64-HEX-SECRET>"
scloud variable set --project aeropool FRONTEND_APP_URL "https://aeropool-orcin.vercel.app/"
# Optional: scloud variable set --project aeropool --secret GEMINI_API_KEY "<KEY>"

# 4. Deploy & verify Cloud readiness
scloud deploy --project aeropool
curl -fsS https://<aeropool-cloud-web-url>/ready
```

---

## 4. Vercel Preview Verification Before Production Promotion

Set server-only environment variables on a Vercel **Preview** deployment of `feature/serverpod-integration`:
- `BACKEND_PROVIDER=serverpod`
- `SERVERPOD_BASE_URL=https://<aeropool-cloud-web-url>`
- `SERVERPOD_INTERNAL_SECRET=<matching-secret>`
- `UPSTASH_REDIS_REST_URL=https://<aeropool-upstash-host>`
- `UPSTASH_REDIS_REST_TOKEN=<aeropool-upstash-rest-token>`

Verify `GET https://<preview-url>/api/health` returns `"backendProvider": "serverpod"` and `"serverpodReady": true` before promoting to production.
