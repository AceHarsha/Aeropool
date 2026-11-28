'use client';

import React from 'react';
import { RidePreview } from '@/components/city/CityRides';
import Link from 'next/link';
import { Plane, ShieldCheck, Users, Clock, ArrowRight, Sparkles, TrendingDown } from 'lucide-react';
import { useAeroPool } from '@/lib/context';

export default function WelcomeScreen() {
  const { user } = useAeroPool();

  return (
    <div className="space-y-6 pt-2">
      {/* Hero Card */}
      <div className="bg-gradient-to-br from-navy-900 via-deep-navy to-navy-800 text-white rounded-3xl p-6 shadow-xl relative overflow-hidden">
        <div className="absolute top-0 right-0 -mr-6 -mt-6 w-32 h-32 rounded-full bg-sky-500/20 blur-2xl pointer-events-none" />

        <div className="inline-flex items-center space-x-1 px-2.5 py-1 rounded-full bg-sky-500/20 text-sky-300 border border-sky-400/30 text-[11px] font-bold mb-4">
          <Sparkles className="w-3 h-3" />
          <span>Flight-Aware Airport Mobility</span>
        </div>

        <h1 className="text-2xl sm:text-3xl font-black tracking-tight leading-tight">
          Your airport arrival, <br />
          <span className="text-transparent bg-clip-text bg-gradient-to-r from-sky-400 to-electric-500">
            sorted before you land.
          </span>
        </h1>

        <p className="text-xs sm:text-sm text-gray-300 mt-2.5 leading-relaxed">
          Pre-plan airport ride sharing before boarding. Match with verified co-travellers from your flight corridor, save up to 65%, with a guaranteed fallback if no pool forms.
        </p>

        <div className="mt-6 flex flex-col sm:flex-row gap-2.5">
          <Link
            href={user?.verificationStatus === 'VERIFIED' ? '/trip/new' : '/login'}
            className="flex items-center justify-center space-x-2 bg-gradient-to-r from-electric-600 to-sky-500 hover:from-electric-500 hover:to-sky-400 text-white font-bold text-sm py-3 px-5 rounded-2xl transition-all shadow-md active:scale-95"
          >
            <span>Airport Pool · Get Started</span>
            <ArrowRight className="w-4 h-4" />
          </Link>
          <Link
            href="/demo"
            className="flex items-center justify-center space-x-1.5 bg-white/10 hover:bg-white/15 text-white font-semibold text-xs py-2.5 px-4 rounded-2xl transition-colors border border-white/15"
          >
            <span>Demo Control Center</span>
          </Link>
        </div>
      </div>

      <Link href="/city" className="service-card block">
        <span className="eyebrow">EVERYDAY JOURNEYS</span><h2>City Rides <span aria-hidden="true">↗</span></h2>
        <p>Book a cab, bike, or auto for your everyday journey.</p>
        <div className="mt-4 font-bold text-blue-600">Choose your ride →</div>
        <small>No flight needed · Simulated bookings</small>
      </Link>
      <RidePreview />
      {/* 3 Value Pillars */}
      <div className="space-y-3">
        <h2 className="text-xs font-bold uppercase tracking-wider text-gray-500 px-1">
          Why AeroPool
        </h2>

        {/* Pillar 1: Save Together */}
        <div className="bg-surface rounded-2xl p-4 border border-gray-200/90 shadow-sm flex items-start space-x-3.5">
          <div className="w-10 h-10 rounded-xl bg-emerald-50 text-emerald-600 flex items-center justify-center flex-shrink-0">
            <TrendingDown className="w-5 h-5" />
          </div>
          <div>
            <div className="flex items-center justify-between">
              <h3 className="text-sm font-bold text-navy-900">Save Together</h3>
              <span className="text-[10px] font-extrabold bg-emerald-100 text-emerald-800 px-2 py-0.5 rounded-full">
                65% OFF
              </span>
            </div>
            <p className="text-xs text-gray-600 mt-1 leading-relaxed">
              Transparent live cost splitting turns an illustrative ₹1,000 solo airport cab into ₹350 per person in a three-person pool.
            </p>
          </div>
        </div>

        {/* Pillar 2: Travel With Confidence */}
        <div className="bg-surface rounded-2xl p-4 border border-gray-200/90 shadow-sm flex items-start space-x-3.5">
          <div className="w-10 h-10 rounded-xl bg-sky-50 text-sky-600 flex items-center justify-center flex-shrink-0">
            <ShieldCheck className="w-5 h-5" />
          </div>
          <div>
            <div className="flex items-center justify-between">
              <h3 className="text-sm font-bold text-navy-900">Travel With Confidence</h3>
              <span className="text-[10px] font-bold bg-sky-100 text-sky-800 px-2 py-0.5 rounded-full">
                VERIFIED
              </span>
            </div>
            <p className="text-xs text-gray-600 mt-1 leading-relaxed">
              Simulated LinkedIn and corporate verification, declared luggage capacity, and reciprocal gender comfort filters.
            </p>
          </div>
        </div>

        {/* Pillar 3: Never Get Stranded */}
        <div className="bg-surface rounded-2xl p-4 border border-gray-200/90 shadow-sm flex items-start space-x-3.5">
          <div className="w-10 h-10 rounded-xl bg-electric-50 text-electric-600 flex items-center justify-center flex-shrink-0">
            <Clock className="w-5 h-5" />
          </div>
          <div>
            <div className="flex items-center justify-between">
              <h3 className="text-sm font-bold text-navy-900">Never Get Stranded</h3>
              <span className="text-[10px] font-bold bg-electric-100 text-electric-800 px-2 py-0.5 rounded-full">
                T-45 CUTOFF
              </span>
            </div>
            <p className="text-xs text-gray-600 mt-1 leading-relaxed">
              Strict departure guarantee: if no compatible pool confirms by 45 minutes before flight departure, receive a simulated fallback offer immediately.
            </p>
          </div>
        </div>
      </div>

      {/* Trust & Simulation Integrity Disclaimer */}
      <div className="text-center text-[11px] text-gray-400 py-2 border-t border-gray-200/70">
        PromptWars x Echo Engineer’s AI VIBEATHON 2026 Prototype.
        <br />
        External transport booking & verification integrations are simulated for demonstration.
      </div>
    </div>
  );
}
