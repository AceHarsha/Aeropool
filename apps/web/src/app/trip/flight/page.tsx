'use client';

import React, { useState, useEffect } from 'react';
import { useRouter } from 'next/navigation';
import { ArrowRight, Clock, ShieldCheck, Sparkles } from 'lucide-react';
import { StepProgress } from '@/components/common/StepProgress';
import { FlightStatusCard } from '@/components/pools/FlightStatusCard';
import { GuaranteeShield } from '@/components/guarantee/GuaranteeShield';
import { useAeroPool } from '@/lib/context';
import { api } from '@/lib/api';

export default function FlightSyncScreen() {
  const router = useRouter();
  const { flight, setTripId, sessionReady } = useAeroPool();
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    if (sessionReady && !flight) {
      router.push('/trip/new');
    }
  }, [flight, router, sessionReady]);

  if (!flight) return null;

  const handleFindPool = async () => {
    setIsLoading(true);
    setError(null);
    try {
      const destinationZoneId =
        localStorage.getItem('aeropool_selected_zone') || 'DEL_GUR_CYBER';
      const luggageSize = localStorage.getItem('aeropool_selected_luggage') || 'MEDIUM';
      const genderPref =
        localStorage.getItem('aeropool_selected_gender_pref') || 'ANY';

      // Call /trips/plan to persist traveller's intent and lock guarantee eligibility
      const planRes = await api.planTrip({
        flight_id: flight.id,
        destination_zone_id: destinationZoneId,
        luggage_size: luggageSize,
        gender_preference: genderPref,
      });

      setTripId(planRes.trip_id);
      router.push('/pools');
    } catch (err: any) {
      setError(err.message || 'Could not initiate pool search');
    } finally {
      setIsLoading(false);
    }
  };

  const departureRaw = flight.scheduledDepartureAt || (flight as any).scheduled_departure_at;
  const departureDate = departureRaw ? new Date(departureRaw) : null;
  const isDepartureValid = departureDate && !isNaN(departureDate.getTime());

  const departureTime = isDepartureValid
    ? departureDate.toLocaleTimeString('en-IN', {
        timeZone: 'Asia/Kolkata',
        hour: '2-digit',
        minute: '2-digit',
        hour12: true,
      })
    : '--:--';

  // Calculate cutoff: scheduledDepartureAt - 45 mins
  const cutoffDate = isDepartureValid
    ? new Date(departureDate.getTime() - 45 * 60 * 1000).toISOString()
    : new Date(Date.now() + 75 * 60 * 1000).toISOString();

  return (
    <div className="space-y-4 pt-1">
      <StepProgress currentStep={2} />

      <div>
        <span className="text-[11px] font-bold text-sky-600 uppercase tracking-wider">
          Step 2 of 6 • FlightSync
        </span>
        <h1 className="text-xl font-black text-navy-900 tracking-tight mt-0.5">
          Flight Verified & Synced
        </h1>
        <p className="text-xs text-gray-600 mt-1">
          AeroPool calculates your estimated arrival and adds a 25-minute baggage claim buffer to synchronize with compatible co-travellers.
        </p>
      </div>

      {error && (
        <div className="p-3 rounded-2xl bg-red-50 text-red-700 text-xs border border-red-200">
          {error}
        </div>
      )}

      {/* Flight Card */}
      <FlightStatusCard
        flight={flight}
        pickupReadyAt={flight.pickupReadyAt}
        baggageBufferMinutes={25}
      />

      {/* Departure Guarantee Shield */}
      <GuaranteeShield cutoffTime={cutoffDate} status="PROTECTED" />

      {/* Action CTA */}
      <div className="pt-2">
        <button
          onClick={handleFindPool}
          disabled={isLoading}
          className="w-full py-3.5 bg-gradient-to-r from-navy-900 to-electric-600 hover:from-navy-800 hover:to-electric-500 text-white font-bold text-sm rounded-2xl transition-all shadow-md flex items-center justify-center space-x-2 active:scale-95 disabled:opacity-50"
        >
          {isLoading ? (
            <span>Evaluating Compatible Pools...</span>
          ) : (
            <>
              <span>Find My Pool</span>
              <ArrowRight className="w-4 h-4" />
            </>
          )}
        </button>
      </div>
    </div>
  );
}
