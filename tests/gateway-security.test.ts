import { describe, it, expect, beforeEach, afterEach } from 'vitest';
import {
  getBackendProvider,
  getServerpodConfig,
  GatewayConfigError,
} from '../apps/web/src/lib/serverpod-client';
import { isUpstashRedisConfigured } from '../apps/web/src/lib/redis';
import { enforceGatewayRateLimit, GatewayRateLimitError } from '../apps/web/src/lib/ratelimit';

describe('AeroPool Next.js Serverpod Gateway & Upstash Security Guards', () => {
  const originalEnv = { ...process.env };

  beforeEach(() => {
    process.env = { ...originalEnv };
  });

  afterEach(() => {
    process.env = originalEnv;
  });

  it('defaults to legacy unless BACKEND_PROVIDER=serverpod', () => {
    delete process.env.BACKEND_PROVIDER;
    expect(getBackendProvider()).toBe('legacy');

    process.env.BACKEND_PROVIDER = 'serverpod';
    expect(getBackendProvider()).toBe('serverpod');
  });

  it('rejects missing or invalid SERVERPOD_BASE_URL / SERVERPOD_INTERNAL_SECRET with 503 config error', () => {
    process.env.BACKEND_PROVIDER = 'serverpod';
    delete process.env.SERVERPOD_BASE_URL;
    delete process.env.SERVERPOD_INTERNAL_SECRET;

    expect(() => getServerpodConfig()).toThrow(GatewayConfigError);

    process.env.SERVERPOD_BASE_URL = 'ftp://invalid.local';
    process.env.SERVERPOD_INTERNAL_SECRET = 'sec';
    expect(() => getServerpodConfig()).toThrow(GatewayConfigError);

    process.env.SERVERPOD_BASE_URL = 'https://aeropool.serverpod.space/';
    const cfg = getServerpodConfig();
    expect(cfg.baseUrl).toBe('https://aeropool.serverpod.space');
    expect(cfg.secret).toBe('sec');
  });

  it('detects Upstash Redis REST configuration and supports fail-closed REQUIRE_UPSTASH_RATELIMIT', async () => {
    delete process.env.UPSTASH_REDIS_REST_URL;
    delete process.env.UPSTASH_REDIS_REST_TOKEN;
    delete process.env.KV_REST_API_URL;
    delete process.env.KV_REST_API_TOKEN;
    expect(isUpstashRedisConfigured()).toBe(false);

    const req = new Request('http://localhost:3000/api/v1/auth/me');
    const unconfiguredOutcome = await enforceGatewayRateLimit(req, 'api');
    expect(unconfiguredOutcome.enforced).toBe(false);

    process.env.REQUIRE_UPSTASH_RATELIMIT = 'true';
    await expect(enforceGatewayRateLimit(req, 'api')).rejects.toThrow(
      GatewayRateLimitError
    );

    process.env.UPSTASH_REDIS_REST_URL = 'https://demo.upstash.io';
    process.env.UPSTASH_REDIS_REST_TOKEN = 'demo-token';
    expect(isUpstashRedisConfigured()).toBe(true);
  });
});
