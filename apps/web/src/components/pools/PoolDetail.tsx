'use client';

import React, { useState, useEffect } from 'react';
import { useRouter } from 'next/navigation';
import { Users, Clock, Luggage, ArrowRight, ShieldCheck, MapPin } from 'lucide-react';
import { StepProgress } from '@/components/common/StepProgress';
import { TrustPanel } from '@/components/trust/TrustPanel';
import { useAeroPool } from '@/lib/context';
import { api } from '@/lib/api';
import { PoolDTO } from '@aeropool/shared';

export default function PoolDetailScreen({ poolId }: { poolId: string }) {
  const router = useRouter();
  const { flight, tripId, setActivePoolId } = useAeroPool();

  const [pool, setPool] = useState<PoolDTO | null>(null);
  const [members, setMembers] = useState<any[]>([]);
  const [compatibilityScore, setCompatibilityScore] = useState<number>(95);
  const [trustChecklist, setTrustChecklist] = useState<any>(null);
  const [isLoading, setIsLoading] = useState(true);
  const [isJoining, setIsJoining] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    async function fetchPool() {
      try {
        setIsLoading(true);
        const res = await api.getPoolById(poolId);
        setPool(res.pool);
        setMembers(res.members);
        setCompatibilityScore(res.compatibility_score);
        setTrustChecklist(res.trust_checklist);
      } catch (err: any) {
        setError(err.message || 'Failed to fetch pool details');
      } finally {
        setIsLoading(false);
      }
    }

    if (poolId) fetchPool();
    else { setIsLoading(false); setError("Choose a pool from PoolRadar first."); }
  }, [poolId]);

  const handleJoin = async () => {
    if (!tripId || !flight) {
      setError('Missing trip session. Please return to trip setup.');
      return;
    }

    try {
      setIsJoining(true);
      setError(null);
      await api.joinPool(poolId, tripId, flight.id);
      setActivePoolId(poolId);
      router.push(`/pool-review?id=${encodeURIComponent(poolId)}`);
    } catch (err: any) {
      setError(err.message || 'Could not join pool');
    } finally {
      setIsJoining(false);
    }
  };

  if (isLoading) {
    return (
      <div className="p-12 text-center">
        <div className="w-8 h-8 border-4 border-electric-500 border-t-transparent rounded-full animate-spin mx-auto mb-2" />
        <div className="text-xs text-gray-500">Loading pool and trust checks...</div>
      </div>
    );
  }

  if (!pool) return <div role="alert" className="notice error">{error || "Pool not found"}</div>;

  return (
    <div className="space-y-4 pt-1">
      <StepProgress currentStep={4} />

      <div>
        <span className="text-[11px] font-bold text-sky-600 uppercase tracking-wider">
          Step 4 of 6 • Trust & Verification
        </span>
        <h1 className="text-xl font-black text-navy-900 tracking-tight mt-0.5">
          Review Co-Travellers
        </h1>
        <p className="text-xs text-gray-600 mt-1">
          Inspect safety checklist, declared luggage capacity, and verified credentials before reserving your seat.
        </p>
      </div>

      {error && (
        <div className="p-3 rounded-2xl bg-red-50 text-red-700 text-xs border border-red-200">
          {error}
        </div>
      )}

      {/* Pool Header Card */}
      <div className="bg-surface rounded-2xl border border-gray-200 p-4 shadow-sm space-y-2">
        <div className="flex items-center justify-between">
          <div className="flex items-center space-x-1.5 text-xs font-bold text-navy-900">
            <MapPin className="w-4 h-4 text-electric-600" />
            <span>{pool.destinationZoneName}</span>
          </div>
          <span className="text-xs font-mono text-gray-400">#{pool.poolCode}</span>
        </div>

        <div className="flex items-center space-x-4 text-xs text-gray-500 pt-1 border-t border-gray-100">
          <div className="flex items-center space-x-1">
            <Users className="w-3.5 h-3.5 text-gray-400" />
            <span>{members.length} of {pool.maxPassengers} passengers</span>
          </div>
          <span>•</span>
          <div className="flex items-center space-x-1">
            <Luggage className="w-3.5 h-3.5 text-gray-400" />
            <span>Standard Sedan Capacity</span>
          </div>
        </div>
      </div>

      {/* Trust Panel */}
      <TrustPanel
        checklist={trustChecklist}
        members={members}
        compatibilityScore={compatibilityScore}
      />

      {/* Action CTA */}
      <div className="pt-2">
        <button
          onClick={handleJoin}
          disabled={isJoining}
          className="w-full py-3.5 bg-gradient-to-r from-navy-900 to-electric-600 hover:from-navy-800 hover:to-electric-500 text-white font-bold text-sm rounded-2xl transition-all shadow-md flex items-center justify-center space-x-2 active:scale-95 disabled:opacity-50"
        >
          {isJoining ? (
            <span>Reserving Your Seat...</span>
          ) : (
            <>
              <span>Join This Pool</span>
              <ArrowRight className="w-4 h-4" />
            </>
          )}
        </button>
      </div>
    </div>
  );
}
