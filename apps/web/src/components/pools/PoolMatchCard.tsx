'use client';

import React from 'react';
import Link from 'next/link';
import { ShieldCheck, Users, Luggage, ArrowRight, Star, Clock } from 'lucide-react';
import { PoolMatchResult } from '@aeropool/shared';

interface PoolMatchCardProps {
  pool: PoolMatchResult;
}

export function PoolMatchCard({ pool }: PoolMatchCardProps) {
  const fareInr = Math.round(pool.estimated_fare_paise / 100);
  const pickupTime = new Date(pool.pickup_ready_at).toLocaleTimeString('en-IN', {
    timeZone: 'Asia/Kolkata',
    hour: '2-digit',
    minute: '2-digit',
    hour12: true,
  });

  return (
    <div className="bg-surface rounded-3xl border border-gray-200 p-4 shadow-sm hover:shadow-md transition-all space-y-3.5">
      {/* Top row: Match Score & Available Seats */}
      <div className="flex items-center justify-between">
        <div className="flex items-center space-x-2">
          <span className="text-xs font-black px-2.5 py-1 rounded-full bg-emerald-50 text-emerald-700 border border-emerald-200 tabular-nums">
            {pool.compatibility_score}% Compatible
          </span>
          <span className="text-xs text-gray-400 font-mono">#{pool.pool_code.split('-')[3] || 'POOL'}</span>
        </div>

        <div className="flex items-center space-x-1 text-xs text-gray-600 bg-gray-50 px-2 py-0.5 rounded-full border border-gray-100">
          <Users className="w-3.5 h-3.5 text-navy-800" />
          <span className="font-semibold">{pool.member_count} of 4 joined</span>
        </div>
      </div>

      {/* Co-traveller avatar previews */}
      <div className="flex items-center justify-between">
        <div className="flex items-center space-x-2">
          <div className="flex -space-x-2 overflow-hidden">
            {pool.members_preview.map((m) => (
              <div
                key={m.id}
                title={`${m.displayName} (Flight ${m.flightNumber})`}
                className="inline-block h-8 w-8 rounded-full ring-2 ring-white bg-navy-900 text-white font-bold text-xs flex items-center justify-center shadow-sm"
              >
                {m.displayName.charAt(0)}
              </div>
            ))}
            <div className="inline-block h-8 w-8 rounded-full ring-2 ring-white bg-electric-100 text-electric-700 font-bold text-[11px] flex items-center justify-center shadow-sm border border-electric-200">
              +You
            </div>
          </div>
          <div>
            <div className="text-xs font-semibold text-navy-900">
              {pool.members_preview.map((m) => m.displayName.split(' ')[0]).join(', ')}
            </div>
            <div className="text-[10px] text-gray-500 flex items-center space-x-1">
              <ShieldCheck className="w-3 h-3 text-emerald-600" />
              <span>Verified Professionals</span>
            </div>
          </div>
        </div>

        <div className="text-right">
          <div className="text-xs text-gray-400">Estimated share</div>
          <div className="text-lg font-black text-navy-900 tabular-nums">₹{fareInr}</div>
        </div>
      </div>

      {/* Match highlights & pickup time */}
      <div className="bg-gray-50 rounded-2xl p-2.5 text-xs text-gray-600 space-y-1 border border-gray-100">
        <div className="flex items-center justify-between text-[11px]">
          <span className="flex items-center space-x-1 text-gray-500">
            <Clock className="w-3 h-3 text-sky-600" />
            <span>Expected Pickup:</span>
          </span>
          <span className="font-bold text-navy-900 tabular-nums">{pickupTime} IST</span>
        </div>
        {pool.match_reasons.slice(0, 2).map((reason, idx) => (
          <div key={idx} className="text-[11px] text-emerald-700 flex items-center space-x-1">
            <span>✓</span>
            <span>{reason}</span>
          </div>
        ))}
      </div>

      {/* Action CTA */}
      <Link
        href={`/pool-detail?id=${encodeURIComponent(pool.pool_id)}`}
        className="w-full flex items-center justify-center space-x-1 bg-navy-900 hover:bg-navy-800 text-white text-xs font-bold py-2.5 rounded-xl transition-colors shadow-sm"
      >
        <span>View Trust Details & Join</span>
        <ArrowRight className="w-3.5 h-3.5" />
      </Link>
    </div>
  );
}
