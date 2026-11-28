'use client';

import React, { useState, useEffect } from 'react';
import { useRouter } from 'next/navigation';
import { Plane, MapPin, Luggage, Users, ArrowRight, ShieldCheck } from 'lucide-react';
import { StepProgress } from '@/components/common/StepProgress';
import { useAeroPool } from '@/lib/context';
import { api } from '@/lib/api';
import { DESTINATION_ZONES, AIRPORTS } from '@aeropool/shared';

export default function TripSetupScreen() {
  const router = useRouter();
  const { user, setFlight } = useAeroPool();

  const [flightNumber, setFlightNumber] = useState('AP101');
  const [flightDate, setFlightDate] = useState(new Date().toISOString().split('T')[0]);
  const [airportCode, setAirportCode] = useState('DEL');
  const [destinationZoneId, setDestinationZoneId] = useState('DEL_GUR_CYBER');
  const [luggageSize, setLuggageSize] = useState<'SMALL' | 'MEDIUM' | 'LARGE'>('MEDIUM');
  const [genderPreference, setGenderPreference] = useState<'ANY' | 'SAME_GENDER' | 'WOMEN_ONLY'>('ANY');

  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  // If user is logged in as Neha, default to her scenario values
  useEffect(() => {
    if (user?.email === 'neha@example.com') {
      setFlightNumber('AP999');
      setDestinationZoneId('DEL_NOIDA_18');
      setGenderPreference('WOMEN_ONLY');
    }
  }, [user]);

  const handleSyncFlight = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setIsLoading(true);

    try {
      // 1. Sync flight data
      const flightRes = await api.syncFlight(flightNumber, flightDate);
      setFlight(flightRes.flight);

      // 2. Update user preferences if changed
      await api.updatePreferences({
        destination_zone_id: destinationZoneId,
        luggage_size: luggageSize,
        gender_preference: genderPreference,
      });

      // Save user choices to localStorage for seamless step transition
      localStorage.setItem('aeropool_selected_zone', destinationZoneId);
      localStorage.setItem('aeropool_selected_luggage', luggageSize);
      localStorage.setItem('aeropool_selected_gender_pref', genderPreference);

      router.push('/trip/flight');
    } catch (err: any) {
      setError(err.message || 'Could not find that flight in the demo schedule. Try AP101.');
    } finally {
      setIsLoading(false);
    }
  };

  return (
    <div className="space-y-4 pt-1">
      <StepProgress currentStep={1} />

      <div>
        <span className="text-[11px] font-bold text-sky-600 uppercase tracking-wider">
          Step 1 of 6 • Trip Setup
        </span>
        <h1 className="text-xl font-black text-navy-900 tracking-tight mt-0.5">
          Enter Flight & Destination
        </h1>
        <p className="text-xs text-gray-600 mt-1">
          Provide your flight and arrival details so AeroPool can calculate your exact pickup readiness and discover compatible pools.
        </p>
      </div>

      {error && (
        <div className="p-3 rounded-2xl bg-red-50 text-red-700 text-xs border border-red-200">
          {error}
        </div>
      )}

      <form onSubmit={handleSyncFlight} className="space-y-3.5">
        {/* Flight Number & Date */}
        <div className="bg-surface rounded-2xl p-4 border border-gray-200 shadow-sm space-y-3">
          <div className="flex items-center space-x-2 text-xs font-bold text-navy-900">
            <Plane className="w-4 h-4 text-electric-600" />
            <span>Flight Details</span>
          </div>

          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className="text-[11px] font-medium text-gray-500 mb-1 block">Flight Number</label>
              <input
                type="text"
                value={flightNumber}
                onChange={(e) => setFlightNumber(e.target.value.toUpperCase())}
                placeholder="e.g. AP101"
                required
                className="w-full text-xs font-bold uppercase tracking-wider px-3 py-2 rounded-xl border border-gray-300 focus:outline-none focus:ring-2 focus:ring-electric-500"
              />
            </div>

            <div>
              <label className="text-[11px] font-medium text-gray-500 mb-1 block">Date</label>
              <input
                type="date"
                value={flightDate}
                onChange={(e) => setFlightDate(e.target.value)}
                required
                className="w-full text-xs px-3 py-2 rounded-xl border border-gray-300 focus:outline-none focus:ring-2 focus:ring-electric-500"
              />
            </div>
          </div>

          <div className="text-[10px] text-gray-500 flex items-center justify-between">
            <span>Supported Demo Flights: <strong>AP101, AP102, AP103, AP999</strong></span>
          </div>
        </div>

        {/* Airport & Destination Zone */}
        <div className="bg-surface rounded-2xl p-4 border border-gray-200 shadow-sm space-y-3">
          <div className="flex items-center space-x-2 text-xs font-bold text-navy-900">
            <MapPin className="w-4 h-4 text-electric-600" />
            <span>Airport & Destination Zone</span>
          </div>

          <div>
            <label className="text-[11px] font-medium text-gray-500 mb-1 block">Arrival Airport</label>
            <select
              value={airportCode}
              onChange={(e) => setAirportCode(e.target.value)}
              className="w-full text-xs font-medium px-3 py-2 rounded-xl border border-gray-300 focus:outline-none focus:ring-2 focus:ring-electric-500 bg-white"
            >
              {AIRPORTS.map((a) => (
                <option key={a.code} value={a.code}>
                  {a.name} ({a.code})
                </option>
              ))}
            </select>
          </div>

          <div>
            <label className="text-[11px] font-medium text-gray-500 mb-1 block">
              Destination Corridor
            </label>
            <select
              value={destinationZoneId}
              onChange={(e) => setDestinationZoneId(e.target.value)}
              className="w-full text-xs font-medium px-3 py-2 rounded-xl border border-gray-300 focus:outline-none focus:ring-2 focus:ring-electric-500 bg-white"
            >
              {DESTINATION_ZONES.map((z) => (
                <option key={z.zone_id} value={z.zone_id}>
                  {z.name} (Solo Cab: ₹{z.sample_solo_fare_inr})
                </option>
              ))}
            </select>
          </div>
        </div>

        {/* Luggage & Gender Preference */}
        <div className="bg-surface rounded-2xl p-4 border border-gray-200 shadow-sm space-y-3">
          <div className="flex items-center space-x-2 text-xs font-bold text-navy-900">
            <Luggage className="w-4 h-4 text-electric-600" />
            <span>Luggage & Comfort Preferences</span>
          </div>

          <div>
            <label className="text-[11px] font-medium text-gray-500 mb-1.5 block">
              Luggage Declaration
            </label>
            <div className="grid grid-cols-3 gap-2">
              {[
                { size: 'SMALL' as const, label: 'Small', sub: 'Backpack (1 unit)' },
                { size: 'MEDIUM' as const, label: 'Medium', sub: 'Suitcase (2 units)' },
                { size: 'LARGE' as const, label: 'Large', sub: '2 Bags (3 units)' },
              ].map((l) => (
                <button
                  type="button"
                  key={l.size}
                  onClick={() => setLuggageSize(l.size)}
                  className={`p-2.5 rounded-xl border text-center transition-all ${
                    luggageSize === l.size
                      ? 'bg-electric-50 border-electric-500 text-electric-800 font-bold ring-2 ring-electric-500/10'
                      : 'bg-gray-50 border-gray-200 text-gray-600 hover:bg-gray-100'
                  }`}
                >
                  <div className="text-xs font-bold">{l.label}</div>
                  <div className="text-[9px] text-gray-500 mt-0.5">{l.sub}</div>
                </button>
              ))}
            </div>
          </div>

          <div>
            <label className="text-[11px] font-medium text-gray-500 mb-1.5 block">
              Pooling Comfort Preference
            </label>
            <div className="grid grid-cols-3 gap-2">
              {[
                { pref: 'ANY' as const, label: 'Any Verified' },
                { pref: 'SAME_GENDER' as const, label: 'Same Gender' },
                { pref: 'WOMEN_ONLY' as const, label: 'Women Only' },
              ].map((p) => (
                <button
                  type="button"
                  key={p.pref}
                  onClick={() => setGenderPreference(p.pref)}
                  className={`p-2 rounded-xl border text-center text-xs transition-all ${
                    genderPreference === p.pref
                      ? 'bg-navy-900 border-navy-900 text-white font-bold shadow-sm'
                      : 'bg-gray-50 border-gray-200 text-gray-600 hover:bg-gray-100'
                  }`}
                >
                  {p.label}
                </button>
              ))}
            </div>
          </div>
        </div>

        {/* Submit Button */}
        <button
          type="submit"
          disabled={isLoading}
          className="w-full py-3.5 bg-gradient-to-r from-navy-900 to-electric-600 hover:from-navy-800 hover:to-electric-500 text-white font-bold text-sm rounded-2xl transition-all shadow-md flex items-center justify-center space-x-2 active:scale-95 disabled:opacity-50"
        >
          {isLoading ? (
            <span>Synchronizing Flight...</span>
          ) : (
            <>
              <span>Sync My Flight</span>
              <ArrowRight className="w-4 h-4" />
            </>
          )}
        </button>
      </form>
    </div>
  );
}
