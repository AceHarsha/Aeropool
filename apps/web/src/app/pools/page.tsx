'use client';

import React, { useState, useEffect } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { Search, Plus, AlertCircle, ArrowRight, ShieldAlert, Sparkles, Plane, Clock } from 'lucide-react';
import { StepProgress } from '@/components/common/StepProgress';
import { PoolMatchCard } from '@/components/pools/PoolMatchCard';
import { GuaranteeShield } from '@/components/guarantee/GuaranteeShield';
import { useAeroPool } from '@/lib/context';
import { api } from '@/lib/api';
import { PoolMatchResult } from '@aeropool/shared';

export default function PoolRadarScreen() {
  const router = useRouter();
  const { flight, tripId, setActivePoolId } = useAeroPool();

  const [matches, setMatches] = useState<PoolMatchResult[]>([]);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    async function fetchMatches() {
      if (!flight || !tripId) {
        setIsLoading(false);
        return;
      }

      const destinationZoneId =
        localStorage.getItem('aeropool_selected_zone') || 'DEL_GUR_CYBER';

      try {
        setIsLoading(true);
        const res = await api.getAvailablePools(flight.id, destinationZoneId, tripId);
        setMatches(res.matches);
      } catch (err: any) {
        setError(err.message || 'Failed to fetch available pools');
      } finally {
        setIsLoading(false);
      }
    }

    fetchMatches();
  }, [flight, tripId]);

  const handleCreatePool = async () => {
    if (!flight || !tripId) return;
    const destinationZoneId =
      localStorage.getItem('aeropool_selected_zone') || 'DEL_GUR_CYBER';

    try {
      setIsLoading(true);
      const res = await api.createPool({
        trip_id: tripId,
        flight_id: flight.id,
        destination_zone_id: destinationZoneId,
      });
      setActivePoolId(res.pool.id);
      router.push(`/pools/${res.pool.id}`);
    } catch (err: any) {
      setError(err.message || 'Could not create pool');
    } finally {
      setIsLoading(false);
    }
  };

  return (
    <div className="space-y-5 pt-1">
      <StepProgress currentStep={3} />

      <div>
        <div className="flex items-center space-x-2">
          <span className="text-[11px] font-bold text-sky-600 uppercase tracking-wider">
            Step 3 of 6 • Match Radar
          </span>
          <span className="inline-flex items-center space-x-1 px-1.5 py-0.5 rounded text-[10px] font-bold bg-emerald-100 text-emerald-800">
            <Sparkles className="w-2.5 h-2.5" />
            <span>AI Corridor Sync</span>
          </span>
        </div>
        <h1 className="text-2xl font-black text-navy-900 tracking-tight mt-0.5">
          Available Co-Travellers
        </h1>
        <p className="text-xs text-gray-600 mt-1">
          Matches discovered based on flight corridor landing overlap, baggage capacity, and trust filters.
        </p>
      </div>

      {error && (
        <div className="p-3.5 rounded-2xl bg-red-50 text-red-700 text-xs border border-red-200">
          {error}
        </div>
      )}

      {/* Responsive Split Grid on Desktop */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
        {/* Left Column: Discovered Pools List */}
        <div className="lg:col-span-7 space-y-4">
          {isLoading ? (
            <div className="p-8 text-center space-y-3 bg-surface rounded-3xl border border-gray-200 shadow-sm">
              <div className="w-10 h-10 border-4 border-electric-500 border-t-transparent rounded-full animate-spin mx-auto" />
              <div className="text-xs font-bold text-navy-900">Scanning Arrival Radar...</div>
              <p className="text-[11px] text-gray-500">Checking landing time overlap & luggage fit</p>
            </div>
          ) : matches.length > 0 ? (
            <div className="space-y-3">
              <div className="flex items-center justify-between text-xs text-gray-500 px-1">
                <span>Found <strong>{matches.length} compatible pool</strong></span>
                <span className="text-[11px] text-emerald-600 font-semibold">Sorted by match score</span>
              </div>

              {matches.map((pool) => (
                <PoolMatchCard key={pool.pool_id} pool={pool} />
              ))}

              <div className="pt-2 text-center">
                <button
                  onClick={handleCreatePool}
                  className="text-xs font-semibold text-gray-500 hover:text-navy-900 underline"
                >
                  Or create a new private pool
                </button>
              </div>
            </div>
          ) : (
            <div className="bg-surface rounded-3xl border border-gray-200 p-6 text-center space-y-4 shadow-sm">
              <div className="w-12 h-12 rounded-2xl bg-amber-50 text-amber-600 flex items-center justify-center mx-auto">
                <ShieldAlert className="w-6 h-6" />
              </div>

              <div>
                <h3 className="font-extrabold text-sm text-navy-900">No Compatible Co-Travellers Yet</h3>
                <p className="text-xs text-gray-500 mt-1 max-w-xs mx-auto leading-relaxed">
                  {!flight
                    ? 'Set up your flight corridor to discover verified co-travellers.'
                    : 'No other passengers have formed a pool for this arrival window yet. Your Departure Guarantee is tracking your flight.'}
                </p>
              </div>

              <div className="pt-2 flex flex-col gap-2">
                {!flight ? (
                  <Link
                    href="/trip/new"
                    className="w-full py-3 bg-navy-900 hover:bg-navy-800 text-white font-bold text-xs rounded-xl shadow-sm transition-colors"
                  >
                    Set Up My Flight
                  </Link>
                ) : (
                  <>
                    <button
                      onClick={handleCreatePool}
                      className="w-full py-3 bg-navy-900 hover:bg-navy-800 text-white font-bold text-xs rounded-xl shadow-sm transition-colors"
                    >
                      Create My Searchable Pool
                    </button>
                    <Link
                      href="/guarantee/fallback"
                      className="w-full py-2.5 bg-gray-50 hover:bg-gray-100 text-gray-700 font-semibold text-xs rounded-xl border border-gray-200 transition-colors"
                    >
                      View T-45 Guaranteed Fallback
                    </Link>
                  </>
                )}
              </div>
            </div>
          )}
        </div>

        {/* Right Column: Flight Overview & Guarantee Shield */}
        <div className="lg:col-span-5 space-y-4">
          <GuaranteeShield status={matches.length > 0 ? 'PROTECTED' : 'FALLBACK_OFFERED'} />

          {flight && (
            <div className="service-card city-stack space-y-2.5 shadow-sm">
              <div className="flex items-center justify-between pb-2 border-b border-gray-100">
                <div className="flex items-center space-x-2">
                  <Plane className="w-4 h-4 text-electric-600" />
                  <span className="font-bold text-xs text-navy-900">{flight.flightNumber}</span>
                </div>
                <span className="text-[10px] bg-sky-100 text-sky-800 px-2 py-0.5 rounded-full font-bold">
                  {flight.originAirportCode || 'BOM'} → {flight.destinationAirportCode || 'DEL'}
                </span>
              </div>
              <div className="flex items-center justify-between text-xs text-gray-600">
                <span>Landing Buffer</span>
                <span className="font-semibold text-navy-900">+25 min Baggage Claim</span>
              </div>
              <div className="flex items-center justify-between text-xs text-gray-600">
                <span>Arrival Matching Window</span>
                <span className="font-semibold text-navy-900">±30 Minutes</span>
              </div>
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
