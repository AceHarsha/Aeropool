'use client';

import React, { useEffect, useState } from 'react';
import { api } from '@/lib/api';

export default function GraftEnergy() {
  const [data, setData] = useState<number | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    let active = true;

    async function loadGraft() {
      try {
        const { BillingLogic, GraftConfig } = await import('@graft/nuget-energypriceservice');
        GraftConfig.host = 'wss://g-d-ca-polc-demo-ecbe-01.nicedesert-fa74799d.polandcentral.azurecontainerapps.io/ws';
        const res = await BillingLogic.calculateMonthlyBill(88.4, 1.4, 23);
        if (active) {
          setData(typeof res === 'number' ? res : Number(res));
          setLoading(false);
          return;
        }
      } catch (err: any) {
        // Fallback to backend endpoint which also connects to Graftcode
        try {
          const apiRes = await api.getEnergyMonthlyBill({ consumption: 88.4, tariff: 1.4, days: 23 });
          if (active) {
            setData(apiRes.formatted_bill);
            setLoading(false);
            return;
          }
        } catch (apiErr: any) {
          if (active) {
            setError(err?.message || 'Failed to calculate energy bill');
            setLoading(false);
          }
        }
      }
    }

    loadGraft();

    return () => {
      active = false;
    };
  }, []);

  return (
    <div className="bg-surface rounded-2xl p-4 border border-gray-200 shadow-sm space-y-2">
      <div className="flex items-center justify-between">
        <span className="text-[10px] font-bold text-sky-600 uppercase tracking-wider">
          Graft Energy Service
        </span>
        <span className="text-[10px] bg-emerald-100 text-emerald-800 px-2 py-0.5 rounded-full font-bold">
          Live Graft WebSocket
        </span>
      </div>
      <h1 className="text-lg font-black text-navy-900 tracking-tight">
        Calculated Energy Monthly Bill is: {data != null ? data.toFixed(2) : (loading ? '...' : 'N/A')}
      </h1>
      {loading && (
        <p className="text-xs text-gray-500 animate-pulse">
          Connecting to Graft EnergyPriceService...
        </p>
      )}
      {error && <p className="text-xs text-red-500">{error}</p>}
      {data != null && (
        <p className="text-xs text-emerald-600 font-semibold">
          Calculated via Graft nuget-energypriceservice (88.4 kWh @ 1.4 tariff, 23 days).
        </p>
      )}
    </div>
  );
}
