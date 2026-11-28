'use client';

import React, { useState, useEffect } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { Search, Plus, AlertCircle, ArrowRight, ShieldAlert, Sparkles } from 'lucide-react';
import { StepProgress } from '@/components/common/StepProgress';
import { PoolMatchCard } from '@/components/pools/PoolMatchCard';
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
      if (!flight || !tripId) return;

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
      router.push(`/pool-detail?id=${encodeURIComponent(res.pool.id)}`);
    } catch (err: any) {
      setError(err.message || 'Failed to create pool');
      setIsLoading(false);
    }
  };

  return (
    <div className="space-y-4 pt-1">
      <StepProgress currentStep={3} />

      <div className="flex items-center justify-between">
        <div>
          <span className="text-[11px] font-bold text-sky-600 uppercase tracking-wider">
            Step 3 of 6 • PoolRadar
          </span>
          <h1 className="text-xl font-black text-navy-900 tracking-tight mt-0.5">
            Compatible Pools
          </h1>
          <p className="text-xs text-gray-600 mt-1">
            Matching passengers landing within 30 minutes with identical destination corridors.
          </p>
        </div>
      </div>

      {error && (
        <div className="p-3 rounded-2xl bg-red-50 text-red-700 text-xs border border-red-200">
          {error}
        </div>
      )}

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

          {/* Secondary Action */}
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
        /* Empty State */
        <div className="bg-surface rounded-3xl border border-gray-200 p-6 text-center space-y-4 shadow-sm">
          <div className="w-12 h-12 rounded-2xl bg-amber-50 text-amber-600 flex items-center justify-center mx-auto">
            <ShieldAlert className="w-6 h-6" />
          </div>

          <div>
            <h3 className="font-extrabold text-sm text-navy-900">No Compatible Co-Travellers Yet</h3>
            <p className="text-xs text-gray-500 mt-1 max-w-xs mx-auto leading-relaxed">
              No other passengers have formed a pool for your exact destination window yet. Your Departure Guarantee is tracking your flight.
            </p>
          </div>

          <div className="pt-2 flex flex-col gap-2">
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
              Check Departure Guarantee Status
            </Link>
          </div>
        </div>
      )}
    </div>
  );
}
