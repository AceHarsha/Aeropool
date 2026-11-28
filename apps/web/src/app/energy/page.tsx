'use client';

import React from 'react';
import dynamic from 'next/dynamic';
import Link from 'next/link';
import { ArrowLeft, Zap } from 'lucide-react';

const GraftEnergy = dynamic(() => import('@/components/energy/GraftEnergy'), {
  ssr: false,
  loading: () => (
    <div className="bg-surface rounded-2xl p-4 border border-gray-200 shadow-sm animate-pulse space-y-2">
      <div className="h-4 bg-gray-200 rounded w-1/3"></div>
      <div className="h-6 bg-gray-200 rounded w-2/3"></div>
      <div className="h-3 bg-gray-200 rounded w-1/2"></div>
    </div>
  ),
});

const GraftApp = dynamic(() => import('@/components/energy/GraftApp'), {
  ssr: false,
  loading: () => <div className="text-xs text-gray-400">Loading Graft App...</div>,
});

export default function EnergyPage() {
  return (
    <div className="space-y-4 pt-1 max-w-md mx-auto">
      <div className="flex items-center space-x-2">
        <Link
          href="/profile"
          className="w-8 h-8 rounded-xl bg-gray-100 hover:bg-gray-200 flex items-center justify-center text-gray-700 transition-colors"
        >
          <ArrowLeft className="w-4 h-4" />
        </Link>
        <div>
          <span className="text-[10px] font-bold text-sky-600 uppercase tracking-wider">
            Green Mobility Integration
          </span>
          <h1 className="text-xl font-black text-navy-900 tracking-tight flex items-center gap-1.5">
            <Zap className="w-5 h-5 text-amber-500" />
            Energy Price Service
          </h1>
        </div>
      </div>

      <div className="bg-surface rounded-2xl p-4 border border-gray-200 shadow-sm text-center">
        <span className="text-[10px] font-bold text-sky-600 uppercase tracking-wider block mb-1">
          Graftcode React Hello World
        </span>
        <GraftApp />
      </div>

      <GraftEnergy />
    </div>
  );
}
