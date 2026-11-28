import { beforeAll, describe, expect, it } from 'vitest';
import request from 'supertest';
import { randomUUID } from 'node:crypto';
import { createApp } from '../apps/api/src/app.js';
import { prisma } from '../apps/api/src/prisma.js';
import { seedCityData } from '../apps/api/src/services/rides/cityRideService.js';
import { seedDatabase } from '../apps/api/src/services/seed/seedService.js';
const app = createApp();
let token: string, other: string;
const body = (vehicle = 'BIKE') => ({ pickup_location: 'Connaught Place', drop_location: 'India Gate', vehicle_type: vehicle, payment_method: 'CASH', idempotency_key: randomUUID() });
const post = (path: string, payload: any, auth = token) => request(app).post(`/api/v1${path}`).set('Authorization', `Bearer ${auth}`).send(payload);
const get = (path: string, auth = token) => request(app).get(`/api/v1${path}`).set('Authorization', `Bearer ${auth}`);
async function book(vehicle = 'BIKE') { const r = await post('/rides/book', body(vehicle)); expect(r.status).toBe(201); return r.body.data.booking; }
describe('City Rides persisted simulation', () => {
  beforeAll(async () => {
    await seedCityData();
    token = (await request(app).post('/api/v1/auth/guest')).body.data.session_token;
    other = (await request(app).post('/api/v1/auth/guest')).body.data.session_token;
  });
  it('offers five vehicles and searchable locations without flight onboarding', async () => {
    const r = await request(app).get('/api/v1/rides/vehicle-types'); expect(r.body.data.vehicle_types).toHaveLength(5);
    const l = await request(app).get('/api/v1/rides/locations?q=Connaught'); expect(l.body.data.locations[0].name).toBe('Connaught Place');
    const me = await get('/auth/me'); expect(me.body.data.user.verificationStatus).toBe('UNVERIFIED');
    expect((await post('/trips/plan', { flight_id: 'flight-ap101-uuid', destination_zone_id: 'DEL_GUR_CYBER' })).status).toBe(403);
  });
  it('prices from a seeded matrix in integer paise and discloses custom estimates', async () => {
    const r = await post('/rides/estimate', body()); expect(r.status).toBe(200);
    expect(r.body.data.distance_km).toBe(4.2); expect(r.body.data.estimates.map((x: any) => x.estimatedFarePaise)).toEqual([6280, 9380, 12220, 15980, 22500]);
    expect(r.body.data.estimates[0].baseFarePaise + r.body.data.estimates[0].distanceFarePaise).toBe(6280);
    expect((await post('/rides/estimate', { pickup_location: 'loc_cp', drop_location: ' Connaught Place ' })).status).toBe(400);
    expect((await post('/rides/estimate', { pickup_location: '  ', drop_location: 'India Gate' })).status).toBe(400);
    const custom = await post('/rides/estimate', { pickup_location: 'My street', drop_location: 'India Gate' });
    expect(custom.body.data.distance_source).toBe('CUSTOM_DEMO_DISTANCE');
  });
  it('persists server-priced bookings and deduplicates retries, rejecting changed payloads', async () => {
    const payload = { ...body(), estimated_fare_paise: 1 };
    const first = await post('/rides/book', payload), retry = await post('/rides/book', payload);
    expect(first.status).toBe(201); expect(retry.body.data.booking.id).toBe(first.body.data.booking.id);
    expect(first.body.data.booking.estimated_fare_paise).toBe(6280);
    expect((await post('/rides/book', { ...payload, vehicle_type: 'AUTO' })).status).toBe(409);
    const stored = await prisma.rideBooking.findUnique({ where: { id: first.body.data.booking.id } }); expect(stored?.status).toBe('REQUESTED');
    await post(`/rides/${stored!.id}/cancel`, {});
  });
  it('honors valid quotes and rejects expired or mismatched quotes', async () => {
    const r = await post('/rides/estimate', body()), id = r.body.data.quote_id;
    expect((await post('/rides/book', { ...body(), quote_id: id, drop_location: 'Khan Market' })).status).toBe(409);
    const b = await post('/rides/book', { ...body(), quote_id: id }); expect(b.status).toBe(201);
    await post(`/rides/${b.body.data.booking.id}/cancel`, {});
    await prisma.rideQuote.update({ where: { id }, data: { expiresAt: new Date(0) } });
    expect((await post('/rides/book', { ...body(), quote_id: id })).status).toBe(409);
  });
  it.each(['BIKE', 'AUTO', 'CAB_MINI', 'CAB_SEDAN', 'CAB_SUV'])('completes and rates a %s with persisted events', async vehicle => {
    const b = await book(vehicle);
    expect((await post(`/demo/rides/${b.id}/advance`, { next_status: 'COMPLETED' })).status).toBe(409);
    for (const stage of ['DRIVER_ASSIGNED', 'ARRIVING', 'ARRIVED', 'STARTED', 'COMPLETED']) {
      const r = await post(`/demo/rides/${b.id}/advance`, {}); expect(r.status).toBe(200); expect(r.body.data.booking.status).toBe(stage);
      expect(r.body.data.booking.driver.is_simulated).toBe(true);
    }
    expect((await post(`/rides/${b.id}/rate`, { rating: 5 })).body.data.booking.user_rating).toBe(5);
    expect((await post(`/rides/${b.id}/cancel`, {})).status).toBe(409);
    const detail = await get(`/rides/${b.id}`); expect(detail.body.data.booking.events).toHaveLength(6);
    expect((await post(`/demo/rides/${b.id}/advance`, {})).status).toBe(409);
  });
  it('enforces ownership on detail, cancellation, rating and demo advancement', async () => {
    const b = await book();
    expect((await get(`/rides/${b.id}`, other)).status).toBe(404);
    for (const [path, payload] of [[`/rides/${b.id}/cancel`, {}], [`/rides/${b.id}/rate`, { rating: 5 }], [`/demo/rides/${b.id}/advance`, {}]] as const) expect((await post(path, payload, other)).status).toBe(404);
    expect((await post(`/rides/${b.id}/rate`, { rating: 5 })).status).toBe(409);
    expect((await post(`/rides/${b.id}/cancel`, {})).body.data.booking.status).toBe('CANCELLED');
    expect((await post(`/demo/rides/${b.id}/advance`, {})).status).toBe(409);
  });
  it('reserves available drivers exclusively and releases them after cancellation', async () => {
    const a = await book('AUTO'), b = await book('AUTO');
    expect((await post(`/demo/rides/${a.id}/advance`, {})).status).toBe(200);
    expect((await post(`/demo/rides/${b.id}/advance`, {})).status).toBe(409);
    expect((await post(`/rides/${a.id}/cancel`, {})).status).toBe(200);
    expect((await post(`/demo/rides/${b.id}/advance`, {})).status).toBe(200);
    await post(`/rides/${b.id}/cancel`, {});
  });
  it('gates simulation controls and prevents scheduled rides starting early', async () => {
    const b = await book(); process.env.DEMO_MODE = 'false';
    try { expect((await post(`/demo/rides/${b.id}/advance`, {})).status).toBe(403); } finally { process.env.DEMO_MODE = 'true'; }
    await post(`/rides/${b.id}/cancel`, {});
    const scheduled = await post('/rides/book', { ...body(), scheduled_at: new Date(Date.now() + 3600000).toISOString() });
    expect(scheduled.status).toBe(201); expect((await post(`/demo/rides/${scheduled.body.data.booking.id}/advance`, {})).status).toBe(409);
    expect((await post('/rides/book', { ...body(), scheduled_at: new Date(0).toISOString() })).status).toBe(400);
  });
  it('history is account-scoped and survives airport demo resets', async () => {
    const before = await get('/rides/history'); expect(before.body.data.rides.length).toBeGreaterThan(5);
    await seedDatabase('SUCCESSFUL_POOL', prisma);
    const after = await get('/rides/history'); expect(after.body.data.rides.length).toBe(before.body.data.rides.length);
    expect((await get('/rides/history', other)).body.data.rides).toHaveLength(0);
  });
});
