export type BackendProvider = 'serverpod' | 'legacy';

export class GatewayConfigError extends Error {
  readonly statusCode: number;
  readonly code: string;

  constructor(statusCode: number, code: string, message: string) {
    super(message);
    this.statusCode = statusCode;
    this.code = code;
  }
}

export function getBackendProvider(): BackendProvider {
  const raw = process.env.BACKEND_PROVIDER?.trim().toLowerCase();
  return raw === 'serverpod' ? 'serverpod' : 'legacy';
}

export function getLegacyApiBaseUrl(): string {
  return (
    process.env.LEGACY_API_BASE_URL?.trim().replace(/\/+$/, '') ||
    'http://127.0.0.1:4000/api/v1'
  );
}

export function getServerpodConfig(): { baseUrl: string; secret: string } {
  if (typeof window !== 'undefined') {
    throw new Error('getServerpodConfig must only run on the server.');
  }

  const baseUrl =
    process.env.SERVERPOD_BASE_URL?.trim().replace(/\/+$/, '') || '';
  const secret = process.env.SERVERPOD_INTERNAL_SECRET?.trim() || '';

  if (!baseUrl || !secret) {
    throw new GatewayConfigError(
      503,
      'SERVERPOD_NOT_CONFIGURED',
      'Serverpod backend URL or internal service secret is not configured.'
    );
  }

  let parsed: URL;
  try {
    parsed = new URL(baseUrl);
  } catch {
    throw new GatewayConfigError(
      503,
      'SERVERPOD_NOT_CONFIGURED',
      'SERVERPOD_BASE_URL is not a valid URL.'
    );
  }

  if (!['http:', 'https:'].includes(parsed.protocol)) {
    throw new GatewayConfigError(
      503,
      'SERVERPOD_NOT_CONFIGURED',
      'SERVERPOD_BASE_URL must use http or https.'
    );
  }

  return {
    baseUrl: parsed.toString().replace(/\/+$/, ''),
    secret,
  };
}

export async function fetchServerpodReadiness(): Promise<{
  reachable: boolean;
  ready: boolean;
  dependencies?: {
    postgres: boolean;
    redis: boolean;
    geminiConfigured: boolean;
    internalAuthConfigured?: boolean;
  };
}> {
  const baseUrl =
    process.env.SERVERPOD_BASE_URL?.trim().replace(/\/+$/, '') || '';
  if (!baseUrl) {
    return { reachable: false, ready: false };
  }

  try {
    const res = await fetch(`${baseUrl}/ready`, {
      method: 'GET',
      headers: { accept: 'application/json' },
      signal: AbortSignal.timeout(5000),
      cache: 'no-store',
    });
    const data = (await res.json()) as Record<string, unknown>;
    const deps = data.dependencies as
      | {
          postgres?: boolean;
          redis?: boolean;
          geminiConfigured?: boolean;
          internalAuthConfigured?: boolean;
        }
      | undefined;

    return {
      reachable: true,
      ready: res.status === 200,
      dependencies: deps
        ? {
            postgres: Boolean(deps.postgres),
            redis: Boolean(deps.redis),
            geminiConfigured: Boolean(deps.geminiConfigured),
            internalAuthConfigured: Boolean(deps.internalAuthConfigured),
          }
        : undefined,
    };
  } catch {
    return { reachable: false, ready: false };
  }
}
