import { NextRequest, NextResponse } from 'next/server';
import { AEROBOT_SYSTEM_PROMPT, AEROBOT_TOOLS, processDeterministicChat } from '@/lib/aerobot';
import { ChatMessage } from '@/types/chat';

export async function POST(req: NextRequest) {
  try {
    const body = await req.json();
    const { messages = [], context = {} } = body;
    const latestUserMessage = [...messages].reverse().find((m: ChatMessage) => m.sender === 'user');

    if (!latestUserMessage || !latestUserMessage.text) {
      return NextResponse.json({
        success: false,
        error: 'No message provided',
      }, { status: 400 });
    }

    const geminiKey = process.env.GEMINI_API_KEY;
    const anthropicKey = process.env.ANTHROPIC_API_KEY;

    // If an external AI key is available, attempt LLM call
    if (geminiKey) {
      try {
        const geminiRes = await fetch(
          `https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=${geminiKey}`,
          {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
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
          const candidateText = data.candidates?.[0]?.content?.parts?.[0]?.text;
          if (candidateText) {
            // Also generate relevant interactive cards if travel entities mentioned
            const fallbackResult = processDeterministicChat(latestUserMessage.text, context);
            const botMessage: ChatMessage = {
              id: 'bot-' + Date.now().toString(36),
              sender: 'bot',
              text: candidateText,
              timestamp: new Date().toISOString(),
              card: fallbackResult.card,
              quickReplies: fallbackResult.quickReplies,
            };
            return NextResponse.json({ success: true, message: botMessage });
          }
        }
      } catch (geminiError) {
        console.warn('Gemini API call failed, falling back to deterministic NLU:', geminiError);
      }
    }

    // Reliable Hackathon Fallback: Deterministic NLU and slot filler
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
      message: botMessage,
    });
  } catch (error: any) {
    console.error('Chat API Error:', error);
    return NextResponse.json({
      success: false,
      error: error.message || 'Internal chat server error',
    }, { status: 500 });
  }
}
