'use client';

import React, { useState, useEffect, useRef } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import {
  MessageSquare,
  X,
  Send,
  Sparkles,
  Bot,
  User,
  Shield,
  ShieldAlert,
  Car,
  Plane,
  ArrowRight,
  RotateCcw,
  Minimize2,
  Users,
  CheckCircle2,
  TrendingDown,
  Clock,
} from 'lucide-react';
import { useAeroPool } from '@/lib/context';
import { ChatMessage, ChatCard } from '@/types/chat';

const INITIAL_MESSAGES: ChatMessage[] = [
  {
    id: 'welcome',
    sender: 'bot',
    text: "👋 Welcome to **AeroPool**! I'm **AeroBot**, your flight-aware pooling assistant.\n\nTell me your flight number (e.g., **AP101**) or where you're heading, and I'll find verified co-travellers, calculate dynamic fare splits, or book everyday city rides.",
    timestamp: new Date().toISOString(),
    quickReplies: [
      'Find pool for AP101',
      'Explain T-45 guarantee',
      'Book City Cab',
      'Show fare savings',
    ],
  },
];

export function AeroBot() {
  const router = useRouter();
  const { user, flight } = useAeroPool();
  const [isOpen, setIsOpen] = useState(false);
  const [messages, setMessages] = useState<ChatMessage[]>(INITIAL_MESSAGES);
  const [input, setInput] = useState('');
  const [isLoading, setIsLoading] = useState(false);
  const messagesEndRef = useRef<HTMLDivElement>(null);

  // Load chat history from localStorage
  useEffect(() => {
    try {
      const saved = localStorage.getItem('aeropool_chatbot_history');
      if (saved) {
        const parsed = JSON.parse(saved);
        if (Array.isArray(parsed) && parsed.length > 0) {
          setMessages(parsed);
        }
      }
    } catch {}
  }, []);

  // Save chat history to localStorage
  useEffect(() => {
    try {
      localStorage.setItem('aeropool_chatbot_history', JSON.stringify(messages));
    } catch {}
  }, [messages]);

  // Auto scroll to bottom
  const scrollToBottom = () => {
    messagesEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  };

  useEffect(() => {
    if (isOpen) {
      scrollToBottom();
    }
  }, [messages, isOpen, isLoading]);

  const handleSendMessage = async (textToSend?: string) => {
    const messageText = (textToSend || input).trim();
    if (!messageText || isLoading) return;

    const userMessage: ChatMessage = {
      id: 'user-' + Date.now().toString(36),
      sender: 'user',
      text: messageText,
      timestamp: new Date().toISOString(),
    };

    const newMessages = [...messages, userMessage];
    setMessages(newMessages);
    setInput('');
    setIsLoading(true);

    try {
      const res = await fetch('/api/chat', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          messages: newMessages,
          context: { user, flight },
        }),
      });

      if (!res.ok) {
        throw new Error(`Chat server returned status ${res.status}`);
      }

      const data = await res.json();
      if (data.success && data.message) {
        setMessages(prev => [...prev, data.message]);
      } else {
        throw new Error(data.error || 'Failed to receive reply');
      }
    } catch (err: any) {
      const errorMessage: ChatMessage = {
        id: 'err-' + Date.now().toString(36),
        sender: 'bot',
        text: "I'm having trouble connecting right now, but AeroPool services are fully operational. You can use the top navigation or quick buttons below to continue.",
        timestamp: new Date().toISOString(),
        quickReplies: ['Find AP101 pool', 'City Rides', 'Demo Controls'],
      };
      setMessages(prev => [...prev, errorMessage]);
    } finally {
      setIsLoading(false);
    }
  };

  const handleClearChat = () => {
    setMessages(INITIAL_MESSAGES);
    try {
      localStorage.removeItem('aeropool_chatbot_history');
    } catch {}
  };

  // Render card widgets inside message bubbles
  const renderCard = (card?: ChatCard) => {
    if (!card) return null;

    if (card.type === 'pool_match') {
      const data = card.data;
      return (
        <div className="mt-3 bg-surface border border-electric-200/90 rounded-2xl p-3.5 shadow-sm space-y-3">
          <div className="flex items-center justify-between border-b border-gray-100 pb-2">
            <div className="flex items-center space-x-1.5">
              <span className="w-6 h-6 rounded-lg bg-electric-100 text-electric-700 flex items-center justify-center">
                <Plane className="w-3.5 h-3.5" />
              </span>
              <span className="font-bold text-xs text-navy-900">Flight {data.flightNumber} Pool</span>
            </div>
            <span className="text-[10px] font-extrabold bg-emerald-100 text-emerald-800 px-2 py-0.5 rounded-full">
              {data.savingsPercent}% SAVINGS
            </span>
          </div>

          <div className="text-xs space-y-1">
            <div className="text-gray-500 text-[11px]">Destination:</div>
            <div className="font-semibold text-navy-900">{data.destination}</div>
          </div>

          <div className="bg-gray-50 rounded-xl p-2 text-xs space-y-1.5">
            <div className="text-[10px] font-bold text-gray-500 uppercase tracking-wider">
              Verified Co-Travellers:
            </div>
            {data.coTravellers.map((traveller, idx) => (
              <div key={idx} className="flex items-center justify-between text-xs">
                <span className="font-medium text-navy-900">{traveller.name}</span>
                <span className="text-[10px] text-sky-700 font-semibold flex items-center space-x-1">
                  <CheckCircle2 className="w-3 h-3 text-sky-600" />
                  <span>{traveller.company || 'Verified ID'}</span>
                </span>
              </div>
            ))}
          </div>

          <div className="flex items-center justify-between pt-1">
            <div>
              <div className="text-[10px] text-gray-500 line-through">₹{data.soloFarePaise / 100} solo</div>
              <div className="text-sm font-black text-navy-900">₹{data.farePaise / 100} <span className="text-[10px] font-normal text-gray-500">/ person</span></div>
            </div>
            <button
              onClick={() => {
                setIsOpen(false);
                router.push('/trip/new');
              }}
              className="bg-electric-600 hover:bg-electric-500 text-white font-bold text-xs py-2 px-3.5 rounded-xl transition-all shadow-sm flex items-center space-x-1"
            >
              <span>Join Pool</span>
              <ArrowRight className="w-3.5 h-3.5" />
            </button>
          </div>
        </div>
      );
    }

    if (card.type === 'fare_breakdown') {
      const data = card.data;
      return (
        <div className="mt-3 bg-surface border border-emerald-200/90 rounded-2xl p-3.5 shadow-sm space-y-2.5">
          <div className="flex items-center justify-between">
            <span className="font-bold text-xs text-navy-900">Live Cost Splitting</span>
            <span className="text-[10px] font-extrabold bg-emerald-100 text-emerald-800 px-2 py-0.5 rounded-full">
              {data.savingsPercent}% OFF
            </span>
          </div>

          <div className="space-y-1.5 text-xs">
            <div className="flex justify-between text-gray-600">
              <span>Solo Airport Cab:</span>
              <span className="line-through">₹{data.soloFarePaise / 100}</span>
            </div>
            <div className="flex justify-between font-bold text-emerald-700 bg-emerald-50/80 p-2 rounded-xl">
              <span>AeroPool Shared ({data.membersCount} people):</span>
              <span>₹{data.poolFarePaise / 100} / person</span>
            </div>
            <div className="text-[11px] text-gray-500 italic text-right">
              You save ₹{data.savingsPaise / 100} total!
            </div>
          </div>
        </div>
      );
    }

    if (card.type === 't45_guarantee') {
      const data = card.data;
      const isFallback = data.status === 'FALLBACK_OFFERED';
      return (
        <div className={`mt-3 rounded-2xl p-3.5 border shadow-sm space-y-2.5 ${isFallback ? 'bg-amber-50/80 border-amber-200 text-amber-950' : 'bg-surface border-blue-200 text-navy-900'}`}>
          <div className="flex items-center justify-between">
            <div className="flex items-center space-x-1.5">
              {isFallback ? <ShieldAlert className="w-4 h-4 text-amber-600" /> : <Shield className="w-4 h-4 text-electric-600" />}
              <span className="font-bold text-xs">T-45 Departure Guarantee</span>
            </div>
            <span className={`text-[10px] font-bold px-2 py-0.5 rounded-full ${isFallback ? 'bg-amber-200 text-amber-900' : 'bg-blue-100 text-blue-800'}`}>
              {data.status}
            </span>
          </div>

          <p className="text-[11px] leading-relaxed text-gray-700">{data.description}</p>

          {isFallback && (
            <div className="grid grid-cols-2 gap-2 pt-1">
              <div className="p-2 bg-white rounded-xl border border-amber-200 text-center">
                <div className="text-[10px] font-bold text-gray-600">Solo Cab</div>
                <div className="text-xs font-black text-navy-900">₹{data.soloCabOffer?.price || 900}</div>
                <div className="text-[9px] text-gray-500">Gate 3 Curbside</div>
              </div>
              <div className="p-2 bg-white rounded-xl border border-amber-200 text-center">
                <div className="text-[10px] font-bold text-gray-600">Airport Shuttle</div>
                <div className="text-xs font-black text-navy-900">₹{data.shuttleOffer?.price || 450}</div>
                <div className="text-[9px] text-gray-500">Every 15 mins</div>
              </div>
            </div>
          )}

          <div className="pt-1">
            <button
              onClick={() => {
                setIsOpen(false);
                router.push('/demo');
              }}
              className="w-full text-center py-1.5 bg-white/90 hover:bg-white text-navy-900 text-[11px] font-bold rounded-xl border border-gray-200 transition-colors"
            >
              Open Demo Guarantee Controls →
            </button>
          </div>
        </div>
      );
    }

    if (card.type === 'city_ride') {
      const data = card.data;
      return (
        <div className="mt-3 bg-surface border border-blue-200 rounded-2xl p-3.5 shadow-sm space-y-2.5">
          <div className="flex items-center justify-between">
            <div className="flex items-center space-x-1.5">
              <Car className="w-4 h-4 text-electric-600" />
              <span className="font-bold text-xs text-navy-900">City Ride Estimate</span>
            </div>
            <span className="text-[10px] font-bold bg-blue-100 text-blue-800 px-2 py-0.5 rounded-full">
              ETA {data.etaMinutes} MINS
            </span>
          </div>

          <div className="text-xs space-y-1">
            <div className="text-[11px] text-gray-500">Route:</div>
            <div className="font-medium text-navy-900">{data.pickup} ➔ {data.dropoff}</div>
          </div>

          <div className="flex items-center justify-between pt-1">
            <div>
              <div className="text-[10px] text-gray-500">Total Fare</div>
              <div className="text-base font-black text-navy-900">₹{data.fare}</div>
            </div>
            <button
              onClick={() => {
                setIsOpen(false);
                router.push('/city');
              }}
              className="bg-electric-600 hover:bg-electric-500 text-white font-bold text-xs py-2 px-3.5 rounded-xl transition-all shadow-sm flex items-center space-x-1"
            >
              <span>Book in City Rides</span>
              <ArrowRight className="w-3.5 h-3.5" />
            </button>
          </div>
        </div>
      );
    }

    return null;
  };

  return (
    <>
      {/* Floating Chat Trigger Launcher Pill */}
      <div className="fixed bottom-20 md:bottom-6 right-5 z-50">
        {!isOpen && (
          <button
            onClick={() => setIsOpen(true)}
            aria-label="Open AeroBot AI Assistant"
            className="flex items-center space-x-2.5 bg-gradient-to-r from-navy-900 via-deep-navy to-electric-600 hover:from-navy-800 hover:to-electric-500 text-white pl-4 pr-5 py-3 rounded-full shadow-2xl transition-all hover:scale-105 active:scale-95 border border-white/20 group"
          >
            <div className="relative">
              <div className="w-8 h-8 rounded-full bg-electric-500 text-white flex items-center justify-center font-bold shadow-inner">
                <Sparkles className="w-4 h-4 animate-pulse" />
              </div>
              <span className="absolute bottom-0 right-0 w-2.5 h-2.5 rounded-full bg-emerald-400 border-2 border-navy-900" />
            </div>
            <div className="text-left">
              <div className="text-xs font-black tracking-tight leading-none group-hover:text-sky-300 transition-colors">
                AeroBot AI
              </div>
              <div className="text-[10px] text-gray-300 font-medium leading-tight mt-0.5">
                Ride Assistant
              </div>
            </div>
          </button>
        )}
      </div>

      {/* Floating Chat Window Modal / Sheet */}
      {isOpen && (
        <div
          role="dialog"
          aria-label="AeroBot AI Chat"
          className="fixed inset-x-3 bottom-3 sm:inset-auto sm:right-6 sm:bottom-6 z-50 w-auto sm:w-[420px] h-[580px] max-h-[85vh] bg-surface rounded-3xl shadow-2xl border border-gray-200/90 flex flex-col overflow-hidden backdrop-blur-xl animate-in fade-in zoom-in-95 duration-200"
        >
          {/* Header */}
          <div className="px-4 py-3.5 bg-gradient-to-r from-navy-900 to-electric-800 text-white flex items-center justify-between border-b border-white/10 flex-shrink-0">
            <div className="flex items-center space-x-2.5">
              <div className="relative">
                <div className="w-9 h-9 rounded-2xl bg-electric-600 text-white flex items-center justify-center shadow-inner">
                  <Bot className="w-5 h-5 text-white" />
                </div>
                <span className="absolute bottom-0 right-0 w-2.5 h-2.5 rounded-full bg-emerald-400 border-2 border-navy-900" />
              </div>
              <div>
                <div className="flex items-center space-x-1.5">
                  <h3 className="text-sm font-black tracking-tight">AeroBot AI</h3>
                  <span className="text-[9px] font-extrabold uppercase bg-sky-400/20 text-sky-200 px-1.5 py-0.5 rounded border border-sky-400/30">
                    PromptWars
                  </span>
                </div>
                <p className="text-[10px] text-gray-300">
                  Airport Co-traveller & City Ride Assistant
                </p>
              </div>
            </div>

            <div className="flex items-center space-x-1">
              <button
                onClick={handleClearChat}
                title="Reset conversation"
                className="p-1.5 text-gray-300 hover:text-white hover:bg-white/10 rounded-lg transition-colors"
              >
                <RotateCcw className="w-4 h-4" />
              </button>
              <button
                onClick={() => setIsOpen(false)}
                title="Minimize chat"
                className="p-1.5 text-gray-300 hover:text-white hover:bg-white/10 rounded-lg transition-colors"
              >
                <X className="w-5 h-5" />
              </button>
            </div>
          </div>

          {/* Subheader simulated badge */}
          <div className="bg-sky-50 px-4 py-1.5 text-[10px] text-sky-800 border-b border-sky-100 flex items-center justify-between flex-shrink-0">
            <span>External integrations simulated for AI Vibeathon 2026</span>
            <span className="font-semibold text-sky-700">T-45 Active</span>
          </div>

          {/* Messages Feed */}
          <div className="flex-1 overflow-y-auto p-4 space-y-3.5 bg-bg/50">
            {messages.map((msg) => {
              const isUser = msg.sender === 'user';
              return (
                <div
                  key={msg.id}
                  className={`flex flex-col ${isUser ? 'items-end' : 'items-start'}`}
                >
                  <div
                    className={`max-w-[85%] rounded-2xl px-3.5 py-2.5 text-xs leading-relaxed shadow-sm ${
                      isUser
                        ? 'bg-electric-600 text-white rounded-br-none'
                        : 'bg-surface text-gray-800 border border-gray-200/80 rounded-bl-none'
                    }`}
                  >
                    <div className="whitespace-pre-wrap">{msg.text}</div>
                    {renderCard(msg.card)}
                  </div>
                  <span className="text-[9px] text-gray-500 mt-1 px-1">
                    {new Date(msg.timestamp).toLocaleTimeString('en-IN', {
                      timeZone: 'Asia/Kolkata',
                      hour: '2-digit',
                      minute: '2-digit',
                    })}
                  </span>
                </div>
              );
            })}

            {isLoading && (
              <div className="flex items-center space-x-2 text-xs text-gray-500 bg-surface border border-gray-200 rounded-2xl px-3.5 py-2.5 w-24">
                <div className="w-1.5 h-1.5 rounded-full bg-electric-500 animate-bounce" />
                <div className="w-1.5 h-1.5 rounded-full bg-electric-500 animate-bounce [animation-delay:0.2s]" />
                <div className="w-1.5 h-1.5 rounded-full bg-electric-500 animate-bounce [animation-delay:0.4s]" />
              </div>
            )}

            <div ref={messagesEndRef} />
          </div>

          {/* Quick Reply Chips */}
          {messages.length > 0 && messages[messages.length - 1].quickReplies && (
            <div className="px-3 py-2 bg-surface border-t border-gray-100 flex items-center space-x-1.5 overflow-x-auto no-scrollbar flex-shrink-0">
              {messages[messages.length - 1].quickReplies?.map((chip, idx) => (
                <button
                  key={idx}
                  onClick={() => handleSendMessage(chip)}
                  disabled={isLoading}
                  className="px-3 py-1 bg-gray-100 hover:bg-electric-50 hover:text-electric-700 text-gray-700 rounded-full text-[11px] font-semibold whitespace-nowrap transition-colors border border-gray-200/60 disabled:opacity-50"
                >
                  {chip}
                </button>
              ))}
            </div>
          )}

          {/* Input Bar */}
          <form
            onSubmit={(e) => {
              e.preventDefault();
              handleSendMessage();
            }}
            className="p-3 bg-surface border-t border-gray-200/80 flex items-center space-x-2 flex-shrink-0"
          >
            <input
              type="text"
              value={input}
              onChange={(e) => setInput(e.target.value)}
              placeholder="Ask AeroBot (e.g. AP101 pool, city cab, T-45)..."
              disabled={isLoading}
              className="flex-1 bg-gray-100 border border-gray-200 rounded-2xl px-3.5 py-2 text-xs focus:outline-none focus:ring-2 focus:ring-electric-500 focus:bg-white text-navy-900 transition-all placeholder:text-gray-500 disabled:opacity-50"
            />
            <button
              type="submit"
              disabled={!input.trim() || isLoading}
              aria-label="Send message"
              className="p-2.5 bg-electric-600 hover:bg-electric-500 disabled:opacity-40 text-white rounded-2xl transition-all shadow-sm active:scale-95"
            >
              <Send className="w-4 h-4" />
            </button>
          </form>
        </div>
      )}
    </>
  );
}
