import { NextResponse } from 'next/server';
import { isUpstashRedisConfigured } from '@/lib/redis';
import {
  fetchServerpodReadiness,
  getBackendProvider,
} from '@/lib/serverpod-client';

export const dynamic = 'force-dynamic';

export async function GET() {
  const provider = getBackendProvider();
  const redisRestConfigured = isUpstashRedisConfigured();

  if (provider === 'serverpod') {
    const serverpod = await fetchServerpodReadiness();
    const ok = serverpod.reachable && serverpod.ready;
    return NextResponse.json(
      {
        status: ok ? 'ok' : 'degraded',
        app: 'AeroPool',
        backendProvider: provider,
        serverpodReady: serverpod.ready,
        serverpodReachable: serverpod.reachable,
        redisRestConfigured,
        dependencies: serverpod.dependencies ?? {
          postgres: false,
          redis: false,
          geminiConfigured: false,
        },
        timestamp: new Date().toISOString(),
      },
      {
        status: ok ? 200 : 503,
        headers: {
          'cache-control': 'no-store',
          'x-content-type-options': 'nosniff',
        },
      }
    );
  }

  return NextResponse.json(
    {
      status: 'ok',
      app: 'AeroPool',
      backendProvider: provider,
      serverpodReady: false,
      redisRestConfigured,
      timestamp: new Date().toISOString(),
    },
    {
      status: 200,
      headers: {
        'cache-control': 'no-store',
        'x-content-type-options': 'nosniff',
      },
    }
  );
}
