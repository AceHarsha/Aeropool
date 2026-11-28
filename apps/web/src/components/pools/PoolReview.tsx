'use client';

import React, { useState, useEffect } from 'react';
import { useRouter } from 'next/navigation';
import { Shield, ArrowRight, CheckSquare, Square, Sparkles } from 'lucide-react';
import { StepProgress } from '@/components/common/StepProgress';
import { FareSplitCard } from '@/components/pools/FareSplitCard';
import { GuaranteeShield } from '@/components/guarantee/GuaranteeShield';
import { useAeroPool } from '@/lib/context';
import { api } from '@/lib/api';
import { FareSplitDetails } from '@aeropool/shared';

export default function FareGuaranteeScreen({ poolId }: { poolId: string }) {
  const router = useRouter();
  const { flight, setActiveBooking } = useAeroPool();

  const [fareDetails, setFareDetails] = useState<FareSplitDetails | null>(null);
  const [guaranteeStatus, setGuaranteeStatus] = useState<any>(null);
  const [acceptTerms, setAcceptTerms] = useState(true);
  const [acknowledgeDemo, setAcknowledgeDemo] = useState(true);

  const [isLoading, setIsLoading] = useState(true);
  const [isConfirming, setIsConfirming] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    async function fetchData() {
      try {
        setIsLoading(true);
        const [fare, guarantee] = await Promise.all([
          api.getFareSplit(poolId),
          api.getGuaranteeStatus(poolId),
        ]);
        setFareDetails(fare);
        setGuaranteeStatus(guarantee);
      } catch (err: any) {
        setError(err.message || 'Failed to load live fare details');
      } finally {
        setIsLoading(false);
      }
    }

    if (poolId) fetchData();
    else { setIsLoading(false); setError("Choose a pool from PoolRadar first."); }
  }, [poolId]);

  const handleConfirmSeat = async () => {
    if (!acceptTerms || !acknowledgeDemo) {
      setError('Please acknowledge the terms and demo simulation to proceed.');
      return;
    }

    try {
      setIsConfirming(true);
      setError(null);
      const res = await api.confirmSeat(poolId);
      setActiveBooking(res);
      router.push('/booking/confirmation');
    } catch (err: any) {
      setError(err.message || 'Seat confirmation failed');
    } finally {
      setIsConfirming(false);
    }
  };

  if (isLoading) {
    return (
      <div className="p-12 text-center">
        <div className="w-8 h-8 border-4 border-electric-500 border-t-transparent rounded-full animate-spin mx-auto mb-2" />
        <div className="text-xs text-gray-500">Calculating dynamic fare split...</div>
      </div>
    );
  }

  if (!fareDetails) return <div role="alert" className="notice error">{error || "Fare is unavailable. Return to PoolRadar and try again."}</div>;

  const cutoffTime = guaranteeStatus?.cutoff_at || flight?.scheduledDepartureAt;

  return (
    <div className="space-y-4 pt-1">
      <StepProgress currentStep={5} />

      <div>
        <span className="text-[11px] font-bold text-sky-600 uppercase tracking-wider">
          Step 5 of 6 • Fare & Guarantee Review
        </span>
        <h1 className="text-xl font-black text-navy-900 tracking-tight mt-0.5">
          Live Split & Departure Guarantee
        </h1>
        <p className="text-xs text-gray-600 mt-1">
          Review dynamic fare savings and departure guarantee protection before confirming your pickup.
        </p>
      </div>

      {error && (
        <div className="p-3 rounded-2xl bg-red-50 text-red-700 text-xs border border-red-200">
          {error}
        </div>
      )}

      {/* Fare Split Card */}
      <FareSplitCard
        soloFarePaise={fareDetails?.solo_fare_paise || 100000}
        individualFarePaise={fareDetails?.fare_per_person_paise || 35000}
        passengerCount={fareDetails?.passenger_count || 3}
        savingsPercent={fareDetails?.savings_percent || 65}
      />

      {/* Guarantee Shield */}
      <GuaranteeShield
        cutoffTime={cutoffTime}
        status={guaranteeStatus?.guarantee_status || 'PROTECTED'}
      />

      {/* Checkboxes */}
      <div className="bg-surface rounded-2xl p-4 border border-gray-200 space-y-2.5 text-xs text-gray-700">
        <label className="flex items-start space-x-2.5 cursor-pointer">
          <input
            type="checkbox"
            checked={acceptTerms}
            onChange={(e) => setAcceptTerms(e.target.checked)}
            className="mt-0.5 h-4 w-4 rounded border-gray-300 text-electric-600 focus:ring-electric-500"
          />
          <span className="text-[11px] leading-tight">
            I agree to meet co-travellers at the designated Terminal 3 pickup point and adhere to mutual ride-sharing trust guidelines.
          </span>
        </label>

        <label className="flex items-start space-x-2.5 cursor-pointer">
          <input
            type="checkbox"
            checked={acknowledgeDemo}
            onChange={(e) => setAcknowledgeDemo(e.target.checked)}
            className="mt-0.5 h-4 w-4 rounded border-gray-300 text-electric-600 focus:ring-electric-500"
          />
          <span className="text-[11px] leading-tight text-gray-500">
            I understand this is an interactive hackathon prototype demonstrating flight-aware pooling and guarantee workflows with simulated booking logic.
          </span>
        </label>
      </div>

      {/* Action CTA */}
      <div className="pt-1">
        <button
          onClick={handleConfirmSeat}
          disabled={isConfirming || !fareDetails || !!error || !acceptTerms || !acknowledgeDemo}
          className="w-full py-3.5 bg-gradient-to-r from-emerald-600 to-sky-600 hover:from-emerald-500 hover:to-sky-500 text-white font-bold text-sm rounded-2xl transition-all shadow-md flex items-center justify-center space-x-2 active:scale-95 disabled:opacity-50"
        >
          {isConfirming ? (
            <span>Locking In Your Seat...</span>
          ) : (
            <>
              <span>Confirm My Seat (₹{(fareDetails?.fare_per_person_paise || 0) / 100})</span>
              <ArrowRight className="w-4 h-4" />
            </>
          )}
        </button>
      </div>
    </div>
  );
}
