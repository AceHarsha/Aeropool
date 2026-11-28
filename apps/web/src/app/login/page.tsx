'use client';

import React, { useState } from 'react';
import { useRouter } from 'next/navigation';
import { ShieldCheck, ArrowRight, UserCheck, Briefcase, Lock, CheckCircle2, Building, Sparkles } from 'lucide-react';
import { useAeroPool } from '@/lib/context';
import { api } from '@/lib/api';

const DEMO_ACCOUNTS = [
  {
    key: 'aarav',
    name: 'Aarav Sharma',
    email: 'aarav@example.com',
    role: 'Software Engineer',
    company: 'TechCorp',
    method: 'MOCK_LINKEDIN' as const,
    badge: 'Primary Demo (Successful Pool)',
    flight: 'AP101 (BOM -> DEL)',
  },
  {
    key: 'neha',
    name: 'Neha Kapoor',
    email: 'neha@example.com',
    role: 'Strategy Consultant',
    company: 'Consulting.in',
    method: 'MOCK_CORPORATE_EMAIL' as const,
    badge: 'Fallback Scenario (No Match)',
    flight: 'AP999 (BOM -> DEL)',
  },
  {
    key: 'riya',
    name: 'Riya Mehta',
    email: 'riya@example.com',
    role: 'Product Lead',
    company: 'InnovateX',
    method: 'MOCK_CORPORATE_EMAIL' as const,
    badge: 'Pool Creator',
    flight: 'AP102 (BLR -> DEL)',
  },
];

