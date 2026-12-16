import { Redis } from '@upstash/redis';

let cachedClient: Redis | undefined;

function assertServerOnly(): void {
  if (typeof window !== 'undefined') {
    throw new Error('src/lib/redis.ts must only be imported on the server.');
  }
}

export function isUpstashRedisConfigured(): boolean {
  const url =
    process.env.UPSTASH_REDIS_REST_URL?.trim() ||
    process.env.KV_REST_API_URL?.trim();
  const token =
    process.env.UPSTASH_REDIS_REST_TOKEN?.trim() ||
    process.env.KV_REST_API_TOKEN?.trim();
  return Boolean(url && token);
}

/**
 * Lazily initializes and reuses a singleton serverless Upstash Redis client
 * via UPSTASH_REDIS_REST_URL and UPSTASH_REDIS_REST_TOKEN (with Vercel KV fallback).
 */
export function getRedis(): Redis {
  assertServerOnly();
  if (!isUpstashRedisConfigured()) {
    throw new Error(
      'Upstash Redis REST credentials are not configured in the server environment.'
    );
  }
  cachedClient ??= Redis.fromEnv();
  return cachedClient;
}
