'use client';

import React from 'react';
import { Car, Bus, Clock, ShieldCheck, Check } from 'lucide-react';
import { FallbackOfferDTO } from '@aeropool/shared';

interface FallbackOptionCardProps {
  offer: FallbackOfferDTO;
  onAccept: (offerId: string) => void;
  isLoading?: boolean;
}

export function FallbackOptionCard({
  offer,
  onAccept,
  isLoading = false,
}: FallbackOptionCardProps) {
  const isSoloCab = offer.offerType === 'DISCOUNTED_SOLO_CAB';
  const priceInr = Math.round(offer.estimatedPricePaise / 100);

  return (
    <div
      className={`rounded-3xl border p-4 shadow-sm transition-all space-y-3 ${
        isSoloCab
          ? 'bg-surface border-electric-200 ring-2 ring-electric-500/10'
          : 'bg-surface border-gray-200'
      }`}
    >
      <div className="flex items-center justify-between">
        <div className="flex items-center space-x-2">
          <div
            className={`w-9 h-9 rounded-xl flex items-center justify-center ${
              isSoloCab ? 'bg-electric-50 text-electric-600' : 'bg-sky-50 text-sky-600'
            }`}
          >
            {isSoloCab ? <Car className="w-5 h-5" /> : <Bus className="w-5 h-5" />}
          </div>
          <div>
            <div className="font-bold text-sm text-navy-900">
              {isSoloCab ? 'Protected Solo Ride' : 'Airport Shuttle'}
            </div>
            <div className="text-[11px] text-gray-500">{offer.providerName}</div>
          </div>
        </div>

        <div className="text-right">
          <div className="text-lg font-black text-navy-900 tabular-nums">₹{priceInr}</div>
          <div className="text-[10px] text-emerald-600 font-bold">
            {isSoloCab ? '10% Guarantee Discount' : 'Budget Friendly'}
          </div>
        </div>
      </div>

      <div className="flex items-center space-x-3 text-xs text-gray-600 bg-gray-50 p-2.5 rounded-xl border border-gray-100">
        <div className="flex items-center space-x-1">
          <Clock className="w-3.5 h-3.5 text-gray-400" />
          <span>Wait: ~{offer.estimatedWaitMinutes} mins</span>
        </div>
        <span>•</span>
        <div className="flex items-center space-x-1">
          <ShieldCheck className="w-3.5 h-3.5 text-emerald-600" />
          <span>Guaranteed Departure</span>
        </div>
      </div>

      <button
        onClick={() => onAccept(offer.id)}
        disabled={isLoading || offer.status === 'ACCEPTED'}
        className={`w-full py-2.5 rounded-xl font-bold text-xs transition-colors shadow-sm flex items-center justify-center space-x-1.5 ${
          offer.status === 'ACCEPTED'
            ? 'bg-emerald-600 text-white cursor-default'
            : isSoloCab
            ? 'bg-electric-600 hover:bg-electric-700 text-white'
            : 'bg-navy-900 hover:bg-navy-800 text-white'
        }`}
      >
        {offer.status === 'ACCEPTED' ? (
          <>
            <Check className="w-4 h-4" />
            <span>Reserved</span>
          </>
        ) : isLoading ? (
          <span>Reserving...</span>
        ) : (
          <span>Reserve This Fallback Ride</span>
        )}
      </button>
    </div>
  );
}
