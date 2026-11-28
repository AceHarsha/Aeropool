'use client';
import { Suspense, useEffect, useRef, useState } from 'react';
import Link from 'next/link';
import { useRouter, useSearchParams } from 'next/navigation';
import { Bike, Car, CarFront, MapPin, Navigation, CheckCircle2, Star, ShieldCheck, Clock, ExternalLink } from 'lucide-react';
import { Capacitor } from '@capacitor/core';
import { Geolocation } from '@capacitor/geolocation';
import { api, getApiBaseUrl } from '@/lib/api';
import { useAeroPool } from '@/lib/context';
import { CITY_LOCATIONS } from '@aeropool/shared';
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

const DEFAULT_CITY_LOCATIONS: CityLocation[] = CITY_LOCATIONS;

export function CityBooking() {
  const router = useRouter(), search = useSearchParams();
  const { user, setUser } = useAeroPool();
  const [pickup, setPickup] = useState(search.get('pickup') || ''), [drop, setDrop] = useState(search.get('drop') || '');
  const [locations, setLocations] = useState<CityLocation[]>(DEFAULT_CITY_LOCATIONS), [quote, setQuote] = useState<Quote | null>(null);
  const [vehicle, setVehicle] = useState('BIKE'), [payment, setPayment] = useState('CASH'), [schedule, setSchedule] = useState('');
  const [busy, setBusy] = useState(false), [error, setError] = useState(''), [favorites, setFavorites] = useState<{label: string; location: string}[]>([]);
  const locked = useRef(false), submissionKey = useRef('');

  useEffect(() => {
    api.request<{ locations: CityLocation[] }>('/rides/locations')
      .then(r => { if (r.locations && r.locations.length > 0) setLocations(r.locations); })
      .catch(() => {});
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

  return (
    <div className="city-stack space-y-6">
      <div>
        <span className="eyebrow">AEROPOOL CITY RIDES</span>
        <h1 className="text-3xl font-black text-navy-900 tracking-tight">Where are you headed?</h1>
        <p className="text-sm text-gray-600">Everyday journeys, your way across Delhi NCR. No flight needed.</p>
      </div>
      <div className="notice">Demo transport only. No real driver is dispatched and no payment is charged.</div>
      <ErrorMessage text={error} />

      {/* Desktop Responsive Split Grid */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
        {/* Left Column: Route Input Form */}
        <div className="lg:col-span-6 space-y-4">
          <form onSubmit={estimate} className="service-card city-stack">
            <h2 className="text-lg font-bold text-navy-900">Route & Pickup Details</h2>
            <label>
              Pickup Location
              <input required minLength={2} maxLength={200} list="city-locations" value={pickup} onChange={e => changeRoute('pickup', e.target.value)} placeholder="Search or enter pickup address" />
            </label>
            <button type="button" className="text-action" onClick={locate} disabled={busy}>
              <Navigation size={16} /> Use Current Location
            </button>
            <label>
              Destination
              <input required minLength={2} maxLength={200} list="city-locations" value={drop} onChange={e => changeRoute('drop', e.target.value)} placeholder="Where to?" />
            </label>
            <datalist id="city-locations">
              {locations.map(l => <option key={l.id} value={l.name}>{l.area}</option>)}
            </datalist>

            <div>
              <span className="text-xs font-semibold text-gray-500 block mb-1.5">Popular Corridors:</span>
              <div className="chip-row">
                {locations.filter(l => l.isPopular).slice(0, 4).map(l => (
                  <button type="button" className="chip hover:bg-gray-100 transition-colors" key={l.id} onClick={() => changeRoute(pickup ? 'drop' : 'pickup', l.name)}>
                    {l.name}
                  </button>
                ))}
              </div>
            </div>

            {favorites.length > 0 && (
              <div className="chip-row">
                {favorites.map(f => (
                  <button className="chip" type="button" key={f.label} onClick={() => changeRoute('pickup', f.location)}>
                    {f.label}: {f.location}
                  </button>
                ))}
              </div>
            )}

            <div className="chip-row pt-1">
              {['Home', 'Work', 'Favorite'].map(name => (
                <button key={name} className="chip text-[10px]" type="button" disabled={!pickup.trim()} onClick={() => saveFavorite(name)}>
                  Save pickup as {name}
                </button>
              ))}
            </div>

            <button className="primary mt-2" disabled={busy}>
              {busy ? 'Calculating fares…' : 'Compare everyday rides'}
            </button>
          </form>
        </div>

        {/* Right Column: Quotes & Vehicle Selection */}
        <div className="lg:col-span-6 space-y-4">
          {busy && !quote && <Loading />}

          {!quote && !busy && (
            <div className="bg-surface rounded-2xl p-6 border border-gray-200 text-center space-y-3 shadow-sm">
              <div className="w-12 h-12 rounded-full bg-blue-50 text-blue-600 flex items-center justify-center mx-auto">
                <CarFront className="w-6 h-6" />
              </div>
              <h3 className="font-bold text-navy-900 text-sm">Instant Transparent Pricing</h3>
              <p className="text-xs text-gray-500 max-w-sm mx-auto">
                Enter your pickup and destination on the left to see upfront fares for Motorcycle, Auto, and Standard Cabs.
              </p>
            </div>
          )}

          {quote && (
            <section className="city-stack space-y-4" aria-label="Vehicle selection">
              <div className="flex items-center justify-between pb-2 border-b border-gray-100">
                <div>
                  <h2 className="text-lg font-bold text-navy-900">Choose your vehicle</h2>
                  <p className="text-xs text-gray-500">
                    {quote.distance_km} km · {quote.distance_source === 'SEEDED_ROUTE_MATRIX' ? 'Seeded route estimate' : 'Illustrative distance for custom address'}
                  </p>
                </div>
              </div>

              <div className="vehicle-list">
                {quote.estimates.map(item => {
                  const Icon = item.vehicleType === 'BIKE' ? Bike : item.vehicleType === 'AUTO' ? CarFront : Car;
                  return (
                    <button
                      key={item.vehicleType}
                      className={`vehicle transition-all ${vehicle === item.vehicleType ? 'selected' : 'hover:border-gray-300'}`}
                      aria-pressed={vehicle === item.vehicleType}
                      onClick={() => { setVehicle(item.vehicleType); submissionKey.current = ''; }}
                    >
                      <span className="vehicle-icon"><Icon size={26} /></span>
                      <span className="vehicle-copy">
                        <strong>{item.name}</strong>
                        <small>{item.capacity} passenger{item.capacity > 1 ? 's' : ''} · {item.estimatedWaitMinutes} min wait</small>
                      </span>
                      <strong className="text-navy-900 font-extrabold">{money(item.estimatedFarePaise)}</strong>
                    </button>
                  );
                })}
              </div>

              {vehicle === 'BIKE' && <div className="notice text-xs">One passenger only. A helmet is required for a bike ride.</div>}

              {selected && (
                <div className="service-card city-stack space-y-3">
                  <h2 className="text-base font-bold text-navy-900">Review your journey</h2>
                  <p className="text-xs text-gray-600 font-medium flex items-center gap-1.5">
                    <MapPin size={14} className="text-electric-600 flex-shrink-0" />
                    <span>{pickup}</span> → <span>{drop}</span>
                  </p>

                  <dl className="fare text-xs pt-1 border-t border-gray-100">
                    <dt>Base fare</dt><dd>{money(selected.baseFarePaise)}</dd>
                    <dt>Distance · {quote.distance_km} km</dt><dd>{money(selected.distanceFarePaise)}</dd>
                    <dt>Platform charge</dt><dd>{money(selected.platformFeePaise)}</dd>
                    <dt className="pt-1.5 border-t border-gray-100 font-bold text-navy-900">Estimated total</dt>
                    <dd className="pt-1.5 border-t border-gray-100 font-black text-navy-900 text-sm">{money(selected.estimatedFarePaise)}</dd>
                  </dl>

                  <label className="text-xs font-semibold text-gray-700">
                    Payment preference
                    <select value={payment} onChange={e => { setPayment(e.target.value); submissionKey.current = ''; }} className="mt-1">
                      <option value="CASH">Cash (demo)</option>
                      <option value="MOCK_UPI">UPI (simulated)</option>
                    </select>
                  </label>

                  <label className="text-xs font-semibold text-gray-700">
                    Schedule a demo ride (optional)
                    <input type="datetime-local" value={schedule} onChange={e => { setSchedule(e.target.value); submissionKey.current = ''; }} className="mt-1" />
                  </label>

                  <small className="text-[11px] text-gray-500">
                    {user ? `Booking as ${user.displayName}.` : 'A guest account will be automatically provisioned.'}
                  </small>

                  <button className="primary" onClick={book} disabled={busy}>
                    {busy ? 'Confirming booking…' : `Book Now · ${money(selected.estimatedFarePaise)}`}
                  </button>
                </div>
              )}
            </section>
          )}
        </div>
      </div>
    </div>
  );
}

export function RideHistory({ activity = false, preview = false }: { activity?: boolean; preview?: boolean }) {
  const router = useRouter();
  const search = useSearchParams(), { user } = useAeroPool();
  const [rides, setRides] = useState<Ride[]>([]), [airport, setAirport] = useState<any[]>([]), [fallbacks, setFallbacks] = useState<any[]>([]);
  const [loading, setLoading] = useState(true), [busy, setBusy] = useState(false), [error, setError] = useState(''), [cancel, setCancel] = useState<string | null>(null);
  const selectedId = search.get('id');

  const load = async () => {
    if (!localStorage.getItem('aeropool_token')) { setLoading(false); setRides([]); return; }
    try {
      const result = await api.request<{ rides: Ride[]; airport: any[]; fallbacks: any[] }>('/rides/history');
      setRides(result.rides || []);
      setAirport(result.airport || []);
      setFallbacks(result.fallbacks || []);
      setError('');
    } catch (e: any) {
      setError(e.message);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    load();
    const reload = () => load();
    window.addEventListener('focus', reload);
    return () => window.removeEventListener('focus', reload);
  }, [user?.id]);

  const action = async (ride: Ride, operation: 'advance' | 'cancel' | 'rate', rating?: number) => {
    if (busy) return;
    setBusy(true);
    setError('');
    try {
      await api.request(`${operation === 'advance' ? '/demo' : ''}/rides/${ride.id}/${operation}`, {
        method: 'POST',
        body: JSON.stringify(operation === 'rate' ? { rating } : {}),
      });
      setCancel(null);
      await load();
    } catch (e: any) {
      setError(e.message);
    } finally {
      setBusy(false);
    }
  };

  useEffect(() => {
    const r = rides.find(r => r.id === selectedId);
    if (r?.status !== 'REQUESTED' || r.scheduledAt) return;
    const timer = setTimeout(() => action(r, 'advance'), 1200);
    return () => clearTimeout(timer);
  }, [selectedId, rides.map(r => `${r.id}:${r.status}`).join(',')]);

  if (loading) return <Loading />;

  if (preview) {
    const ride = rides.find(r => !['COMPLETED', 'CANCELLED'].includes(r.status)) || rides[0];
    return ride ? (
      <Link href={`/rides?id=${ride.id}`} className="service-card block hover:border-electric-400 transition-colors">
        <span className="eyebrow">YOUR LATEST CITY RIDE</span>
        <h2 className="text-base font-bold text-navy-900">{label(ride.status)}</h2>
        <p className="text-xs text-gray-600 mt-0.5">{ride.pickup_location} → {ride.drop_location}</p>
        <div className="mt-2 text-xs font-bold text-electric-600">{money(ride.estimated_fare_paise)} · View tracking →</div>
      </Link>
    ) : null;
  }

  const activeSelectedRide = selectedId ? rides.find(r => r.id === selectedId) : (rides[0] || null);

  return (
    <div className="city-stack space-y-6">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-2xl sm:text-3xl font-black text-navy-900 tracking-tight">{activity ? 'Activity Log' : 'My Rides'}</h1>
          <p className="text-xs sm:text-sm text-gray-500">Persisted simulated journeys and audit trail</p>
        </div>
        <Link href="/city" className="text-xs font-bold px-3 py-1.5 rounded-xl bg-electric-50 text-electric-700 hover:bg-electric-100 transition-colors">
          + Book Ride
        </Link>
      </div>

      <ErrorMessage text={error} />
      {error && <button className="secondary" onClick={load}>Retry</button>}

      {!rides.length && !airport.length && !fallbacks.length && (
        <div className="service-card text-center py-8 space-y-3">
          <div className="w-12 h-12 rounded-full bg-gray-100 text-gray-400 flex items-center justify-center mx-auto">
            <CarFront className="w-6 h-6" />
          </div>
          <h2 className="text-lg font-bold text-navy-900">Your next journey starts here</h2>
          <p className="text-xs text-gray-500 max-w-sm mx-auto">
            No active rides found. Book a quick City Ride or plan an airport arrival pool with verified co-travellers.
          </p>
          <div className="flex justify-center gap-3 pt-2">
            <Link href="/city" className="text-action">Book a City Ride →</Link>
            <Link href="/trip/new" className="text-action">Airport Pool →</Link>
          </div>
        </div>
      )}

      {/* Responsive Master-Detail Split on Desktop */}
      {(rides.length > 0 || airport.length > 0 || fallbacks.length > 0) && (
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
          {/* Left Column: List of Rides */}
          <div className="lg:col-span-5 space-y-4">
            <h2 className="text-xs font-bold text-gray-500 uppercase tracking-wider">Booked Journeys ({rides.length})</h2>
            <div className="space-y-3">
              {rides.map(ride => {
                const isSelected = activeSelectedRide?.id === ride.id;
                return (
                  <article
                    key={ride.id}
                    onClick={() => router.push(`/rides?id=${ride.id}`)}
                    className={`service-card p-4 cursor-pointer transition-all ${
                      isSelected
                        ? 'border-electric-500 ring-2 ring-electric-500/10 shadow-md bg-electric-50/20'
                        : 'hover:border-gray-300'
                    }`}
                  >
                    <div className="flex items-center justify-between">
                      <span className="eyebrow">{ride.vehicle_name}</span>
                      <span className="text-[10px] font-bold px-2 py-0.5 rounded-full bg-sky-100 text-sky-800">
                        {label(ride.status)}
                      </span>
                    </div>
                    <h3 className="font-bold text-sm text-navy-900 mt-1">{ride.pickup_location} → {ride.drop_location}</h3>
                    <div className="flex items-center justify-between text-xs text-gray-500 mt-2">
                      <span className="font-mono text-[10px]">{ride.booking_reference}</span>
                      <strong className="text-navy-900 font-extrabold">{money(ride.estimated_fare_paise)}</strong>
                    </div>
                  </article>
                );
              })}
            </div>
          </div>

          {/* Right Column: Active Ride Detail Tracking */}
          <div className="lg:col-span-7">
            {activeSelectedRide ? (
              <article className="service-card city-stack space-y-4 shadow-sm" key={activeSelectedRide.id}>
                <div className="flex items-center justify-between pb-3 border-b border-gray-100">
                  <div>
                    <span className="eyebrow">{activeSelectedRide.vehicle_name} · SIMULATED</span>
                    <h2 className="text-xl font-black text-navy-900">{label(activeSelectedRide.status)}</h2>
                  </div>
                  <CheckCircle2 size={24} className="text-emerald-600" />
                </div>

                <p className="text-sm font-semibold text-navy-900 flex items-center gap-1.5">
                  <MapPin size={16} className="text-electric-600 flex-shrink-0" />
                  <span>{activeSelectedRide.pickup_location}</span> → <span>{activeSelectedRide.drop_location}</span>
                </p>

                <div className="bg-gray-50 p-3 rounded-xl border border-gray-100 flex items-center justify-between text-xs">
                  <span className="text-gray-500">Booking Reference</span>
                  <span className="font-mono font-bold text-navy-900">{activeSelectedRide.booking_reference}</span>
                </div>

                {activeSelectedRide.driver && (
                  <div className="driver-card space-y-1">
                    <div className="flex items-center justify-between">
                      <span className="font-bold text-sm text-navy-900">{activeSelectedRide.driver.name}</span>
                      <span className="text-xs text-amber-600 font-bold">★ {activeSelectedRide.driver.rating.toFixed(1)}</span>
                    </div>
                    <p className="text-xs text-gray-600">
                      {activeSelectedRide.driver.vehicle_model} · <span className="font-mono font-semibold">{activeSelectedRide.driver.vehicle_plate}</span>
                    </p>
                  </div>
                )}

                <div>
                  <h4 className="text-xs font-bold text-gray-500 uppercase tracking-wider mb-2">Simulated Lifecycle Stages</h4>
                  <ol className="ride-stages">
                    {stages.map(step => (
                      <li key={step} className={stages.indexOf(step) <= stages.indexOf(activeSelectedRide.status) ? 'done' : ''}>
                        {label(step)}
                      </li>
                    ))}
                  </ol>
                </div>

                {activeSelectedRide.status !== 'COMPLETED' && activeSelectedRide.status !== 'CANCELLED' && (
                  <div className="flex gap-2 pt-2">
                    <button className="primary flex-1 text-xs" onClick={() => action(activeSelectedRide, 'advance')} disabled={busy}>
                      {busy ? 'Advancing…' : 'Advance Simulation State ⏩'}
                    </button>
                    <button className="secondary text-xs" onClick={() => setCancel(activeSelectedRide.id)} disabled={busy}>
                      Cancel Ride
                    </button>
                  </div>
                )}

                {cancel === activeSelectedRide.id && (
                  <div className="notice error space-y-2 text-xs">
                    <p>Are you sure you want to cancel this booking?</p>
                    <div className="flex gap-2">
                      <button className="secondary text-xs" onClick={() => action(activeSelectedRide, 'cancel')}>Confirm Cancel</button>
                      <button className="secondary text-xs" onClick={() => setCancel(null)}>Keep Ride</button>
                    </div>
                  </div>
                )}

                {activeSelectedRide.status === 'COMPLETED' && !activeSelectedRide.user_rating && (
                  <div className="service-card text-center space-y-2">
                    <p className="text-xs font-bold text-navy-900">Rate your completed trip</p>
                    <div className="flex justify-center gap-1">
                      {[1, 2, 3, 4, 5].map(stars => (
                        <button key={stars} onClick={() => action(activeSelectedRide, 'rate', stars)} className="p-1 text-amber-500 hover:scale-125 transition-transform">
                          <Star size={20} fill="currentColor" />
                        </button>
                      ))}
                    </div>
                  </div>
                )}
              </article>
            ) : (
              <div className="service-card text-center py-12 text-gray-500 text-xs">
                Select a ride from the list on the left to track status.
              </div>
            )}
          </div>
        </div>
      )}
    </div>
  );
}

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

  return (
    <div className="city-stack space-y-6">
      <div>
        <h1 className="text-2xl sm:text-3xl font-black text-navy-900 tracking-tight">Your Profile & Settings</h1>
        <p className="text-xs sm:text-sm text-gray-500">Identity status, connection settings, and active preferences</p>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
        <div className="lg:col-span-6 space-y-4">
          <div className="service-card city-stack">
            <div className="flex items-center space-x-3">
              <div className="w-12 h-12 rounded-full bg-navy-900 text-white font-black text-base flex items-center justify-center">
                {(user?.displayName || 'A').charAt(0)}
              </div>
              <div>
                <h2 className="text-lg font-bold text-navy-900">{user?.displayName || 'Welcome to AeroPool'}</h2>
                <span className="text-[10px] bg-emerald-100 text-emerald-800 font-bold px-2 py-0.5 rounded-full inline-block">
                  {user?.verificationStatus === 'VERIFIED' ? 'Verified Traveller' : 'City Rides Guest'}
                </span>
              </div>
            </div>
            <p className="text-xs text-gray-600 mt-2">
              {user?.verificationStatus === 'VERIFIED'
                ? `Simulated corporate verification via ${user.verificationMethod}. Eligible for 65% fare splitting.`
                : 'Guest session active on this device. Login to access airport pooled corridors.'}
            </p>
            <div className="pt-3 border-t border-gray-100 flex flex-wrap gap-3">
              {user && <button className="text-action text-red-600" onClick={logout}>Sign out</button>}
              <Link href="/login" className="text-action">Airport demo verification →</Link>
              <Link href="/energy" className="text-action">Graft Green Energy Calculator →</Link>
            </div>
          </div>
        </div>

        <div className="lg:col-span-6 space-y-4">
          <form onSubmit={save} className="service-card city-stack space-y-3">
            <h2 className="text-base font-bold text-navy-900">Backend Connection</h2>
            <p className="text-xs text-gray-600">
              For native Android or remote demos, point the client to your network backend URL.
            </p>
            <label className="text-xs font-semibold text-gray-700">
              API Base URL
              <input type="url" required value={url} onChange={e => setUrl(e.target.value)} placeholder="http://10.0.2.2:4000/api/v1" className="mt-1 text-xs" />
            </label>
            <button className="primary text-xs" disabled={busy}>{busy ? 'Verifying connection…' : 'Test & Save Connection'}</button>
            {message && <div className="notice text-xs" role="status">{message}</div>}
          </form>
        </div>
      </div>
    </div>
  );
}

export function CityActivity() {
  return (
    <Suspense fallback={<div className="skeleton h-32" />}>
      <RideHistory activity={true} />
    </Suspense>
  );
}

export function RidePreview() {
  return (
    <Suspense fallback={<div className="skeleton h-24" />}>
      <RideHistory preview={true} />
    </Suspense>
  );
}
