'use client';

import React, { useState, useEffect } from 'react';
import Link from 'next/link';
import { ShieldAlert, Car, Bus, Check, ArrowRight, Clock, AlertTriangle } from 'lucide-react';
import { FallbackOptionCard } from '@/components/guarantee/FallbackOptionCard';
import { useAeroPool } from '@/lib/context';
import { api } from '@/lib/api';
import { FallbackOfferDTO } from '@aeropool/shared';

export default function FallbackScreen() {
  const { user, refreshDemoStatus } = useAeroPool();
  const [offers, setOffers] = useState<FallbackOfferDTO[]>([]);
  const [guaranteeStatus, setGuaranteeStatus] = useState<string>('PROTECTED');
  const [acceptedRef, setAcceptedRef] = useState<string | null>(null);
  const [isLoading, setIsLoading] = useState(true);
  const [isReserving, setIsReserving] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    async function fetchOffers() {
      try {
        setIsLoading(true);
        const res = await api.getGuaranteeStatus('dummy');
        setGuaranteeStatus(res.guarantee_status);
        setOffers(res.fallback_offers || []);

        const accepted = res.fallback_offers?.find((o) => o.status === 'ACCEPTED');
        if (accepted) {
          setAcceptedRef(accepted.reservationReference || 'FALLBACK-RESERVED');
        }
      } catch (err: any) {
        setError(err.message || 'Could not evaluate fallback offers');
      } finally {
        setIsLoading(false);
      }
    }

    fetchOffers();
  }, []);

  const handleAcceptFallback = async (offerId: string) => {
    try {
      setIsReserving(true);
      setError(null);
      const res = await api.acceptFallback(offerId);
      setAcceptedRef(res.reservation_reference);
      setGuaranteeStatus('FALLBACK_ACCEPTED');
      await refreshDemoStatus();

      // Update offer in local state
      setOffers((prev) =>
        prev.map((o) =>
          o.id === offerId
            ? { ...o, status: 'ACCEPTED' as const, reservationReference: res.reservation_reference }
            : { ...o, status: 'DECLINED' as const }
        )
      );
    } catch (err: any) {
      setError(err.message || 'Failed to reserve fallback ride');
    } finally {
      setIsReserving(false);
    }
  };

  return (
    <div className="space-y-4 pt-1">
      {/* Fallback Banner */}
      <div className="bg-gradient-to-br from-amber-500 to-amber-600 text-white rounded-3xl p-5 shadow-md relative overflow-hidden">
        <div className="flex items-start space-x-3">
          <div className="w-10 h-10 rounded-2xl bg-white/20 flex items-center justify-center flex-shrink-0">
            <ShieldAlert className="w-6 h-6 text-white" />
          </div>
          <div>
            <span className="text-[10px] font-bold uppercase tracking-wider bg-white/20 px-2 py-0.5 rounded-full">
              {guaranteeStatus === 'PROTECTED' ? 'T-45 Protection' : 'T-45 Cutoff Triggered'}
            </span>
            <h1 className="text-xl font-black mt-1">{guaranteeStatus === 'PROTECTED' ? 'Your Departure Is Protected' : 'Departure Guarantee Activated'}</h1>
            <p className="text-xs text-amber-100 mt-1 leading-relaxed">
              {guaranteeStatus === 'PROTECTED' ? 'Your cutoff has not passed. Fallback offers appear if no pool confirms by T-45.' : 'AeroPool offers simulated fallback alternatives when no pool confirms before the cutoff.'}
            </p>
          </div>
        </div>
      </div>

      {error && (
        <div className="p-3 rounded-2xl bg-red-50 text-red-700 text-xs border border-red-200">
          {error}
        </div>
      )}

      {acceptedRef && (
        <div className="bg-emerald-50 border border-emerald-200 rounded-2xl p-4 text-center space-y-2">
          <div className="w-10 h-10 rounded-full bg-emerald-100 text-emerald-600 flex items-center justify-center mx-auto">
            <Check className="w-5 h-5" />
          </div>
          <div>
            <div className="font-extrabold text-sm text-emerald-900">
              Fallback Reservation Confirmed
            </div>
            <div className="font-mono text-xs font-bold text-emerald-700 mt-0.5">
              Ref: {acceptedRef}
            </div>
            <p className="text-[11px] text-emerald-800 mt-1">
              Your ride is waiting at Terminal 3 upon landing. Never get stranded.
            </p>
          </div>
        </div>
      )}

      {/* Available Fallback Offers */}
      <div className="space-y-3">
        <div className="flex items-center justify-between text-xs font-bold text-navy-900 px-1">
          <span>Available Fallback Options</span>
          <span className="text-gray-400 font-normal text-[11px]">Simulated Supply</span>
        </div>

        {isLoading ? (
          <div className="p-8 text-center text-xs text-gray-400">Loading fallback choices...</div>
        ) : offers.length > 0 ? (
          offers.map((offer) => (
            <FallbackOptionCard
              key={offer.id}
              offer={offer}
              onAccept={handleAcceptFallback}
              isLoading={isReserving}
            />
          ))
        ) : (
          <div className="p-4 bg-surface rounded-2xl border border-gray-200 text-center text-xs text-gray-500">
            No fallback offers generated. Make sure clock is advanced past T-45 cutoff.
          </div>
        )}
      </div>

      {/* Simulation Notice */}
      <div className="text-[11px] text-gray-500 bg-gray-50 p-3 rounded-2xl border border-gray-200 leading-relaxed">
        <strong>Integrity Rule:</strong> The prototype demonstrates the fallback decision and reservation workflow without calling real transportation booking or charging real money.
      </div>

      <div className="pt-2">
        <Link
          href="/demo"
          className="w-full py-3 bg-navy-900 hover:bg-navy-800 text-white font-bold text-xs rounded-xl shadow-sm text-center transition-colors flex items-center justify-center space-x-1.5"
        >
          <span>Open Demo Controls</span>
          <ArrowRight className="w-4 h-4" />
        </Link>
      </div>
    </div>
  );
}
