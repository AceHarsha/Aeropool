'use client';

import React from 'react';
import { Plane, Clock, Luggage, MapPin, Sparkles } from 'lucide-react';
import { FlightDTO } from '@aeropool/shared';

interface FlightStatusCardProps {
  flight: FlightDTO;
  pickupReadyAt?: string;
  baggageBufferMinutes?: number;
}

export function FlightStatusCard({
  flight,
  pickupReadyAt,
  baggageBufferMinutes = 25,
}: FlightStatusCardProps) {
  const arrivalRaw = flight.estimatedArrivalAt || (flight as any).estimated_arrival_at;
  const arrivalDate = arrivalRaw ? new Date(arrivalRaw) : null;
  const landingTime = arrivalDate && !isNaN(arrivalDate.getTime())
    ? arrivalDate.toLocaleTimeString('en-IN', {
        timeZone: 'Asia/Kolkata',
        hour: '2-digit',
        minute: '2-digit',
        hour12: true,
      })
    : '--:--';

  const readyRaw = pickupReadyAt || flight.pickupReadyAt || (flight as any).pickup_ready_at;
  const readyDate = readyRaw ? new Date(readyRaw) : null;
  const readyTime = readyDate && !isNaN(readyDate.getTime())
    ? readyDate.toLocaleTimeString('en-IN', {
        timeZone: 'Asia/Kolkata',
        hour: '2-digit',
        minute: '2-digit',
        hour12: true,
      })
    : '--:--';

  const flightNumber = flight.flightNumber || (flight as any).flight_number || 'AP101';
  const originAirportCode = flight.originAirportCode || (flight as any).origin_airport_code || 'BOM';
  const destinationAirportCode = flight.destinationAirportCode || (flight as any).destination_airport_code || 'DEL';
  const arrivalTerminal = flight.arrivalTerminal || (flight as any).arrival_terminal || 'T3';

  return (
    <div className="bg-gradient-to-br from-navy-900 to-navy-800 text-white rounded-3xl p-5 shadow-lg relative overflow-hidden">
      {/* Decorative background circle */}
      <div className="absolute -top-12 -right-12 w-32 h-32 rounded-full bg-sky-500/10 blur-xl pointer-events-none" />

      {/* Flight header badge */}
      <div className="flex items-center justify-between mb-4">
        <div className="flex items-center space-x-2">
          <span className="text-base font-extrabold tracking-wider text-sky-400">
            {flightNumber}
          </span>
          <span className="text-xs text-gray-300">• {flight.airline}</span>
        </div>
        <span className="text-[10px] uppercase font-bold tracking-wider px-2 py-0.5 rounded-full bg-sky-500/20 text-sky-300 border border-sky-400/30 flex items-center space-x-1">
          <Sparkles className="w-2.5 h-2.5" />
          <span>FlightSync Active</span>
        </span>
      </div>

      {/* Origin -> Destination Route */}
      <div className="flex items-center justify-between py-2 border-y border-white/10 my-3">
        <div>
          <div className="text-2xl font-black tracking-tight">{originAirportCode}</div>
          <div className="text-[11px] text-gray-400">Origin</div>
        </div>

        <div className="flex flex-col items-center px-4">
          <div className="text-[10px] text-sky-400 font-semibold mb-1">Non-stop</div>
          <div className="flex items-center space-x-1">
            <div className="w-8 h-px bg-white/20" />
            <Plane className="w-4 h-4 text-sky-400 transform rotate-90" />
            <div className="w-8 h-px bg-white/20" />
          </div>
          <div className="text-[10px] text-gray-400 mt-1">Terminal {arrivalTerminal}</div>
        </div>

        <div className="text-right">
          <div className="text-2xl font-black tracking-tight text-sky-400">
            {destinationAirportCode}
          </div>
          <div className="text-[11px] text-gray-400">Delhi IGI</div>
        </div>
      </div>

      {/* Landing time and baggage readiness calculation */}
      <div className="grid grid-cols-2 gap-3 pt-2">
        <div className="bg-white/5 rounded-2xl p-2.5 border border-white/10">
          <div className="flex items-center space-x-1 text-gray-400 text-[10px] mb-1">
            <Clock className="w-3 h-3" />
            <span>Estimated Landing</span>
          </div>
          <div className="text-sm font-bold text-white tabular-nums">{landingTime} IST</div>
        </div>

        <div className="bg-sky-500/10 rounded-2xl p-2.5 border border-sky-400/30">
          <div className="flex items-center space-x-1 text-sky-300 text-[10px] mb-1">
            <Luggage className="w-3 h-3" />
            <span>Pickup Ready (+{baggageBufferMinutes}m)</span>
          </div>
          <div className="text-sm font-extrabold text-sky-300 tabular-nums">{readyTime} IST</div>
        </div>
      </div>

      {/* Simulated notice banner */}
      <div className="mt-3 text-[10px] text-gray-400 flex items-center justify-between border-t border-white/5 pt-2">
        <span>Seeded Schedule • Asia/Kolkata</span>
        <span className="text-sky-400/80 font-mono">Simulated Integration</span>
      </div>
    </div>
  );
}
