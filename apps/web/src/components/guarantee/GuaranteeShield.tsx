'use client';

import React from 'react';
import { Shield, ShieldAlert, Clock, AlertCircle } from 'lucide-react';

interface GuaranteeShieldProps {
  cutoffTime?: string;
  status?: string;
  isConfirmed?: boolean;
}

export function GuaranteeShield({
  cutoffTime,
  status = 'PROTECTED',
  isConfirmed = false,
}: GuaranteeShieldProps) {
  const cutoffDate = cutoffTime ? new Date(cutoffTime) : null;
  const isCutoffValid = cutoffDate && !isNaN(cutoffDate.getTime());

  const formattedCutoff = isCutoffValid
    ? cutoffDate.toLocaleTimeString('en-IN', {
        timeZone: 'Asia/Kolkata',
        hour: '2-digit',
        minute: '2-digit',
        hour12: true,
      })
    : '--:--';

  const isProtected = status === 'PROTECTED';
  const isPoolConfirmed = status === 'POOL_CONFIRMED' || isConfirmed;
  const isFallbackOffered = status === 'FALLBACK_OFFERED';
  const isFallbackAccepted = status === 'FALLBACK_ACCEPTED';

  return (
    <div className="rounded-2xl border p-4 bg-surface shadow-sm relative overflow-hidden">
      <div className="flex items-start space-x-3">
        <div
          className={`w-10 h-10 rounded-xl flex items-center justify-center flex-shrink-0 ${
            isPoolConfirmed
              ? 'bg-emerald-100 text-emerald-700'
              : isFallbackOffered
              ? 'bg-amber-100 text-amber-700'
              : 'bg-electric-50 text-electric-600'
          }`}
        >
          {isFallbackOffered ? (
            <ShieldAlert className="w-6 h-6" />
          ) : (
            <Shield className="w-6 h-6" />
          )}
        </div>

        <div className="flex-1">
          <div className="flex items-center justify-between">
            <h4 className="font-bold text-sm text-navy-900">T-45 Departure Guarantee</h4>
            <span
              className={`text-[10px] px-2 py-0.5 rounded-full font-bold uppercase tracking-wider ${
                isPoolConfirmed
                  ? 'bg-emerald-100 text-emerald-800'
                  : isFallbackOffered
                  ? 'bg-amber-100 text-amber-800 animate-pulse'
                  : isFallbackAccepted
                  ? 'bg-blue-100 text-blue-800'
                  : 'bg-sky-100 text-sky-800'
              }`}
            >
              {status}
            </span>
          </div>

          <p className="text-xs text-gray-600 mt-1 leading-relaxed">
            {isPoolConfirmed
              ? 'Your shared seat is confirmed! Your airport arrival is completely locked in.'
              : isFallbackOffered
              ? 'The T-45 pooling cutoff has passed without a confirmed match. A simulated fallback ride is ready for you!'
              : isFallbackAccepted
              ? 'Fallback ride reserved. You are guaranteed a pickup upon landing.'
              : `If a compatible pool does not form by T-45 minutes before departure (${formattedCutoff} IST), you automatically receive a guaranteed fallback offer.`}
          </p>

          <div className="mt-2.5 flex items-center space-x-3 text-[11px] text-gray-500">
            <span className="flex items-center space-x-1">
              <Clock className="w-3.5 h-3.5 text-gray-400" />
              <span>Decision cutoff: <strong>{formattedCutoff} IST</strong></span>
            </span>
            <span>•</span>
            <span>Never get stranded</span>
          </div>
        </div>
      </div>
    </div>
  );
}
