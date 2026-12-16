import { NextRequest, NextResponse } from 'next/server';
import {
  enforceGatewayRateLimit,
  extractTrustedClientIp,
  GatewayRateLimitError,
} from '@/lib/ratelimit';
import {
  GatewayConfigError,
  getBackendProvider,
  getLegacyApiBaseUrl,
  getServerpodConfig,
} from '@/lib/serverpod-client';

export const dynamic = 'force-dynamic';

async function handleEnergyMonthlyBill(req: NextRequest): Promise<NextResponse> {
  try {
    const { BillingLogic, GraftConfig } = await import(
      '@graft/nuget-energypriceservice'
    );
    GraftConfig.host =
      'wss://g-d-ca-polc-demo-ecbe-01.nicedesert-fa74799d.polandcentral.azurecontainerapps.io/ws';
    const sp = req.nextUrl.searchParams;
    const consumption = Number(sp.get('consumption')) || 88.4;
    const tariff = Number(sp.get('tariff')) || 1.4;
    const days = Number(sp.get('days')) || 23;
    const bill = await BillingLogic.calculateMonthlyBill(
      consumption,
      tariff,
      days
    );
    return NextResponse.json({
      success: true,
      data: {
        consumption,
        tariff,
        days,
        monthly_bill: bill,
        formatted_bill: Number(bill.toFixed(2)),
        host: GraftConfig.host,
      },
    });
  } catch (err: any) {
    return NextResponse.json(
      {
        success: false,
        error: {
          code: 'ENERGY_CALCULATION_ERROR',
          message: err?.message || 'Unable to compute Graftcode monthly bill.',
        },
      },
      { status: 502 }
    );
  }
}

async function proxyGatewayRequest(
  req: NextRequest,
  context: { params: { path?: string[] } }
): Promise<NextResponse> {
  const pathSegments = context.params.path || [];
  const subPath = `/${pathSegments.join('/')}`;

  if (req.method === 'GET' && subPath === '/energy/monthly-bill') {
    return handleEnergyMonthlyBill(req);
  }

  const scope = subPath.startsWith('/auth/') ? 'auth' : 'api';
  try {
    await enforceGatewayRateLimit(req, scope);
  } catch (err) {
    if (err instanceof GatewayRateLimitError) {
      return NextResponse.json(
        {
          success: false,
          error: { code: err.code, message: err.message },
        },
        {
          status: err.statusCode,
          headers: {
            'cache-control': 'no-store',
            ...(err.retryAfterSeconds
              ? { 'retry-after': String(err.retryAfterSeconds) }
              : {}),
          },
        }
      );
    }
    throw err;
  }

  const provider = getBackendProvider();
  const query = req.nextUrl.search || '';
  const headers: Record<string, string> = {
    accept: 'application/json',
  };

  const authHeader = req.headers.get('authorization');
  if (authHeader) headers['authorization'] = authHeader;
  const idempotencyKey = req.headers.get('idempotency-key');
  if (idempotencyKey) headers['idempotency-key'] = idempotencyKey;
  const contentType = req.headers.get('content-type');
  if (contentType) headers['content-type'] = contentType;
  const clientIp = extractTrustedClientIp(req);
  if (clientIp) headers['x-forwarded-for'] = clientIp;

  let targetUrl: string;
  if (provider === 'serverpod') {
    try {
      const cfg = getServerpodConfig();
      headers['x-internal-secret'] = cfg.secret;
      targetUrl = `${cfg.baseUrl}/api/v1${subPath}${query}`;
    } catch (err) {
      if (err instanceof GatewayConfigError) {
        return NextResponse.json(
          {
            success: false,
            error: { code: err.code, message: err.message },
          },
          {
            status: err.statusCode,
            headers: {
              'cache-control': 'no-store',
              'x-aeropool-provider': 'serverpod',
            },
          }
        );
      }
      throw err;
    }
  } else {
    targetUrl = `${getLegacyApiBaseUrl()}${subPath}${query}`;
  }

  let bodyText: string | undefined;
  if (!['GET', 'HEAD'].includes(req.method)) {
    bodyText = await req.text();
  }

  try {
    const upstream = await fetch(targetUrl, {
      method: req.method,
      headers,
      body: bodyText && bodyText.length > 0 ? bodyText : undefined,
      signal: AbortSignal.timeout(15000),
      cache: 'no-store',
    });

    const rawText = await upstream.text();
    let parsedJson: unknown;
    try {
      parsedJson = JSON.parse(rawText);
    } catch {
      return NextResponse.json(
        {
          success: false,
          error: {
            code: 'UPSTREAM_INVALID_RESPONSE',
            message: `Upstream ${provider} backend returned a non-JSON response.`,
          },
        },
        {
          status: 502,
          headers: {
            'cache-control': 'no-store',
            'x-aeropool-provider': provider,
          },
        }
      );
    }

    return NextResponse.json(parsedJson, {
      status: upstream.status,
      headers: {
        'cache-control': 'no-store',
        'x-content-type-options': 'nosniff',
        'x-aeropool-provider': provider,
      },
    });
  } catch {
    return NextResponse.json(
      {
        success: false,
        error: {
          code:
            provider === 'serverpod'
              ? 'SERVERPOD_UNAVAILABLE'
              : 'LEGACY_BACKEND_UNAVAILABLE',
          message:
            provider === 'serverpod'
              ? 'Unable to reach the Serverpod backend service.'
              : 'Unable to reach the legacy Express backend.',
        },
      },
      {
        status: 503,
        headers: {
          'cache-control': 'no-store',
          'x-aeropool-provider': provider,
        },
      }
    );
  }
}

export async function GET(
  req: NextRequest,
  context: { params: { path?: string[] } }
) {
  return proxyGatewayRequest(req, context);
}

export async function POST(
  req: NextRequest,
  context: { params: { path?: string[] } }
) {
  return proxyGatewayRequest(req, context);
}

export async function PATCH(
  req: NextRequest,
  context: { params: { path?: string[] } }
) {
  return proxyGatewayRequest(req, context);
}

export async function PUT(
  req: NextRequest,
  context: { params: { path?: string[] } }
) {
  return proxyGatewayRequest(req, context);
}

export async function DELETE(
  req: NextRequest,
  context: { params: { path?: string[] } }
) {
  return proxyGatewayRequest(req, context);
}
