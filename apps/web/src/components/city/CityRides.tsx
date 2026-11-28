'use client';
import { Suspense, useEffect, useRef, useState } from 'react';
import Link from 'next/link';
import { useRouter, useSearchParams } from 'next/navigation';
import { Bike, Car, CarFront, MapPin, Navigation, CheckCircle2, Star } from 'lucide-react';
import { Capacitor } from '@capacitor/core';
import { Geolocation } from '@capacitor/geolocation';
import { api, getApiBaseUrl } from '@/lib/api';
import { useAeroPool } from '@/lib/context';
import type { CityLocation, RideEstimateItem, UserDTO } from '@aeropool/shared';

type Ride = {
  id: string; booking_reference: string; pickup_location: string; drop_location: string; vehicle_type: string;
  vehicle_name: string; distance_km: number; estimated_fare_paise: number; estimated_wait_minutes: number;
  payment_method: string; status: string; created_at: string; scheduledAt?: string; user_rating?: number;
  driver: { name: string; rating: number; vehicle_model: string; vehicle_plate: string } | null;
  events: { id: string; status: string; createdAt: string }[];
};
type Quote = { quote_id: string; distance_km: number; distance_source: string; estimates: RideEstimateItem[] };
const money = (paise: number) => new Intl.NumberFormat('en-IN', { style: 'currency', currency: 'INR', maximumFractionDigits: 2 }).format(paise / 100);
const stages = ['REQUESTED', 'DRIVER_ASSIGNED', 'ARRIVING', 'ARRIVED', 'STARTED', 'COMPLETED'];
const label = (status: string) => ({ REQUESTED: 'Booking requested', DRIVER_ASSIGNED: 'Driver assigned', ARRIVING: 'Driver arriving', ARRIVED: 'Driver arrived', STARTED: 'Ride started', COMPLETED: 'Ride completed', CANCELLED: 'Ride cancelled' }[status] || status);
function ErrorMessage({ text }: { text: string }) { return text ? <div className="notice error" role="alert">{text} <Link href="/profile">Connection settings</Link></div> : null; }
function Loading() { return <div className="skeleton" role="status" aria-label="Loading rides" />; }
export function CityBooking() {
  const router = useRouter(), search = useSearchParams();
  const { user, setUser } = useAeroPool();
  const [pickup, setPickup] = useState(search.get('pickup') || ''), [drop, setDrop] = useState(search.get('drop') || '');
  const [locations, setLocations] = useState<CityLocation[]>([]), [quote, setQuote] = useState<Quote | null>(null);
  const [vehicle, setVehicle] = useState('BIKE'), [payment, setPayment] = useState('CASH'), [schedule, setSchedule] = useState('');
  const [busy, setBusy] = useState(false), [error, setError] = useState(''), [favorites, setFavorites] = useState<{label: string; location: string}[]>([]);
  const locked = useRef(false), submissionKey = useRef('');
  useEffect(() => {
    api.request<{ locations: CityLocation[] }>('/rides/locations').then(r => setLocations(r.locations)).catch(e => setError(e.message));
    try { setFavorites(JSON.parse(localStorage.getItem('aeropool_favorites') || '[]')); } catch {}
  }, []);
  const changeRoute = (field: 'pickup' | 'drop', value: string) => { (field === 'pickup' ? setPickup : setDrop)(value); setQuote(null); submissionKey.current = ''; };
  const locate = async () => {
    setBusy(true); setError('');
    try {
      let latitude: number, longitude: number;
      if (Capacitor.isNativePlatform()) {
        const permission = await Geolocation.requestPermissions({ permissions: ['location'] });
        if (permission.location !== 'granted' && permission.coarseLocation !== 'granted') throw new Error('Location permission was declined. Enter pickup manually.');
        ({ latitude, longitude } = (await Geolocation.getCurrentPosition({ timeout: 10000 })).coords);
      } else {
        if (!navigator.geolocation) throw new Error('Location unavailable. Enter pickup manually.');
        const position = await new Promise<GeolocationPosition>((resolve, reject) => navigator.geolocation.getCurrentPosition(resolve, reject, { timeout: 10000 }));
        ({ latitude, longitude } = position.coords);
      }
      changeRoute('pickup', `GPS ${latitude.toFixed(5)}, ${longitude.toFixed(5)}`);
    } catch (e: any) { setError(e.message || 'Location unavailable. Enter pickup manually.'); }
    finally { setBusy(false); }
  };
  const estimate = async (e: React.FormEvent) => {
    e.preventDefault(); setBusy(true); setError(''); setQuote(null);
    try { setQuote(await api.request<Quote>('/rides/estimate', { method: 'POST', body: JSON.stringify({ pickup_location: pickup, drop_location: drop }) })); }
    catch (e: any) { setError(e.message); } finally { setBusy(false); }
  };
  const book = async () => {
    if (locked.current || !quote) return;
    locked.current = true; setBusy(true); setError('');
    try {
      if (!localStorage.getItem('aeropool_token')) {
        const session = await api.request<{ user: UserDTO; session_token: string }>('/auth/guest', { method: 'POST', body: '{}' });
        localStorage.setItem('aeropool_token', session.session_token); setUser(session.user);
      }
      submissionKey.current ||= crypto.randomUUID();
      const result = await api.request<{ booking: Ride }>('/rides/book', { method: 'POST', body: JSON.stringify({
        pickup_location: pickup, drop_location: drop, vehicle_type: vehicle, payment_method: payment,
        quote_id: quote.quote_id, idempotency_key: submissionKey.current, scheduled_at: schedule ? new Date(schedule).toISOString() : undefined,
      }) });
      router.push(`/rides?id=${result.booking.id}`);
    } catch (e: any) { setError(e.message); } finally { locked.current = false; setBusy(false); }
  };
  const saveFavorite = (name: string) => {
    if (pickup.trim().length < 2) return;
    const items = [...favorites.filter(f => f.label !== name), { label: name, location: pickup.trim() }];
    setFavorites(items); localStorage.setItem('aeropool_favorites', JSON.stringify(items));
  };
  const selected = quote?.estimates.find(e => e.vehicleType === vehicle);
  return <div className="city-stack">
    <div><span className="eyebrow">AEROPOOL CITY RIDES</span><h1>Where are you headed?</h1><p>Everyday journeys, your way. No flight needed.</p></div>
    <div className="notice">Demo transport only. No real driver is dispatched and no payment is charged.</div>
    <ErrorMessage text={error} />
    <form onSubmit={estimate} className="service-card city-stack">
      <label>Pickup<input required minLength={2} maxLength={200} list="city-locations" value={pickup} onChange={e => changeRoute('pickup', e.target.value)} placeholder="Search or enter an address" /></label>
      <button type="button" className="text-action" onClick={locate} disabled={busy}><Navigation size={16} /> Use Current Location</button>
      <label>Destination<input required minLength={2} maxLength={200} list="city-locations" value={drop} onChange={e => changeRoute('drop', e.target.value)} placeholder="Where to?" /></label>
      <datalist id="city-locations">{locations.map(l => <option key={l.id} value={l.name}>{l.area}</option>)}</datalist>
      <div className="chip-row">{locations.filter(l => l.isPopular).slice(0, 4).map(l => <button type="button" className="chip" key={l.id} onClick={() => changeRoute(pickup ? 'drop' : 'pickup', l.name)}>{l.name}</button>)}</div>
      <div className="chip-row">{favorites.map(f => <button className="chip" type="button" key={f.label} onClick={() => changeRoute('pickup', f.location)}>{f.label}: {f.location}</button>)}</div>
      <div className="chip-row">{['Home', 'Work', 'Favorite'].map(name => <button key={name} className="chip" type="button" disabled={!pickup.trim()} onClick={() => saveFavorite(name)}>Save pickup as {name}</button>)}</div>
      <button className="primary" disabled={busy}>{busy ? 'Please wait…' : 'Compare rides'}</button>
    </form>
    {busy && !quote && <Loading />}
    {quote && <section className="city-stack" aria-label="Vehicle selection">
      <div><h2>Choose your ride</h2><p>{quote.distance_km} km · {quote.distance_source === 'SEEDED_ROUTE_MATRIX' ? 'Seeded route estimate' : 'Illustrative distance for a custom address; not GPS routing'}</p></div>
      <div className="vehicle-list">{quote.estimates.map(item => { const Icon = item.vehicleType === 'BIKE' ? Bike : item.vehicleType === 'AUTO' ? CarFront : Car; return <button key={item.vehicleType} className={`vehicle ${vehicle === item.vehicleType ? 'selected' : ''}`} aria-pressed={vehicle === item.vehicleType} onClick={() => { setVehicle(item.vehicleType); submissionKey.current = ''; }}>
        <span className="vehicle-icon"><Icon size={28} /></span><span className="vehicle-copy"><strong>{item.name}</strong><small>{item.capacity} passenger{item.capacity > 1 ? 's' : ''} · {item.estimatedWaitMinutes} min</small></span><strong>{money(item.estimatedFarePaise)}</strong>
      </button>; })}</div>
      {vehicle === 'BIKE' && <div className="notice">One passenger only. A helmet is required for a bike ride.</div>}
      {selected && <div className="service-card city-stack"><h2>Review your journey</h2><p><MapPin size={14} className="inline" /> {pickup} → {drop}</p>
        <dl className="fare"><dt>Base fare</dt><dd>{money(selected.baseFarePaise)}</dd><dt>Distance · {quote.distance_km} km</dt><dd>{money(selected.distanceFarePaise)}</dd><dt>Platform charge</dt><dd>{money(selected.platformFeePaise)}</dd><dt><strong>Estimated total</strong></dt><dd><strong>{money(selected.estimatedFarePaise)}</strong></dd></dl>
        <label>Payment preference<select value={payment} onChange={e => { setPayment(e.target.value); submissionKey.current = ''; }}><option value="CASH">Cash (demo)</option><option value="MOCK_UPI">UPI (simulated)</option></select></label>
        <label>Schedule a demo ride (optional)<input type="datetime-local" value={schedule} onChange={e => { setSchedule(e.target.value); submissionKey.current = ''; }} /></label>
        <small>Prices are configurable estimates. {user ? `Booking as ${user.displayName}.` : 'A guest account will be created for your ride history.'}</small>
        <button className="primary" onClick={book} disabled={busy}>{busy ? 'Submitting…' : `Book Now · ${money(selected.estimatedFarePaise)}`}</button>
      </div>}
    </section>}
  </div>;
}

