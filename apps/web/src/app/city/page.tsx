import { Suspense } from 'react';
import { CityBooking } from '@/components/city/CityRides';
export default function Page() { return <Suspense fallback={<p>Loading City Rides…</p>}><CityBooking /></Suspense>; }
