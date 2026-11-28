'use client';

import React, { useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { Sliders, RotateCcw, FastForward, Play, ShieldAlert, CheckCircle2, ArrowRight } from 'lucide-react';
import { useAeroPool } from '@/lib/context';
import { api } from '@/lib/api';

export default function DemoControlScreen() {
  const router = useRouter();
  const { demoStatus, refreshDemoStatus, setUser } = useAeroPool();

  const [isLoading, setIsLoading] = useState(false);
  const [message, setMessage] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);

  React.useEffect(() => {
    refreshDemoStatus();
  }, []);

  const handleReset = async () => {
    try {
      setIsLoading(true);
      setError(null);
      setMessage(null);
      await api.resetDemo();
      await refreshDemoStatus();
      setMessage('Demo fixtures, flights, and clock successfully reset to initial state!');
    } catch (err: any) {
      setError(err.message || 'Reset failed');
    } finally {
      setIsLoading(false);
    }
  };

  const handleSelectScenario = async (scenario: 'SUCCESSFUL_POOL' | 'NO_MATCH_FALLBACK') => {
    try {
      setIsLoading(true);
      setError(null);
      setMessage(null);
      const res = await api.selectScenario(scenario);
      await refreshDemoStatus();

      // Automatically sign in as scenario user
      const userRes = await api.mockLogin({
        email: scenario === 'SUCCESSFUL_POOL' ? 'aarav@example.com' : 'neha@example.com',
        verification_method:
          scenario === 'SUCCESSFUL_POOL' ? 'MOCK_LINKEDIN' : 'MOCK_CORPORATE_EMAIL',
      });
      setUser(userRes.user);

      setMessage(`Switched to scenario: ${scenario}`);
      if (scenario === 'SUCCESSFUL_POOL') {
        router.push('/trip/new');
      } else {
        router.push('/guarantee/fallback');
      }
    } catch (err: any) {
      setError(err.message || 'Failed to switch scenario');
    } finally {
      setIsLoading(false);
    }
  };

  const handleAdvanceClock = async (minutes: number) => {
    try {
      setIsLoading(true);
      setError(null);
      setMessage(null);
      const res = await api.advanceClock(minutes);
      await refreshDemoStatus();
      setMessage(`Advanced simulated clock by ${minutes} minutes. Guarantee deadline evaluated!`);
    } catch (err: any) {
      setError(err.message || 'Clock advance failed');
    } finally {
      setIsLoading(false);
    }
  };

  const formattedTime = demoStatus?.mockNow
    ? new Date(demoStatus.mockNow).toLocaleTimeString('en-IN', {
        timeZone: 'Asia/Kolkata',
        hour: '2-digit',
        minute: '2-digit',
        hour12: true,
      })
    : new Date().toLocaleTimeString('en-IN', {
        timeZone: 'Asia/Kolkata',
        hour: '2-digit',
        minute: '2-digit',
        hour12: true,
      });

  return (
    <div className="space-y-4 pt-1">
      <div>
        <div className="flex items-center space-x-2">
          <div className="w-8 h-8 rounded-xl bg-navy-900 text-white flex items-center justify-center">
            <Sliders className="w-4 h-4" />
          </div>
          <div>
            <span className="text-[10px] font-bold text-sky-600 uppercase tracking-wider">
              Judge Demonstration
            </span>
            <h1 className="text-xl font-black text-navy-900 tracking-tight">
              Demo Control Center
            </h1>
          </div>
        </div>
        <p className="text-xs text-gray-600 mt-1">
          Deterministic controls to demonstrate both the 85-second successful pooling journey and the T-45 fallback scenario without waiting for real flight times.
        </p>
      </div>

      {message && (
        <div className="p-3 rounded-2xl bg-emerald-50 text-emerald-800 text-xs border border-emerald-200 flex items-center space-x-2">
          <CheckCircle2 className="w-4 h-4 text-emerald-600 flex-shrink-0" />
          <span>{message}</span>
        </div>
      )}

      {error && (
        <div className="p-3 rounded-2xl bg-red-50 text-red-700 text-xs border border-red-200">
          {error}
        </div>
      )}

      {/* Desktop Responsive Split Grid */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        {/* Left Column: Clock and Demo Reset Controls */}
        <div className="lg:col-span-5 space-y-4">
          {/* Current Simulated Clock Status Card */}
          <div className="bg-surface rounded-2xl p-4 border border-gray-200 shadow-sm space-y-3">
            <div className="flex items-center justify-between">
              <span className="text-xs font-bold text-gray-500">Current Server Mock Clock</span>
              <span className="text-[10px] bg-sky-100 text-sky-800 px-2 py-0.5 rounded-full font-bold">
                {demoStatus?.activeScenario || 'SUCCESSFUL_POOL'}
              </span>
            </div>

            <div className="flex items-baseline space-x-2">
              <span className="text-3xl font-black text-navy-900 tabular-nums">
                {formattedTime}
              </span>
              <span className="text-xs text-gray-400 font-semibold">Asia/Kolkata (IST)</span>
            </div>

            {/* Clock Advancement Buttons */}
            <div className="pt-2 border-t border-gray-100">
              <label className="text-[11px] font-semibold text-gray-600 mb-1.5 block">
                Advance Simulated Clock:
              </label>
              <div className="grid grid-cols-3 gap-2">
                <button
                  onClick={() => handleAdvanceClock(15)}
                  disabled={isLoading}
                  className="p-2 rounded-xl bg-gray-50 hover:bg-gray-100 border border-gray-200 text-xs font-semibold text-gray-800 transition-colors flex items-center justify-center space-x-1"
                >
                  <FastForward className="w-3.5 h-3.5 text-navy-700" />
                  <span>+15m</span>
                </button>

                <button
                  onClick={() => handleAdvanceClock(45)}
                  disabled={isLoading}
                  className="p-2 rounded-xl bg-gray-50 hover:bg-gray-100 border border-gray-200 text-xs font-semibold text-gray-800 transition-colors flex items-center justify-center space-x-1"
                >
                  <FastForward className="w-3.5 h-3.5 text-navy-700" />
                  <span>+45m</span>
                </button>

                <button
                  onClick={() => handleAdvanceClock(76)}
                  disabled={isLoading}
                  className="p-2 rounded-xl bg-amber-50 hover:bg-amber-100 border border-amber-300 text-xs font-bold text-amber-900 transition-colors flex items-center justify-center space-x-1"
                >
                  <ShieldAlert className="w-3.5 h-3.5 text-amber-600" />
                  <span>Pass T-45</span>
                </button>
              </div>
            </div>
          </div>

          {/* Reset Demo Fixtures Button */}
          <button
            onClick={handleReset}
            disabled={isLoading}
            className="w-full p-3.5 rounded-2xl bg-gray-50 hover:bg-gray-100 border border-gray-200 text-xs font-bold text-gray-700 transition-colors flex items-center justify-center space-x-2 shadow-sm"
          >
            <RotateCcw className="w-4 h-4 text-gray-500" />
            <span>Reset Demo Data & Clock to Initial State</span>
          </button>
        </div>

        {/* Right Column: Scenario Selectors */}
        <div className="lg:col-span-7 space-y-3">
          <div className="text-xs font-bold text-navy-900 uppercase tracking-wider">Select Deterministic Scenario</div>

        {/* Scenario 1: Successful Pool */}
        <button
          onClick={() => handleSelectScenario('SUCCESSFUL_POOL')}
          disabled={isLoading}
          className="w-full p-4 rounded-2xl bg-surface border border-gray-200 hover:border-electric-500 text-left transition-all shadow-sm hover:shadow-md flex items-center justify-between"
        >
          <div>
            <div className="flex items-center space-x-2">
              <span className="text-sm font-bold text-navy-900">Scenario A: Successful Pool</span>
              <span className="text-[10px] font-bold bg-emerald-100 text-emerald-800 px-1.5 py-0.5 rounded">
                Primary 85s Flow
              </span>
            </div>
            <p className="text-xs text-gray-500 mt-1 leading-relaxed">
              Aarav Sharma (AP101) joins Riya and Kabir in Cyber City pool. Live fare drops to ₹350 per person (65% savings).
            </p>
          </div>
          <Play className="w-4 h-4 text-electric-600 ml-2 flex-shrink-0" />
        </button>

        {/* Scenario 2: No-Match Fallback */}
        <button
          onClick={() => handleSelectScenario('NO_MATCH_FALLBACK')}
          disabled={isLoading}
          className="w-full p-4 rounded-2xl bg-surface border border-gray-200 hover:border-amber-500 text-left transition-all shadow-sm hover:shadow-md flex items-center justify-between"
        >
          <div>
            <div className="flex items-center space-x-2">
              <span className="text-sm font-bold text-navy-900">Scenario B: Fallback Guarantee</span>
              <span className="text-[10px] font-bold bg-amber-100 text-amber-800 px-1.5 py-0.5 rounded">
                T-45 Deadline Flow
              </span>
            </div>
            <p className="text-xs text-gray-500 mt-1 leading-relaxed">
              Neha Kapoor (AP999, Noida) has 0 eligible pool matches. Advancing clock past cutoff triggers automatic solo cab (₹900) and shuttle (₹450) offers.
            </p>
          </div>
          <Play className="w-4 h-4 text-amber-600 ml-2 flex-shrink-0" />
        </button>
        </div>
      </div>
    </div>
  );
}
