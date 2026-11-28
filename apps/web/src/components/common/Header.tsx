'use client';

import React from 'react';
import Link from 'next/link';
import { usePathname } from 'next/navigation';
import { useAeroPool } from '@/lib/context';
import { Plane, ShieldCheck, LogOut, Car, Activity, User, Sliders, Sparkles } from 'lucide-react';

export function Header() {
  const pathname = usePathname();
  const { user, logout } = useAeroPool();

  const navLinks = [
    { href: '/', label: 'Home' },
    { href: '/trip/new', label: 'Airport Pool' },
    { href: '/city', label: 'City Rides' },
    { href: '/rides', label: 'My Rides' },
    { href: '/activity', label: 'Activity' },
    { href: '/profile', label: 'Profile' },
  ];

  return (
    <header className="bg-surface/90 backdrop-blur-md sticky top-0 z-30 border-b border-gray-200 shadow-sm">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-16 flex items-center justify-between">
        {/* Logo and Brand */}
        <div className="flex items-center space-x-6">
          <Link href="/" className="flex items-center space-x-2.5 group">
            <div className="w-9 h-9 rounded-xl bg-gradient-to-tr from-navy-900 via-electric-600 to-sky-500 flex items-center justify-center text-white shadow-sm transition-transform group-hover:scale-105">
              <Plane className="w-4 h-4 transform -rotate-45" />
            </div>
            <div>
              <div className="flex items-center space-x-1.5">
                <span className="font-black text-navy-900 tracking-tight text-xl">AeroPool</span>
                <span className="w-2 h-2 rounded-full bg-sky-500 inline-block"></span>
              </div>
            </div>
          </Link>

          {/* Desktop Navigation Links */}
          <nav className="hidden md:flex items-center space-x-1" aria-label="Desktop navigation">
            {navLinks.map((item) => {
              const isActive = pathname === item.href || (item.href !== '/' && pathname.startsWith(item.href));
              return (
                <Link
                  key={item.href}
                  href={item.href}
                  className={`px-3.5 py-2 rounded-xl text-xs font-bold transition-all ${
                    isActive
                      ? 'bg-electric-50 text-electric-600 shadow-sm'
                      : 'text-gray-600 hover:text-navy-900 hover:bg-gray-100'
                  }`}
                  aria-current={isActive ? 'page' : undefined}
                >
                  {item.label}
                </Link>
              );
            })}
          </nav>
        </div>

        {/* Right Action / Profile Controls */}
        <div className="flex items-center space-x-3">
          <Link
            href="/demo"
            className="hidden sm:inline-flex items-center space-x-1 px-3 py-1.5 rounded-xl border border-sky-200 bg-sky-50/80 hover:bg-sky-100 text-sky-800 text-xs font-bold transition-colors"
          >
            <Sliders className="w-3.5 h-3.5 text-sky-600" />
            <span>Demo Scenarios</span>
          </Link>

          {user ? (
            <div className="flex items-center space-x-2">
              <Link
                href="/profile"
                className="flex items-center space-x-2 bg-gray-50 hover:bg-gray-100 border border-gray-200 rounded-full px-3 py-1.5 transition-colors"
              >
                <div className="w-6 h-6 rounded-full bg-navy-900 text-white font-bold text-xs flex items-center justify-center">
                  {(user.displayName || user.fullName || 'U').charAt(0).toUpperCase()}
                </div>
                <div className="flex flex-col text-left">
                  <span className="text-xs font-bold text-navy-900 max-w-[100px] truncate leading-tight">
                    {(user.displayName || user.fullName || '').split(' ')[0]}
                  </span>
                  <span className="text-[9px] text-emerald-700 font-bold uppercase tracking-wider leading-none">
                    {user.verificationStatus === 'VERIFIED' ? 'Verified' : 'Guest'}
                  </span>
                </div>
              </Link>
              <button
                onClick={logout}
                title="Switch account / Sign out"
                className="text-gray-400 hover:text-red-500 p-2 rounded-lg hover:bg-gray-100 transition-colors"
                aria-label="Sign out"
              >
                <LogOut className="w-4 h-4" />
              </button>
            </div>
          ) : (
            <Link
              href="/login"
              className="text-xs font-bold bg-navy-900 hover:bg-navy-800 text-white px-4 py-2 rounded-xl transition-all shadow-sm hover:shadow"
            >
              Sign In
            </Link>
          )}
        </div>
      </div>
    </header>
  );
}
