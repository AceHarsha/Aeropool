import { Suspense } from 'react';
import { RideHistory } from '@/components/city/CityRides';
export default function Page() { return <Suspense fallback={<p>Loading activity…</p>}><RideHistory activity /></Suspense>; }
