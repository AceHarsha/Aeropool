'use client';

import React from 'react';
import { RidePreview } from '@/components/city/CityRides';
import Link from 'next/link';
import { Plane, ShieldCheck, Users, Clock, ArrowRight, Sparkles, TrendingDown, CarFront } from 'lucide-react';
import { useAeroPool } from '@/lib/context';

export default function WelcomeScreen() {
  const { user } = useAeroPool();

  return (
    <div className="space-y-8 pt-2">
      {/* Top Section: Split Hero on Desktop */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-stretch">
        {/* Left Column: Main Hero Banner */}
        <div className="lg:col-span-7 bg-gradient-to-br from-navy-900 via-deep-navy to-navy-800 text-white rounded-3xl p-6 sm:p-8 shadow-xl relative overflow-hidden flex flex-col justify-between">
          <div className="absolute top-0 right-0 -mr-12 -mt-12 w-48 h-48 rounded-full bg-sky-500/20 blur-3xl pointer-events-none" />

          <div>
            <div className="inline-flex items-center space-x-1 px-3 py-1 rounded-full bg-sky-500/20 text-sky-300 border border-sky-400/30 text-xs font-bold mb-4">
              <Sparkles className="w-3.5 h-3.5" />
              <span>Flight-Aware Airport Mobility</span>
            </div>

            <h1 className="text-3xl sm:text-4xl lg:text-5xl font-black tracking-tight leading-tight">
              Your airport arrival, <br />
              <span className="text-transparent bg-clip-text bg-gradient-to-r from-sky-400 to-electric-500">
                sorted before you land.
              </span>
            </h1>

            <p className="text-xs sm:text-sm text-gray-300 mt-3 leading-relaxed max-w-xl">
              Pre-plan airport ride sharing before boarding. Match with verified co-travellers from your flight corridor, save up to 65%, with a guaranteed fallback if no pool forms.
            </p>
          </div>

          <div className="mt-8 flex flex-col sm:flex-row gap-3">
            <Link
              href={user?.verificationStatus === 'VERIFIED' ? '/trip/new' : '/login'}
              className="flex items-center justify-center space-x-2 bg-gradient-to-r from-electric-600 to-sky-500 hover:from-electric-500 hover:to-sky-400 text-white font-bold text-sm py-3.5 px-6 rounded-2xl transition-all shadow-md active:scale-95"
            >
              <span>Airport Pool · Get Started</span>
              <ArrowRight className="w-4 h-4" />
            </Link>
            <Link
              href="/demo"
              className="flex items-center justify-center space-x-1.5 bg-white/10 hover:bg-white/15 text-white font-semibold text-xs py-3 px-5 rounded-2xl transition-colors border border-white/15"
            >
              <span>Demo Control Center</span>
            </Link>
          </div>
        </div>

        {/* Right Column: City Rides Card & Quick Preview */}
        <div className="lg:col-span-5 flex flex-col justify-between gap-4">
          <Link
            href="/city"
            className="service-card group hover:border-electric-400 transition-all shadow-md flex-1 flex flex-col justify-between"
          >
            <div>
              <div className="flex items-center justify-between mb-2">
                <span className="eyebrow">EVERYDAY JOURNEYS</span>
                <span className="w-8 h-8 rounded-full bg-blue-50 text-blue-600 flex items-center justify-center group-hover:scale-110 transition-transform">
                  <CarFront className="w-4 h-4" />
                </span>
              </div>
              <h2 className="text-xl font-black text-navy-900 group-hover:text-electric-600 transition-colors">
                City Rides <span aria-hidden="true">↗</span>
              </h2>
              <p className="text-xs text-gray-600 mt-1">
                Book a cab, bike, or auto for your everyday journey across Delhi NCR.
              </p>
            </div>
            <div className="mt-4 pt-3 border-t border-gray-100 flex items-center justify-between">
              <span className="font-bold text-xs text-electric-600">Choose your ride →</span>
              <small className="text-[11px] text-gray-500">No flight needed · Simulated bookings</small>
            </div>
          </Link>

          <RidePreview />
        </div>
      </div>

      {/* 3 Value Pillars in a 3-Column Responsive Grid */}
      <div className="space-y-4">
        <h2 className="text-xs font-bold uppercase tracking-wider text-gray-500 px-1">
          Why AeroPool
        </h2>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-4 sm:gap-6">
          {/* Pillar 1: Save Together */}
          <div className="bg-surface rounded-2xl p-5 border border-gray-200/90 shadow-sm flex flex-col justify-between">
            <div>
              <div className="flex items-center justify-between mb-3">
                <div className="w-10 h-10 rounded-xl bg-emerald-50 text-emerald-600 flex items-center justify-center">
                  <TrendingDown className="w-5 h-5" />
                </div>
                <span className="text-[10px] font-extrabold bg-emerald-100 text-emerald-800 px-2.5 py-0.5 rounded-full">
                  65% OFF
                </span>
              </div>
              <h3 className="text-base font-bold text-navy-900">Save Together</h3>
              <p className="text-xs text-gray-600 mt-1.5 leading-relaxed">
                Transparent live cost splitting turns an illustrative ₹1,000 solo airport cab into ₹350 per person in a three-person pool.
              </p>
            </div>
            <div className="mt-4 pt-3 border-t border-gray-100 text-[11px] text-emerald-700 font-semibold">
              Automatic fare distribution
            </div>
          </div>

          {/* Pillar 2: Travel With Confidence */}
          <div className="bg-surface rounded-2xl p-5 border border-gray-200/90 shadow-sm flex flex-col justify-between">
            <div>
              <div className="flex items-center justify-between mb-3">
                <div className="w-10 h-10 rounded-xl bg-sky-50 text-sky-600 flex items-center justify-center">
                  <ShieldCheck className="w-5 h-5" />
                </div>
                <span className="text-[10px] font-bold bg-sky-100 text-sky-800 px-2.5 py-0.5 rounded-full">
                  VERIFIED
                </span>
              </div>
              <h3 className="text-base font-bold text-navy-900">Travel With Confidence</h3>
              <p className="text-xs text-gray-600 mt-1.5 leading-relaxed">
                Simulated LinkedIn and corporate verification, declared luggage capacity, and reciprocal gender comfort filters.
              </p>
            </div>
            <div className="mt-4 pt-3 border-t border-gray-100 text-[11px] text-sky-700 font-semibold">
              Verified corporate network
            </div>
          </div>

          {/* Pillar 3: Never Get Stranded */}
          <div className="bg-surface rounded-2xl p-5 border border-gray-200/90 shadow-sm flex flex-col justify-between">
            <div>
              <div className="flex items-center justify-between mb-3">
                <div className="w-10 h-10 rounded-xl bg-amber-50 text-amber-600 flex items-center justify-center">
                  <Clock className="w-5 h-5" />
                </div>
                <span className="text-[10px] font-bold bg-amber-100 text-amber-800 px-2.5 py-0.5 rounded-full">
                  T-45 CUTOFF
                </span>
              </div>
              <h3 className="text-base font-bold text-navy-900">Never Get Stranded</h3>
              <p className="text-xs text-gray-600 mt-1.5 leading-relaxed">
                If no match confirms by T-45 minutes before arrival, AeroPool automatically provisions a subsidized solo cab or shuttle.
              </p>
            </div>
            <div className="mt-4 pt-3 border-t border-gray-100 text-[11px] text-amber-700 font-semibold">
              Guaranteed arrival mobility
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
