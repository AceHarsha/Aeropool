'use client';
import { Suspense } from 'react';
import { useSearchParams } from 'next/navigation';
import Screen from '@/components/pools/PoolDetail';
function Content() { const params = useSearchParams(); return <Screen poolId={params.get('id') || ''} />; }
export default function Page() { return <Suspense fallback={<p>Loading pool…</p>}><Content /></Suspense>; }
