'use client';
import { useParams } from 'next/navigation';
import Screen from '@/components/pools/PoolReview';
export default function Page() { const params = useParams(); return <Screen poolId={params.id as string} />; }
