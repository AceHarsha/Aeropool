# AeroPool Rollback Guide

AeroPool supports immediate zero-data-loss rollback at both the runtime provider level and Git branch level.

## 1. Runtime Rollback to Legacy Express + SQLite
1. Set environment variable in `apps/web/.env.local` (or Vercel project env):
   ```env
   BACKEND_PROVIDER=legacy
   LEGACY_API_BASE_URL=http://127.0.0.1:4000/api/v1
   ```
2. Start the legacy Express API on port 4000:
   ```bash
   npm run dev:api
   ```
3. Restart Next.js (`apps/web`). `/api/v1/*` and `/api/chat` immediately revert to Express (`apps/api`) + SQLite (`apps/api/prisma/dev.db`) without touching PostgreSQL or frontend files.

## 2. Git Branch Rollback
- Baseline commit on `main` prior to migration: `4a9115e32dac868278eb9345313b3fee62a3e2ca`.
- `main` was never modified during migration (`feature/serverpod-integration` holds all Serverpod, PostgreSQL, and Upstash gateway changes).
  ```bash
  git checkout main
  ```
