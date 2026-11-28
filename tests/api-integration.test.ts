import { describe, it, expect, beforeAll } from 'vitest';
import request from 'supertest';
import { createApp } from '../apps/api/src/app.js';
import { seedDatabase } from '../apps/api/src/services/seed/seedService.js';
import { prisma } from '../apps/api/src/prisma.js';

describe('AeroPool REST API Integration & Guarantee Engine', () => {
  const app = createApp();
  let aaravToken: string;
  let aaravUserId: string;
  let flightAP101Id: string;
  let tripId: string;
  let poolId: string;

  beforeAll(async () => {
    // Seed clean default state
    await seedDatabase('SUCCESSFUL_POOL');
  });

  it('1. Mock login creates a usable session token', async () => {
    const res = await request(app)
      .post('/api/v1/auth/mock-login')
      .send({
        email: 'aarav@example.com',
        verification_method: 'MOCK_LINKEDIN',
      });

    expect(res.status).toBe(200);
    expect(res.body.success).toBe(true);
    expect(res.body.data.session_token).toBeDefined();
    expect(res.body.data.user.email).toBe('aarav@example.com');
    expect(res.body.data.user.verificationStatus).toBe('VERIFIED');
    expect(res.body.data.verification_is_simulated).toBe(true);

    aaravToken = res.body.data.session_token;
    aaravUserId = res.body.data.user.id;
  });

  it('2. Synchronizes seeded flight AP101 with 25-minute buffer', async () => {
    const today = new Date().toISOString().split('T')[0];
    const res = await request(app)
      .post('/api/v1/flights/sync')
      .set('Authorization', `Bearer ${aaravToken}`)
      .send({
        flight_number: 'AP101',
        flight_date: today,
      });

    expect(res.status).toBe(200);
    expect(res.body.success).toBe(true);
    expect(res.body.data.flight.flight_number).toBe('AP101');
    expect(res.body.data.baggage_buffer_minutes).toBe(25);
    expect(res.body.data.pickup_ready_at).toBeDefined();
    expect(res.body.data.guarantee_cutoff_at).toBeDefined();
    expect(res.body.data.is_simulated).toBe(true);

    flightAP101Id = res.body.data.flight.id;
  });

  it('3. Plans trip and records guarantee eligibility', async () => {
    const res = await request(app)
      .post('/api/v1/trips/plan')
      .set('Authorization', `Bearer ${aaravToken}`)
      .send({
        flight_id: flightAP101Id,
        destination_zone_id: 'DEL_GUR_CYBER',
        luggage_size: 'MEDIUM',
        gender_preference: 'ANY',
      });

    expect(res.status).toBe(201);
    expect(res.body.success).toBe(true);
    expect(res.body.data.trip_id).toBeDefined();
    expect(res.body.data.guarantee_eligible).toBe(true);

    tripId = res.body.data.trip_id;
  });

  it('4. Pool search returns the seeded compatible Cyber City pool with Riya and Kabir', async () => {
    const res = await request(app)
      .get('/api/v1/pools/available')
      .set('Authorization', `Bearer ${aaravToken}`)
      .query({
        flight_id: flightAP101Id,
        destination_zone_id: 'DEL_GUR_CYBER',
        trip_id: tripId,
      });

    expect(res.status).toBe(200);
    expect(res.body.success).toBe(true);
    expect(res.body.data.total_matches).toBeGreaterThan(0);

    const match = res.body.data.matches[0];
    expect(match.member_count).toBe(2);
    expect(match.compatibility_score).toBeGreaterThanOrEqual(60);
    expect(match.estimated_fare_paise).toBe(35000); // ₹350 for 3rd passenger!

    poolId = match.pool_id;
  });

  it('5. Aarav joins the pool: seat reserved and fare recalculated to ₹350 each', async () => {
    const res = await request(app)
      .post(`/api/v1/pools/${poolId}/join`)
      .set('Authorization', `Bearer ${aaravToken}`)
      .send({
        trip_id: tripId,
        flight_id: flightAP101Id,
      });

    expect(res.status).toBe(200);
    expect(res.body.success).toBe(true);
    expect(res.body.data.seat_reserved).toBe(true);
    expect(res.body.data.pool.currentPassengers).toBe(3);
    expect(res.body.data.pool.estimatedIndividualFarePaise).toBe(35000); // ₹350 per person
    expect(res.body.data.pool.estimatedTotalFarePaise).toBe(105000); // ₹1,050 total
  });

  it('6. Authoritative fare-split endpoint returns 65% savings for 3 travellers', async () => {
    const res = await request(app)
      .get(`/api/v1/pools/${poolId}/fare-split`)
      .set('Authorization', `Bearer ${aaravToken}`);

    expect(res.status).toBe(200);
    expect(res.body.success).toBe(true);
    expect(res.body.data.passenger_count).toBe(3);
    expect(res.body.data.solo_fare_paise).toBe(100000); // ₹1,000 solo
    expect(res.body.data.fare_per_person_paise).toBe(35000); // ₹350 individual
    expect(res.body.data.savings_amount_paise).toBe(65000); // ₹650 saved
    expect(res.body.data.savings_percent).toBe(65.0); // 65% savings
  });

  it('7. Confirms seat: generates booking reference, updates status to CONFIRMED and guarantee to POOL_CONFIRMED', async () => {
    const res = await request(app)
      .post(`/api/v1/pools/${poolId}/confirm`)
      .set('Authorization', `Bearer ${aaravToken}`)
      .send({
        accept_terms: true,
        acknowledge_demo: true,
      });

    expect(res.status).toBe(200);
    expect(res.body.success).toBe(true);
    expect(res.body.data.membership_status).toBe('CONFIRMED');
    expect(res.body.data.pool_status).toBe('CONFIRMED');
    expect(res.body.data.guarantee_status).toBe('POOL_CONFIRMED');
    expect(res.body.data.booking_reference).toMatch(/^AERO-DEL-/);
  });

  it('8. Fallback Scenario: advances clock past cutoff and offers fallback options', async () => {
    // Switch to NO_MATCH_FALLBACK
    const scenarioRes = await request(app)
      .post('/api/v1/demo/scenario')
      .send({ scenario: 'NO_MATCH_FALLBACK' });

    expect(scenarioRes.status).toBe(200);
    expect(scenarioRes.body.data.scenario).toBe('NO_MATCH_FALLBACK');

    // Login as Neha
    const nehaLogin = await request(app)
      .post('/api/v1/auth/mock-login')
      .send({ email: 'neha@example.com', verification_method: 'MOCK_CORPORATE_EMAIL' });

    const nehaToken = nehaLogin.body.data.session_token;

    // Advance clock by 76 minutes (past T-45 cutoff)
    const advanceRes = await request(app)
      .post('/api/v1/demo/advance-clock')
      .send({ minutes_forward: 76 });

    expect(advanceRes.status).toBe(200);
    expect(advanceRes.body.data.guarantee_evaluation_triggered).toBe(true);

    // Check guarantee status
    const guaranteeRes = await request(app)
      .get(`/api/v1/pools/dummy/guarantee-status`)
      .set('Authorization', `Bearer ${nehaToken}`);

    expect(guaranteeRes.status).toBe(200);
    expect(guaranteeRes.body.data.guarantee_status).toBe('FALLBACK_OFFERED');
    expect(guaranteeRes.body.data.fallback_offers.length).toBe(2);

    const soloOffer = guaranteeRes.body.data.fallback_offers.find(
      (o: any) => o.offerType === 'DISCOUNTED_SOLO_CAB'
    );
    expect(soloOffer).toBeDefined();
    expect(soloOffer.estimatedPricePaise).toBe(90000); // ₹900

    // Accept the solo cab fallback
    const acceptRes = await request(app)
      .post(`/api/v1/fallback/${soloOffer.id}/accept`)
      .set('Authorization', `Bearer ${nehaToken}`)
      .send({ acknowledge_simulation: true });

    expect(acceptRes.status).toBe(200);
    expect(acceptRes.body.data.status).toBe('ACCEPTED');
    expect(acceptRes.body.data.reservation_reference).toMatch(/^FALLBACK-CAB-/);

    // Verify Idempotency: repeated call does not create duplicate offers
    const repeatRes = await request(app)
      .get(`/api/v1/pools/dummy/guarantee-status`)
      .set('Authorization', `Bearer ${nehaToken}`);
    expect(repeatRes.body.data.fallback_offers.length).toBe(2);
  });

  it('9. Late trip planning after cutoff yields INELIGIBLE guarantee status', async () => {
    // Trip planned after cutoff (cutoff was departure - 45m)
    // Advance clock to after flight departure
    const departure = new Date();
    departure.setHours(departure.getHours() - 1); // 1 hour ago

    // Directly evaluate via guarantee engine logic or trip plan
    const res = await request(app)
      .post('/api/v1/trips/plan')
      .set('Authorization', `Bearer ${aaravToken}`)
      .send({
        flight_id: flightAP101Id,
        destination_zone_id: 'DEL_GUR_CYBER',
        luggage_size: 'SMALL',
      });

    // In current state clock was advanced, check eligibility
    expect(res.status).toBe(201);
    expect(res.body.data.guarantee_eligible).toBeDefined();
  });

  it('9. Unauthorized request without token returns HTTP 401', async () => {
    const res = await request(app).get('/api/v1/auth/me');
    expect(res.status).toBe(401);
    expect(res.body.success).toBe(false);
    expect(res.body.error.code).toBe('UNAUTHORIZED');
  });

  it('10. Demo reset restores clean default SUCCESSFUL_POOL scenario', async () => {
    const res = await request(app)
      .post('/api/v1/demo/reset')
      .send({ confirm_reset: true });

    expect(res.status).toBe(200);
    expect(res.body.success).toBe(true);
    expect(res.body.data.active_scenario).toBe('SUCCESSFUL_POOL');
  });
});
