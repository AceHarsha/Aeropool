import { createHash } from 'node:crypto';
import { Ratelimit } from '@upstash/ratelimit';
import { getRedis, isUpstashRedisConfigured } from './redis';

export type GatewayLimitScope = 'api' | 'auth' | 'chat';

export class GatewayRateLimitError extends Error {
  readonly statusCode: number;
  readonly code: string;
  readonly retryAfterSeconds?: number;

  constructor(
    statusCode: number,
    code: string,
    message: string,
    retryAfterSeconds?: number
  ) {
    super(message);
    this.statusCode = statusCode;
    this.code = code;
    this.retryAfterSeconds = retryAfterSeconds;
  }
}

const limiters = new Map<string, Ratelimit>();

function resolveEnvironmentLabel(): string {
  const vercelEnv = process.env.VERCEL_ENV?.trim().toLowerCase();
  if (vercelEnv === 'production' || vercelEnv === 'preview') {
    return vercelEnv;
  }
  const nodeEnv = process.env.NODE_ENV?.trim().toLowerCase();
  if (nodeEnv === 'production' || nodeEnv === 'test') {
    return nodeEnv;
  }
  return 'development';
}

function getLimiter(scope: GatewayLimitScope): Ratelimit {
  const envLabel = resolveEnvironmentLabel();
  const cacheKey = `${envLabel}:${scope}`;
  const existing = limiters.get(cacheKey);
  if (existing) return existing;

  const prefix = `aeropool:${envLabel}:gateway:${scope}`;
  const windowLimit =
    scope === 'chat'
      ? Ratelimit.slidingWindow(30, '1 m')
      : scope === 'auth'
        ? Ratelimit.slidingWindow(40, '1 m')
        : Ratelimit.slidingWindow(120, '1 m');

  const instance = new Ratelimit({
    redis: getRedis(),
    limiter: windowLimit,
    prefix,
    analytics: false,
    timeout: 3000,
  });
  limiters.set(cacheKey, instance);
  return instance;
}

export function extractTrustedClientIp(req: Request): string | null {
  const vercelForwarded = req.headers
    .get('x-vercel-forwarded-for')
    ?.split(',')[0]
    ?.trim();
  if (vercelForwarded) return vercelForwarded;

  const cfIp = req.headers.get('cf-connecting-ip')?.trim();
  if (cfIp) return cfIp;

  const realIp = req.headers.get('x-real-ip')?.trim();
  if (realIp) return realIp;

  const forwarded = req.headers.get('x-forwarded-for')?.split(',')[0]?.trim();
  return forwarded || null;
}

export function hashGatewayClientIdentifier(req: Request): string {
  const clientIp = extractTrustedClientIp(req) ?? 'anonymous';
  const salt =
    process.env.SERVERPOD_INTERNAL_SECRET?.trim() ||
    process.env.UPSTASH_REDIS_REST_TOKEN?.trim() ||
    'aeropool-gateway-rate-salt';
  return createHash('sha256')
    .update(`${salt}:${clientIp}`)
    .digest('hex')
    .slice(0, 16);
}

export async function enforceGatewayRateLimit(
  req: Request,
  scope: GatewayLimitScope
): Promise<{
  allowed: boolean;
  enforced: boolean;
  limit?: number;
  remaining?: number;
  retryAfterSeconds?: number;
}> {
  if (typeof window !== 'undefined') {
    throw new Error('Gateway rate limiting must execute on the server.');
  }

  if (!isUpstashRedisConfigured()) {
    if (process.env.REQUIRE_UPSTASH_RATELIMIT === 'true') {
      throw new GatewayRateLimitError(
        503,
        'RATE_LIMIT_UNAVAILABLE',
        'Distributed rate limiting is unavailable right now.'
      );
    }
    return { allowed: true, enforced: false };
  }

  const identifier = hashGatewayClientIdentifier(req);
  let result: Awaited<ReturnType<Ratelimit['limit']>>;
  try {
    result = await getLimiter(scope).limit(identifier);
  } catch {
    throw new GatewayRateLimitError(
      503,
      'RATE_LIMIT_UNAVAILABLE',
      'Distributed rate limiting is temporarily unavailable. Please retry shortly.'
    );
  }

  const retryAfterSeconds = Math.max(
    1,
    Math.ceil((result.reset - Date.now()) / 1000)
  );

  if (!result.success) {
    throw new GatewayRateLimitError(
      429,
      'RATE_LIMITED',
      'Too many requests. Please wait briefly and try again.',
      retryAfterSeconds
    );
  }

  return {
    allowed: true,
    enforced: true,
    limit: result.limit,
    remaining: result.remaining,
    retryAfterSeconds,
  };
}
