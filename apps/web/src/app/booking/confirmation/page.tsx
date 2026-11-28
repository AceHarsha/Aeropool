'use client';

import React from 'react';
import Link from 'next/link';
import { CheckCircle2, MapPin, Clock, Users, ArrowRight, ShieldCheck, Sparkles, Home } from 'lucide-react';
import { StepProgress } from '@/components/common/StepProgress';
import { useAeroPool } from '@/lib/context';

export default function BookingConfirmationScreen() {
  const { activeBooking, flight } = useAeroPool();

  if (!activeBooking?.booking_reference) return <div className="service-card"><h1>No confirmed airport booking</h1><p>Confirm a seat to receive your booking reference.</p><Link href="/" className="text-action">Return home</Link></div>;
  const bookingRef = activeBooking.booking_reference;
  const pickupRaw = flight?.pickupReadyAt || (flight as any)?.pickup_ready_at;
  const pickupDate = pickupRaw ? new Date(pickupRaw) : null;
  const pickupTime = pickupDate && !isNaN(pickupDate.getTime())
    ? pickupDate.toLocaleTimeString('en-IN', {
        timeZone: 'Asia/Kolkata',
        hour: '2-digit',
        minute: '2-digit',
        hour12: true,
      })
    : '15:25 IST';

  return (
    <div className="space-y-4 pt-1">
      <StepProgress currentStep={6} />

      {/* Success Badge & Animation */}
      <div className="bg-surface rounded-3xl border border-gray-200 p-6 text-center shadow-sm space-y-3">
        <div className="w-16 h-16 rounded-full bg-emerald-100 text-emerald-600 flex items-center justify-center mx-auto shadow-inner animate-bounce">
          <CheckCircle2 className="w-10 h-10" />
        </div>

        <div>
          <span className="text-[10px] uppercase font-bold tracking-wider px-2 py-0.5 rounded-full bg-emerald-100 text-emerald-800">
            Pool Confirmed & Guaranteed
          </span>
          <h1 className="text-2xl font-black text-navy-900 tracking-tight mt-1">
            Your Arrival is Sorted!
          </h1>
          <p className="text-xs text-gray-500 mt-1 max-w-xs mx-auto">
            Your shared ride with verified co-travellers is scheduled before your flight departs.
          </p>
        </div>

        {/* Booking Reference Pill */}
        <div className="bg-gray-50 rounded-2xl p-3 border border-gray-100 flex items-center justify-between">
          <span className="text-xs text-gray-400">Booking Reference</span>
          <span className="font-mono text-sm font-extrabold text-navy-900 tracking-wider">
            {bookingRef}
          </span>
        </div>
      </div>

      {/* Pickup Instructions Card */}
      <div className="bg-surface rounded-2xl border border-gray-200 p-4 shadow-sm space-y-3">
        <h3 className="font-bold text-xs uppercase tracking-wider text-gray-500">
          Arrival & Pickup Details
        </h3>

        <div className="space-y-2.5 text-xs">
          <div className="flex items-start space-x-3">
            <MapPin className="w-4 h-4 text-electric-600 mt-0.5 flex-shrink-0" />
            <div>
              <div className="font-bold text-navy-900">Delhi IGI Airport • Terminal 3</div>
              <div className="text-gray-500 text-[11px]">
                {activeBooking?.pickup_instructions || 'Designated AeroPool meeting point at Pillar 10'}
              </div>
            </div>
          </div>

          <div className="flex items-start space-x-3">
            <Clock className="w-4 h-4 text-sky-600 mt-0.5 flex-shrink-0" />
            <div>
              <div className="font-bold text-navy-900">Pickup-Ready Time: {pickupTime}</div>
              <div className="text-gray-500 text-[11px]">Includes 25-minute baggage claim allowance</div>
            </div>
          </div>

          <div className="flex items-start space-x-3">
            <Users className="w-4 h-4 text-emerald-600 mt-0.5 flex-shrink-0" />
            <div>
              <div className="font-bold text-navy-900">3 Verified Co-Travellers</div>
              <div className="text-gray-500 text-[11px]">Riya Mehta, Kabir Sethi, and Aarav Sharma</div>
            </div>
          </div>
        </div>

        <div className="pt-2 border-t border-gray-100 flex items-center justify-between">
          <span className="text-xs text-gray-500">Personal Estimated Share</span>
          <span className="text-lg font-black text-emerald-700">₹350 (65% Saved)</span>
        </div>
      </div>

      {/* Guarantee Notice */}
      <div className="bg-sky-50 rounded-2xl p-3.5 border border-sky-100 flex items-start space-x-2.5 text-xs text-sky-900">
        <ShieldCheck className="w-5 h-5 text-sky-600 flex-shrink-0 mt-0.5" />
        <div className="text-[11px] leading-relaxed">
          <strong>Departure Guarantee Complete:</strong> You entered the flow before T-45 minutes and successfully formed a verified pool. You are protected from airport taxi surge and uncertainty.
        </div>
      </div>

      {/* Actions */}
      <div className="pt-1 flex flex-col gap-2">
        <Link
          href="/"
          className="w-full py-3 bg-navy-900 hover:bg-navy-800 text-white font-bold text-xs rounded-xl shadow-sm text-center transition-colors flex items-center justify-center space-x-1.5"
        >
          <Home className="w-4 h-4" />
          <span>Back to Home</span>
        </Link>
        <Link
          href="/demo"
          className="w-full py-2.5 bg-gray-50 hover:bg-gray-100 text-gray-700 font-semibold text-xs rounded-xl border border-gray-200 text-center transition-colors"
        >
          Open Demo Controls (Try Fallback Scenario)
        </Link>
      </div>
    </div>
  );
}
