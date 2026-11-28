import { describe, it, expect } from 'vitest';
import { BillingLogic, GraftConfig } from '@graft/nuget-energypriceservice';

describe('Graftcode EnergyPriceService Integration', () => {
  it('connects to Graft WebSocket and calculates monthly bill', async () => {
    GraftConfig.host = 'wss://g-d-ca-polc-demo-ecbe-01.nicedesert-fa74799d.polandcentral.azurecontainerapps.io/ws';
    expect(GraftConfig.host).toBe('wss://g-d-ca-polc-demo-ecbe-01.nicedesert-fa74799d.polandcentral.azurecontainerapps.io/ws');

    const result = await BillingLogic.calculateMonthlyBill(88.4, 1.4, 23);
    expect(typeof result).toBe('number');
    expect(result).toBeGreaterThan(0);
    expect(Number(result.toFixed(2))).toBe(152.22);
  }, 30000);
});
