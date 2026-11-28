'use client';

import React, { useState, useEffect } from 'react';
import Link from 'next/link';
import { useAeroPool } from '@/lib/context';
import { Clock, Sliders } from 'lucide-react';

export function DemoTopBar() {
  const { demoStatus } = useAeroPool();
  const [currentDate, setCurrentDate] = useState<Date | null>(null);

  // Initialize and synchronize with mockNow or local IST time
  useEffect(() => {
    if (demoStatus?.mockNow) {
      setCurrentDate(new Date(demoStatus.mockNow));
    } else {
      setCurrentDate(new Date());
    }
  }, [demoStatus?.mockNow]);

  // Live second-by-second IST ticker
  useEffect(() => {
    const timer = setInterval(() => {
      setCurrentDate((prev) => (prev ? new Date(prev.getTime() + 1000) : new Date()));
    }, 1000);
    return () => clearInterval(timer);
  }, []);

  const formattedTime = currentDate
    ? currentDate.toLocaleTimeString('en-IN', {
        timeZone: 'Asia/Kolkata',
        hour: '2-digit',
        minute: '2-digit',
        second: '2-digit',
        hour12: true,
      })
    : new Date().toLocaleTimeString('en-IN', {
        timeZone: 'Asia/Kolkata',
        hour: '2-digit',
        minute: '2-digit',
        second: '2-digit',
        hour12: true,
      });

  const isFallbackScenario = demoStatus?.activeScenario === 'NO_MATCH_FALLBACK';

  return (
    <div className="bg-navy-900 text-white text-xs px-4 py-2 border-b border-navy-800">
      <div className="max-w-7xl mx-auto flex items-center justify-between">
        <div className="flex items-center space-x-2 sm:space-x-3">
          <span className="inline-flex items-center px-1.5 py-0.5 rounded text-[10px] font-semibold bg-sky-500/20 text-sky-400 border border-sky-500/30">
            DEMO
          </span>
          <div className="flex items-center space-x-1.5 text-gray-300">
            <Clock className="w-3.5 h-3.5 text-sky-400 flex-shrink-0 animate-pulse" />
            <span className="font-mono text-[11px] font-medium tracking-tight">
              {formattedTime} IST
            </span>
            {demoStatus?.isClockAdvanced && (
              <span className="text-[10px] text-amber-400 font-medium hidden sm:inline">(Clock +)</span>
            )}
          </div>
        </div>

        <div className="flex items-center space-x-2 sm:space-x-3">
          <span
            className={`text-[10px] px-2 py-0.5 rounded font-medium ${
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
            <span className="font-semibold text-xs">Controls</span>
          </Link>
        </div>
      </div>
    </div>
  );
}