export default function LoginScreen() {
  const router = useRouter();
  const { setUser } = useAeroPool();
  const [loadingKey, setLoadingKey] = useState<string | null>(null);
  const [customEmail, setCustomEmail] = useState('');
  const [error, setError] = useState<string | null>(null);

  const handleLogin = async (account: (typeof DEMO_ACCOUNTS)[0]) => {
    try {
      setLoadingKey(account.key);
      setError(null);
      const res = await api.mockLogin({
        email: account.email,
        full_name: account.name,
        verification_method: account.method,
      });
      setUser(res.user);
      router.push('/trip/new');
    } catch (err: any) {
      setError(err.message || 'Login failed');
    } finally {
      setLoadingKey(null);
    }
  };

  const handleCustomLogin = async (e: React.FormEvent) => {
    e.preventDefault();
    const trimmed = customEmail.trim().toLowerCase();
    if (!trimmed) return;

    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(trimmed)) {
      setError('Please enter a valid email address.');
      return;
    }

    const freeDomains = ['gmail.com', 'yahoo.com', 'hotmail.com', 'outlook.com', 'icloud.com', 'aol.com', 'mail.com', 'proton.me', 'protonmail.com'];
    const domain = trimmed.split('@')[1];
    if (freeDomains.includes(domain)) {
      setError('Please use an official corporate or work email domain (e.g. name@company.com). Free personal email providers are not eligible for verified corporate pooling.');
      return;
    }

    try {
      setLoadingKey('custom');
      setError(null);
      const res = await api.mockLogin({
        email: trimmed,
        verification_method: 'MOCK_CORPORATE_EMAIL',
      });
      setUser(res.user);
      router.push('/trip/new');
    } catch (err: any) {
      setError(err.message || 'Login failed');
    } finally {
      setLoadingKey(null);
    }
  };

  return (
    <div className="pt-2">
      {/* Desktop Responsive Split Grid */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
        {/* Left Column: Sign In Controls */}
        <div className="lg:col-span-7 space-y-5">
          <div>
            <span className="text-[11px] font-bold text-sky-600 uppercase tracking-wider">
              Step 1 • Identity Layer
            </span>
            <h1 className="text-2xl sm:text-3xl font-black text-navy-900 tracking-tight mt-0.5">
              Sign in & Verify
            </h1>
            <p className="text-xs sm:text-sm text-gray-600 mt-1">
              AeroPool requires verified traveller status before pool participation. Choose a seeded fixture below to begin the demo flow.
            </p>
          </div>

          {error && (
            <div className="p-3.5 rounded-2xl bg-red-50 text-red-700 text-xs border border-red-200">
              {error}
            </div>
          )}

          {/* 1-Click Seeded Demo Logins */}
          <div className="space-y-3">
            <div className="text-xs font-bold text-gray-700 uppercase tracking-wider">
              Seeded Judge Demo Profiles
            </div>

            {DEMO_ACCOUNTS.map((acc) => (
              <button
                key={acc.key}
                onClick={() => handleLogin(acc)}
                disabled={loadingKey !== null}
                className={`w-full text-left p-4 rounded-2xl border transition-all shadow-sm flex items-center justify-between ${
                  acc.key === 'aarav'
                    ? 'bg-surface border-electric-300 ring-2 ring-electric-500/10 hover:border-electric-500 hover:shadow-md'
                    : 'bg-surface border-gray-200 hover:border-gray-300 hover:shadow-md'
                }`}
              >
                <div className="flex items-center space-x-3.5">
                  <div className="w-11 h-11 rounded-full bg-navy-900 text-white font-black text-sm flex items-center justify-center flex-shrink-0 shadow-sm">
                    {acc.name.charAt(0)}
                  </div>
                  <div>
                    <div className="flex items-center space-x-2">
                      <span className="text-sm sm:text-base font-bold text-navy-900">{acc.name}</span>
                      <span className="text-[10px] bg-emerald-100 text-emerald-800 font-bold px-1.5 py-0.5 rounded">
                        VERIFIED
                      </span>
                    </div>
                    <div className="text-xs text-gray-500 mt-0.5">
                      {acc.role} • {acc.company}
                    </div>
                    <div className="text-[11px] text-sky-600 font-medium mt-0.5">
                      {acc.flight} • {acc.badge}
                    </div>
                  </div>
                </div>

                <div className="flex items-center text-gray-400 pl-2">
                  {loadingKey === acc.key ? (
                    <span className="text-xs text-electric-600 font-semibold animate-pulse">
                      Signing in...
                    </span>
                  ) : (
                    <ArrowRight className="w-4 h-4 text-navy-900" />
                  )}
                </div>
              </button>
            ))}
          </div>

          {/* Custom Work Email Form */}
          <div className="bg-surface rounded-2xl p-5 border border-gray-200 space-y-3 shadow-sm">
            <div className="text-xs font-bold text-gray-700 flex items-center space-x-2">
              <Briefcase className="w-4 h-4 text-gray-500" />
              <span>Or sign in with corporate email</span>
            </div>

            <form onSubmit={handleCustomLogin} className="space-y-3">
              <input
                type="email"
                value={customEmail}
                onChange={(e) => setCustomEmail(e.target.value)}
                placeholder="you@company.com"
                className="w-full text-xs px-3.5 py-2.5 rounded-xl border border-gray-300 focus:outline-none focus:ring-2 focus:ring-electric-500"
              />
              <button
                type="submit"
                disabled={!customEmail || loadingKey !== null}
                className="w-full py-2.5 bg-navy-900 hover:bg-navy-800 text-white text-xs font-bold rounded-xl transition-colors disabled:opacity-50"
              >
                {loadingKey === 'custom' ? 'Verifying...' : 'Continue with Work Email'}
              </button>
            </form>
          </div>

          {/* Simulated Verification Notice */}
          <div className="bg-sky-50 rounded-2xl p-3.5 border border-sky-100 flex items-start space-x-2.5 text-xs text-sky-900">
            <ShieldCheck className="w-4 h-4 text-sky-600 mt-0.5 flex-shrink-0" />
            <p>
              <strong>Simulated Verification Notice:</strong> This prototype simulates LinkedIn and corporate email verification without requiring real OAuth credentials. Identity checks are marked as simulated demo data.
            </p>
          </div>
        </div>

        {/* Right Column: Desktop Trust & Explanation Panel */}
        <div className="lg:col-span-5 space-y-4">
          <div className="bg-surface rounded-3xl border border-gray-200 p-6 shadow-sm space-y-5">
            <div className="flex items-center space-x-3 pb-3 border-b border-gray-100">
              <div className="w-10 h-10 rounded-xl bg-emerald-50 text-emerald-600 flex items-center justify-center">
                <ShieldCheck className="w-5 h-5" />
              </div>
              <div>
                <h3 className="font-bold text-sm text-navy-900">AeroPool Trust Framework</h3>
                <p className="text-xs text-gray-500">How verified co-traveller pooling works</p>
              </div>
            </div>

            <div className="space-y-4 text-xs text-gray-600">
              <div className="flex items-start space-x-3">
                <div className="w-6 h-6 rounded-lg bg-sky-50 text-sky-600 flex items-center justify-center flex-shrink-0 mt-0.5">
                  <Building className="w-3.5 h-3.5" />
                </div>
                <div>
                  <h4 className="font-bold text-navy-900 text-xs">Verified Professional Profiles</h4>
                  <p className="mt-0.5">
                    Co-travellers are validated against simulated corporate domains or LinkedIn profiles before entering any pool corridor.
                  </p>
                </div>
              </div>

              <div className="flex items-start space-x-3">
                <div className="w-6 h-6 rounded-lg bg-emerald-50 text-emerald-600 flex items-center justify-center flex-shrink-0 mt-0.5">
                  <Sparkles className="w-3.5 h-3.5" />
                </div>
                <div>
                  <h4 className="font-bold text-navy-900 text-xs">Flight Arrival Synchronization</h4>
                  <p className="mt-0.5">
                    Pools only match travellers landing within 30 minutes of each other with standard 25-minute baggage claim buffers.
                  </p>
                </div>
              </div>

              <div className="flex items-start space-x-3">
                <div className="w-6 h-6 rounded-lg bg-amber-50 text-amber-600 flex items-center justify-center flex-shrink-0 mt-0.5">
                  <Lock className="w-3.5 h-3.5" />
                </div>
                <div>
                  <h4 className="font-bold text-navy-900 text-xs">T-45 Departure Guarantee</h4>
                  <p className="mt-0.5">
                    Never get stranded. If no pool forms by 45 minutes prior to departure, a solo cab or airport shuttle fallback is automatically dispatched.
                  </p>
                </div>
              </div>
            </div>

            <div className="p-3 bg-gray-50 rounded-xl border border-gray-200/80 text-[11px] text-gray-500 flex items-center justify-between">
              <span>Judge Testing Mode Active</span>
              <span className="font-mono text-sky-600 font-bold">24h Prototype</span>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
