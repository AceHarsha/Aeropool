import { Suspense } from 'react';
import { CityBooking } from '@/components/city/CityRides';

function CityLoadingSkeleton() {
  return (
    <div className="city-stack animate-pulse">
      <div className="space-y-2">
        <div className="h-3 bg-sky-200 rounded w-24"></div>
        <div className="h-7 bg-gray-200 rounded w-48"></div>
        <div className="h-4 bg-gray-100 rounded w-64"></div>
      </div>
      <div className="service-card city-stack space-y-3">
        <div className="h-10 bg-gray-100 rounded-xl"></div>
        <div className="h-10 bg-gray-100 rounded-xl"></div>
        <div className="h-10 bg-electric-500/20 rounded-xl"></div>
      </div>
    </div>
  );
}

export default function Page() {
  return (
    <Suspense fallback={<CityLoadingSkeleton />}>
      <CityBooking />
    </Suspense>
  );
}
