'use client';

import React, { useState } from 'react';
import { useRouter } from 'next/navigation';
import { ShieldCheck, ArrowRight, UserCheck, Briefcase } from 'lucide-react';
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
    if (!customEmail) return;
    try {
      setLoadingKey('custom');
      setError(null);
      const res = await api.mockLogin({
        email: customEmail,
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
    <div className="space-y-5 pt-2">
      <div>
        <span className="text-[11px] font-bold text-sky-600 uppercase tracking-wider">
          Step 1 • Identity Layer
        </span>
        <h1 className="text-2xl font-black text-navy-900 tracking-tight mt-0.5">
          Sign in & Verify
        </h1>
        <p className="text-xs text-gray-600 mt-1">
          AeroPool requires verified traveller status before pool participation. Choose a seeded fixture below to begin the demo flow.
        </p>
      </div>

      {error && (
        <div className="p-3 rounded-2xl bg-red-50 text-red-700 text-xs border border-red-200">
          {error}
        </div>
      )}

      {/* 1-Click Seeded Demo Logins */}
      <div className="space-y-3">
        <div className="text-xs font-bold text-gray-700">Seeded Judge Demo Profiles</div>

        {DEMO_ACCOUNTS.map((acc) => (
          <button
            key={acc.key}
            onClick={() => handleLogin(acc)}
            disabled={loadingKey !== null}
            className={`w-full text-left p-4 rounded-2xl border transition-all shadow-sm flex items-center justify-between ${
              acc.key === 'aarav'
                ? 'bg-surface border-electric-300 ring-2 ring-electric-500/10 hover:border-electric-500'
                : 'bg-surface border-gray-200 hover:border-gray-300'
            }`}
          >
            <div className="flex items-center space-x-3">
              <div className="w-10 h-10 rounded-full bg-navy-900 text-white font-black text-sm flex items-center justify-center flex-shrink-0">
                {acc.name.charAt(0)}
              </div>
              <div>
                <div className="flex items-center space-x-1.5">
                  <span className="text-sm font-bold text-navy-900">{acc.name}</span>
                  <span className="text-[10px] bg-emerald-100 text-emerald-800 font-bold px-1.5 py-0.5 rounded">
                    VERIFIED
                  </span>
                </div>
                <div className="text-xs text-gray-500 mt-0.5">
                  {acc.role} • {acc.company}
                </div>
                <div className="text-[10px] text-sky-600 font-medium mt-0.5">
                  {acc.flight} • {acc.badge}
                </div>
              </div>
            </div>

            <div className="flex items-center text-gray-400">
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
      <div className="bg-surface rounded-2xl p-4 border border-gray-200 space-y-3">
        <div className="text-xs font-bold text-gray-700 flex items-center space-x-1.5">
          <Briefcase className="w-4 h-4 text-gray-500" />
          <span>Or sign in with corporate email</span>
        </div>

        <form onSubmit={handleCustomLogin} className="space-y-2.5">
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
      <div className="bg-sky-50 rounded-2xl p-3 border border-sky-100 flex items-start space-x-2 text-[11px] text-sky-900">
        <ShieldCheck className="w-4 h-4 text-sky-600 mt-0.5 flex-shrink-0" />
        <p>
          <strong>Simulated Verification Notice:</strong> This prototype simulates LinkedIn and corporate email verification without requiring real OAuth credentials. Identity checks are marked as simulated demo data.
        </p>
      </div>
    </div>
  );
}
