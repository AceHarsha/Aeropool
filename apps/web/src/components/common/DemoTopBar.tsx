'use client';

import React from 'react';
import Link from 'next/link';
import { useAeroPool } from '@/lib/context';
import { Clock, Sliders, ShieldCheck } from 'lucide-react';

export function DemoTopBar() {
  const { demoStatus } = useAeroPool();

  const formattedTime = demoStatus?.mockNow
    ? new Date(demoStatus.mockNow).toLocaleTimeString('en-IN', {
        timeZone: 'Asia/Kolkata',
        hour: '2-digit',
        minute: '2-digit',
        hour12: true,
      })
    : '--:--';

  const isFallbackScenario = demoStatus?.activeScenario === 'NO_MATCH_FALLBACK';

  return (
    <div className="bg-navy-900 text-white text-xs px-4 py-2 border-b border-navy-800">
      <div className="max-w-md mx-auto flex items-center justify-between">
        <div className="flex items-center space-x-2">
          <span className="inline-flex items-center px-1.5 py-0.5 rounded text-[10px] font-semibold bg-sky-500/20 text-sky-400 border border-sky-500/30">
            DEMO
          </span>
          <div className="flex items-center space-x-1 text-gray-300">
            <Clock className="w-3.5 h-3.5 text-sky-400" />
            <span className="font-mono text-[11px]">{formattedTime} IST</span>
            {demoStatus?.isClockAdvanced && (
              <span className="text-[10px] text-amber-400 font-medium">(Clock +)</span>
            )}
          </div>
        </div>

        <div className="flex items-center space-x-2">
          <span
            className={`text-[10px] px-1.5 py-0.5 rounded font-medium ${
              isFallbackScenario
                ? 'bg-amber-500/20 text-amber-300 border border-amber-500/30'
                : 'bg-emerald-500/20 text-emerald-300 border border-emerald-500/30'
            }`}
          >
            {isFallbackScenario ? 'Fallback Mode' : 'Pool Match Mode'}
          </span>
          <Link
            href="/demo"
            className="flex items-center space-x-1 text-gray-300 hover:text-white hover:underline transition-colors"
          >
            <Sliders className="w-3 h-3 text-sky-400" />
            <span className="font-semibold">Controls</span>
          </Link>
        </div>
      </div>
    </div>
  );
}
