'use client';

import React, { useEffect, useState } from 'react';
import { BillingLogic, GraftConfig } from '@graft/nuget-energypriceservice';

GraftConfig.host = 'wss://g-d-ca-polc-demo-ecbe-01.nicedesert-fa74799d.polandcentral.azurecontainerapps.io/ws';

export default function App() {
  const [data, setData] = useState<number | null>(null);

  useEffect(() => {
    BillingLogic.calculateMonthlyBill(88.4, 1.4, 23).then(setData);
  }, []);

  return <h1>Calculated Energy Monthly Bill is: {data?.toFixed(2)}</h1>;
}
