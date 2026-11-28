'use client';

import React, { createContext, useContext, useState, useEffect } from 'react';
import { UserDTO, FlightDTO } from '@aeropool/shared';
import { api } from './api';

interface AeroPoolContextType {
  sessionReady: boolean;
  user: UserDTO | null;
  flight: FlightDTO | null;
  tripId: string | null;
  activePoolId: string | null;
  activeBooking: any | null;
  demoStatus: {
    mockNow: string;
    activeScenario: string;
    isClockAdvanced: boolean;
  } | null;
  setUser: (user: UserDTO | null) => void;
  setFlight: (flight: FlightDTO | null) => void;
  setTripId: (tripId: string | null) => void;
  setActivePoolId: (poolId: string | null) => void;
  setActiveBooking: (booking: any | null) => void;
  refreshDemoStatus: () => Promise<void>;
  logout: () => void;
}

const AeroPoolContext = createContext<AeroPoolContextType | undefined>(undefined);

export function AeroPoolProvider({ children }: { children: React.ReactNode }) {
  const [restored, setRestored] = useState(false);
  const [user, setUser] = useState<UserDTO | null>(null);
  const [flight, setFlight] = useState<FlightDTO | null>(null);
  const [tripId, setTripId] = useState<string | null>(null);
  const [activePoolId, setActivePoolId] = useState<string | null>(null);
  const [activeBooking, setActiveBooking] = useState<any | null>(null);
  const [demoStatus, setDemoStatus] = useState<{
    mockNow: string;
    activeScenario: string;
    isClockAdvanced: boolean;
  } | null>(null);

  // Restore stored state on mount
  useEffect(() => {
    if (typeof window !== 'undefined') {
      const storedUser = localStorage.getItem('aeropool_user');
      if (storedUser) {
        try {
          setUser(JSON.parse(storedUser));
        } catch {}
      }
      const storedFlight = localStorage.getItem('aeropool_flight');
      if (storedFlight) {
        try {
          setFlight(JSON.parse(storedFlight));
        } catch {}
      }
      const storedTripId = localStorage.getItem('aeropool_trip_id');
      if (storedTripId) setTripId(storedTripId);

      const storedPoolId = localStorage.getItem('aeropool_pool_id');
      if (storedPoolId) setActivePoolId(storedPoolId);

      const storedBooking = localStorage.getItem('aeropool_booking');
      if (storedBooking) {
        try {
          setActiveBooking(JSON.parse(storedBooking));
        } catch {}
      }
    }
    setRestored(true);
    refreshDemoStatus();
    const timer = setInterval(refreshDemoStatus, 5000);
    return () => clearInterval(timer);
  }, []);

  // Sync to localStorage
  useEffect(() => {
    if (restored && typeof window !== 'undefined') {
      if (user) localStorage.setItem('aeropool_user', JSON.stringify(user));
      else localStorage.removeItem('aeropool_user');
    }
  }, [user, restored]);

  useEffect(() => {
    if (restored && typeof window !== 'undefined') {
      if (flight) localStorage.setItem('aeropool_flight', JSON.stringify(flight));
      else localStorage.removeItem('aeropool_flight');
    }
  }, [flight, restored]);

  useEffect(() => {
    if (restored && typeof window !== 'undefined') {
      if (tripId) localStorage.setItem('aeropool_trip_id', tripId);
      else localStorage.removeItem('aeropool_trip_id');
    }
  }, [tripId, restored]);

  useEffect(() => {
    if (restored && typeof window !== 'undefined') {
      if (activePoolId) localStorage.setItem('aeropool_pool_id', activePoolId);
      else localStorage.removeItem('aeropool_pool_id');
    }
  }, [activePoolId, restored]);

  useEffect(() => {
    if (restored && typeof window !== 'undefined') {
      if (activeBooking) localStorage.setItem('aeropool_booking', JSON.stringify(activeBooking));
      else localStorage.removeItem('aeropool_booking');
    }
  }, [activeBooking, restored]);

  const refreshDemoStatus = async () => {
    try {
      const res = await api.getDemoStatus();
      setDemoStatus({
        mockNow: res.mock_now,
        activeScenario: res.active_scenario,
        isClockAdvanced: res.is_clock_advanced,
      });
    } catch {
      // API might be spinning up
    }
  };

  const logout = () => {
    if (typeof window !== 'undefined') {
      localStorage.removeItem('aeropool_token');
      localStorage.removeItem('aeropool_user');
      localStorage.removeItem('aeropool_flight');
      localStorage.removeItem('aeropool_trip_id');
      localStorage.removeItem('aeropool_pool_id');
      localStorage.removeItem('aeropool_booking');
    }
    setUser(null);
    setFlight(null);
    setTripId(null);
    setActivePoolId(null);
    setActiveBooking(null);
  };

  return (
    <AeroPoolContext.Provider
      value={{
        sessionReady: restored,
        user,
        flight,
        tripId,
        activePoolId,
        activeBooking,
        demoStatus,
        setUser,
        setFlight,
        setTripId,
        setActivePoolId,
        setActiveBooking,
        refreshDemoStatus,
        logout,
      }}
    >
      {children}
    </AeroPoolContext.Provider>
  );
}

export function useAeroPool() {
  const context = useContext(AeroPoolContext);
  if (!context) {
    throw new Error('useAeroPool must be used within an AeroPoolProvider');
  }
  return context;
}
