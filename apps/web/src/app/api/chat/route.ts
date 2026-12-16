import { NextRequest, NextResponse } from 'next/server';
import { AEROBOT_SYSTEM_PROMPT, processDeterministicChat } from '@/lib/aerobot';
import {
  enforceGatewayRateLimit,
  extractTrustedClientIp,
  GatewayRateLimitError,
} from '@/lib/ratelimit';
import {
  GatewayConfigError,
  getBackendProvider,
  getServerpodConfig,
} from '@/lib/serverpod-client';
import { ChatMessage } from '@/types/chat';

export const dynamic = 'force-dynamic';

export async function POST(req: NextRequest) {
  try {
    await enforceGatewayRateLimit(req, 'chat');

    const body = await req.json();
    const { messages = [], context = {} } = body;
    const latestUserMessage = [...messages]
      .reverse()
      .find((m: ChatMessage) => m.sender === 'user');

    if (!latestUserMessage || !latestUserMessage.text) {
      return NextResponse.json(
        { success: false, error: 'No message provided' },
        { status: 400 }
      );
    }

    // In Serverpod hybrid mode, delegate AeroBot orchestration to Serverpod + Redis quota
    if (getBackendProvider() === 'serverpod') {
      const cfg = getServerpodConfig();
      const clientIp = extractTrustedClientIp(req);
      const upstream = await fetch(`${cfg.baseUrl}/api/v1/chat`, {
        method: 'POST',
        headers: {
          'content-type': 'application/json',
          'x-internal-secret': cfg.secret,
          ...(clientIp ? { 'x-forwarded-for': clientIp } : {}),
        },
        body: JSON.stringify({ messages, context }),
        signal: AbortSignal.timeout(15000),
        cache: 'no-store',
      });
      const payload = await upstream.json();
      return NextResponse.json(payload, {
        status: upstream.status,
        headers: {
          'cache-control': 'no-store',
          'x-aeropool-provider': 'serverpod',
        },
      });
    }

    // Legacy Next.js path (explicit BACKEND_PROVIDER=legacy)
    const geminiKey = process.env.GEMINI_API_KEY;
    if (geminiKey) {
      try {
        const geminiRes = await fetch(
          `https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent`,
          {
            method: 'POST',
            headers: {
              'Content-Type': 'application/json',
              'x-goog-api-key': geminiKey,
            },
            body: JSON.stringify({
              contents: messages.map((m: ChatMessage) => ({
                role: m.sender === 'user' ? 'user' : 'model',
                parts: [{ text: m.text }],
              })),
              systemInstruction: { parts: [{ text: AEROBOT_SYSTEM_PROMPT }] },
            }),
            signal: AbortSignal.timeout(6000),
          }
        );

        if (geminiRes.ok) {
          const data = await geminiRes.json();
          const candidateText =
            data.candidates?.[0]?.content?.parts?.[0]?.text;
          if (candidateText) {
            const fallbackResult = processDeterministicChat(
              latestUserMessage.text,
              context
            );
            const botMessage: ChatMessage = {
              id: 'bot-' + Date.now().toString(36),
              sender: 'bot',
              text: candidateText,
              timestamp: new Date().toISOString(),
              card: fallbackResult.card,
              quickReplies: fallbackResult.quickReplies,
            };
            return NextResponse.json({
              success: true,
              mode: 'gemini_live',
              message: botMessage,
            });
          }
        }
      } catch (geminiError) {
        console.warn(
          'Gemini API call failed, falling back to deterministic NLU:',
          geminiError
        );
      }
    }

    const nluResult = processDeterministicChat(latestUserMessage.text, context);
    const botMessage: ChatMessage = {
      id: 'bot-' + Date.now().toString(36),
      sender: 'bot',
      text: nluResult.reply,
      timestamp: new Date().toISOString(),
      card: nluResult.card,
      quickReplies: nluResult.quickReplies,
    };

    return NextResponse.json({
      success: true,
      mode: 'deterministic_fallback',
      message: botMessage,
    });
  } catch (error: any) {
    if (error instanceof GatewayRateLimitError) {
      return NextResponse.json(
        { success: false, code: error.code, error: error.message },
        {
          status: error.statusCode,
          headers: {
            'cache-control': 'no-store',
            ...(error.retryAfterSeconds
              ? { 'retry-after': String(error.retryAfterSeconds) }
              : {}),
          },
        }
      );
    }
    if (error instanceof GatewayConfigError) {
      return NextResponse.json(
        { success: false, code: error.code, error: error.message },
        { status: error.statusCode }
      );
    }
    return NextResponse.json(
      {
        success: false,
        error: error?.message || 'Unable to process AeroBot message.',
      },
      { status: 503 }
    );
  }
}