export function RideHistory({ activity = false, preview = false }: { activity?: boolean; preview?: boolean }) {
  const search = useSearchParams(), { user } = useAeroPool();
  const [rides, setRides] = useState<Ride[]>([]), [airport, setAirport] = useState<any[]>([]), [fallbacks, setFallbacks] = useState<any[]>([]);
  const [loading, setLoading] = useState(true), [busy, setBusy] = useState(false), [error, setError] = useState(''), [cancel, setCancel] = useState<string | null>(null);
  const selectedId = search.get('id');
  const load = async () => {
    if (!localStorage.getItem('aeropool_token')) { setLoading(false); setRides([]); return; }
    try { const result = await api.request<{ rides: Ride[]; airport: any[]; fallbacks: any[] }>('/rides/history'); setRides(result.rides); setAirport(result.airport); setFallbacks(result.fallbacks); setError(''); }
    catch (e: any) { setError(e.message); } finally { setLoading(false); }
  };
  useEffect(() => { load(); const reload = () => load(); window.addEventListener('focus', reload); return () => window.removeEventListener('focus', reload); }, [user?.id]);
  const action = async (ride: Ride, operation: 'advance' | 'cancel' | 'rate', rating?: number) => {
    if (busy) return; setBusy(true); setError('');
    try {
      await api.request(`${operation === 'advance' ? '/demo' : ''}/rides/${ride.id}/${operation}`, { method: 'POST', body: JSON.stringify(operation === 'rate' ? { rating } : {}) });
      setCancel(null); await load();
    } catch (e: any) { setError(e.message); } finally { setBusy(false); }
  };
  // Persisted REQUESTED is visible before simulated assignment; retry remains explicit on failure.
  useEffect(() => {
    const r = rides.find(r => r.id === selectedId);
    if (r?.status !== 'REQUESTED' || r.scheduledAt) return;
    const timer = setTimeout(() => action(r, 'advance'), 1200);
    return () => clearTimeout(timer);
  }, [selectedId, rides.map(r => `${r.id}:${r.status}`).join(',')]);
  if (loading) return <Loading />;
  if (preview) {
    const ride = rides.find(r => !['COMPLETED', 'CANCELLED'].includes(r.status)) || rides[0];
    return ride ? <Link href={`/rides?id=${ride.id}`} className="service-card block"><span className="eyebrow">YOUR LATEST CITY RIDE</span><h2>{label(ride.status)}</h2><p>{ride.pickup_location} → {ride.drop_location}</p><strong>{money(ride.estimated_fare_paise)} · View ride →</strong></Link> : null;
  }
  return <div className="city-stack"><h1>{activity ? 'Your activity' : 'My Rides'}</h1><p>Simulated bookings, saved to your account.</p><ErrorMessage text={error} />
    {error && <button className="secondary" onClick={load}>Retry</button>}
    {!rides.length && !airport.length && !fallbacks.length && <div className="service-card"><h2>Your next journey starts here</h2><p>Book a City Ride or plan your airport arrival.</p><Link href="/city" className="text-action">Book a City Ride →</Link></div>}
    {!!rides.length && <h2>City Rides</h2>}
    {(selectedId ? rides.filter(r => r.id === selectedId) : rides).map(ride => <article className="service-card city-stack" key={ride.id}>
      <div className="ride-heading"><span className="eyebrow">{ride.vehicle_name} · SIMULATED</span><CheckCircle2 size={21} className="text-blue-600" /></div>
      <h2>{label(ride.status)}</h2><small className="reference">{ride.booking_reference}</small>
      <p><strong>{ride.pickup_location}</strong><br />↓<br /><strong>{ride.drop_location}</strong></p>
      <p>{money(ride.estimated_fare_paise)} estimated · {ride.distance_km} km · {ride.payment_method === 'CASH' ? 'Cash' : 'Mock UPI'}</p>
      <small>{new Date(ride.created_at).toLocaleString('en-IN')}{ride.scheduledAt ? ` · Scheduled: ${new Date(ride.scheduledAt).toLocaleString('en-IN')}` : ''}</small>
      {ride.driver && <div className="driver-card"><strong>{ride.driver.name} · ★ {ride.driver.rating}</strong><p>{ride.driver.vehicle_model} · {ride.driver.vehicle_plate}</p><small>Simulated driver · {ride.estimated_wait_minutes} min demo ETA · No live GPS tracking</small></div>}
      {ride.status !== 'CANCELLED' && <ol className="ride-stages" aria-label="Demo ride progress">{stages.map((stage, i) => <li key={stage} className={i <= stages.indexOf(ride.status) ? 'done' : ''}>{label(stage)}</li>)}</ol>}
      {activity && <ul className="event-list">{ride.events.map(event => <li key={event.id}>{label(event.status)} · {new Date(event.createdAt).toLocaleTimeString('en-IN')}</li>)}</ul>}
      {!['COMPLETED', 'CANCELLED'].includes(ride.status) && <><button className="primary" disabled={busy || (!!ride.scheduledAt && new Date(ride.scheduledAt) > new Date())} onClick={() => action(ride, 'advance')}>{busy ? 'Updating…' : `Demo: ${label(stages[stages.indexOf(ride.status) + 1])}`}</button>
        {cancel === ride.id ? <div className="notice"><p>Cancel this simulated ride? No charge applies.</p><div className="chip-row"><button className="secondary" disabled={busy} onClick={() => action(ride, 'cancel')}>Confirm cancellation</button><button className="chip" onClick={() => setCancel(null)}>Keep ride</button></div></div> : <button className="text-action" onClick={() => setCancel(ride.id)}>Cancel ride</button>}</>}
      {ride.status === 'COMPLETED' && <div><p>{ride.user_rating ? `Your rating: ${ride.user_rating}/5` : 'How was your demo ride?'}</p><div className="chip-row">{[1, 2, 3, 4, 5].map(n => <button key={n} className="chip" aria-label={`Rate ${n} stars`} disabled={busy} onClick={() => action(ride, 'rate', n)}>{n} <Star size={14} /></button>)}</div></div>}
      <Link href={`/city?pickup=${encodeURIComponent(ride.pickup_location)}&drop=${encodeURIComponent(ride.drop_location)}`} className="text-action">Ride again →</Link>
    </article>)}
    {selectedId && <Link href="/rides" className="text-action">View all rides</Link>}
    {(airport.length > 0 || fallbacks.length > 0) && <h2>Airport Pool</h2>}
    {airport.map(item => <Link href={`/pool-detail?id=${item.poolId}`} className="service-card block" key={item.id}><h2>{item.pool.destinationZoneName}</h2><p>{item.membershipStatus} · {money(item.estimatedFarePaise)}</p><small>{new Date(item.joinedAt).toLocaleString('en-IN')} · {item.pool.poolCode}</small></Link>)}
    {fallbacks.map(item => <article className="service-card" key={item.id}><h2>{item.providerName}</h2><p>{item.offerType.replaceAll('_', ' ')} · {money(item.estimatedPricePaise)}</p><small>{item.reservationReference} · Simulated</small></article>)}
  </div>;
}
export function RidePreview() { return <Suspense fallback={null}><RideHistory preview /></Suspense>; }
export function Profile() {
  const { user, logout } = useAeroPool();
  const [url, setUrl] = useState(''), [message, setMessage] = useState(''), [busy, setBusy] = useState(false);
  useEffect(() => setUrl(getApiBaseUrl()), []);
  const save = async (e: React.FormEvent) => {
    e.preventDefault(); setBusy(true); setMessage('');
    try {
      const value = url.trim().replace(/\/+$/, ''), parsed = new URL(value);
      if (!['https:', 'http:'].includes(parsed.protocol) || !parsed.pathname.endsWith('/api/v1')) throw new Error('Enter a backend address ending in /api/v1.');
      if (Capacitor.isNativePlatform() && ['localhost', '127.0.0.1', '::1'].includes(parsed.hostname)) throw new Error('Use your Mac’s LAN IP or an HTTPS backend, not localhost.');
      const response = await fetch(`${value}/demo/status`, { signal: AbortSignal.timeout(10000) });
      const data = await response.json(); if (!response.ok || !data.success) throw new Error('The backend did not respond successfully.');
      const previous = getApiBaseUrl(); localStorage.setItem('aeropool_api_url', value);
      if (previous !== value) logout();
      setMessage('Connected. Backend address saved.');
    } catch (e: any) { setMessage(e.message || 'Connection failed. Check the backend address.'); } finally { setBusy(false); }
  };
  return <div className="city-stack"><h1>Your profile</h1><div className="service-card"><h2>{user?.displayName || 'Welcome to AeroPool'}</h2><p>{user?.verificationStatus === 'VERIFIED' ? 'Demo verified airport traveller' : 'City Rides guest · no flight required'}</p><p>Sessions stay on this device. Login and identity checks are simulations.</p>{user && <button className="text-action" onClick={logout}>Sign out</button>}<Link href="/login" className="text-action">Airport demo verification →</Link></div>
    <form onSubmit={save} className="service-card city-stack"><h2>Backend connection</h2><p>For this demo, your phone and Mac can use the same Wi-Fi. The API must be running.</p><label>API address<input type="url" required value={url} onChange={e => setUrl(e.target.value)} placeholder="https://your-backend.example/api/v1" /></label><button className="primary" disabled={busy}>{busy ? 'Checking…' : 'Test & save connection'}</button>{message && <div className="notice" role="status">{message}</div>}</form>
  </div>;
}
