'use client';

import React from 'react';
import Link from 'next/link';
import { useAeroPool } from '@/lib/context';
import { Plane, ShieldCheck, UserCheck, LogOut } from 'lucide-react';

export function Header() {
  const { user, logout } = useAeroPool();

  return (
    <header className="bg-surface/90 backdrop-blur-md sticky top-0 z-30 border-b border-gray-200">
      <div className="max-w-md mx-auto px-4 h-14 flex items-center justify-between">
        <Link href="/" className="flex items-center space-x-2">
          <div className="w-8 h-8 rounded-xl bg-gradient-to-tr from-navy-900 via-electric-600 to-sky-500 flex items-center justify-center text-white shadow-sm">
            <Plane className="w-4 h-4 transform -rotate-45" />
          </div>
          <div>
            <div className="flex items-center space-x-1">
              <span className="font-bold text-navy-900 tracking-tight text-lg">AeroPool</span>
              <span className="w-1.5 h-1.5 rounded-full bg-sky-500 inline-block"></span>
            </div>
          </div>
        </Link>

        <div className="flex items-center space-x-2">
          {user ? (
            <div className="flex items-center space-x-2">
              <div className="flex items-center space-x-1 bg-gray-50 border border-gray-200 rounded-full px-2.5 py-1">
                <ShieldCheck className="w-3.5 h-3.5 text-emerald-600" />
                <span className="text-xs font-medium text-gray-800 max-w-[90px] truncate">
                  {user.displayName.split(' ')[0]}
                </span>
                <span className="text-[10px] bg-emerald-100 text-emerald-800 px-1 rounded font-semibold">
                  {user.verificationStatus === 'VERIFIED' ? 'VERIFIED' : 'GUEST'}
                </span>
              </div>
              <button
                onClick={logout}
                title="Switch account / Sign out"
                className="text-gray-400 hover:text-red-500 p-1 transition-colors"
              >
                <LogOut className="w-4 h-4" />
              </button>
            </div>
          ) : (
            <Link
              href="/login"
              className="text-xs font-semibold bg-navy-900 hover:bg-navy-800 text-white px-3 py-1.5 rounded-full transition-colors"
            >
              Sign In
            </Link>
          )}
        </div>
      </div>
    </header>
  );
}
