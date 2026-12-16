import { execSync } from 'node:child_process';

const BASE = 'http://127.0.0.1:3000';

async function assertEq(actual, expected, msg) {
  if (actual !== expected) {
    throw new Error(`${msg}: expected ${expected}, got ${actual}`);
  }
}

async function main() {
  console.log('=== Live Hybrid Serverpod + PostgreSQL + Redis Verification ===');

  // 1. Verify /api/health reports backendProvider === serverpod & postgres/redis true
  const healthRes = await fetch(`${BASE}/api/health`);
  const healthJson = await healthRes.json();
  await assertEq(healthRes.status, 200, '/api/health status');
  await assertEq(healthJson.backendProvider, 'serverpod', 'backendProvider');
  await assertEq(healthJson.serverpodReady, true, 'serverpodReady');
  await assertEq(healthJson.dependencies.postgres, true, 'postgres ready');
  await assertEq(healthJson.dependencies.redis, true, 'redis ready');
  console.log('✅ 1. /api/health verified Serverpod + Postgres + Redis');

  // 2. Verify direct Serverpod calls WITHOUT X-Internal-Secret are blocked (401)
  const directBlock = await fetch('http://127.0.0.1:8084/api/v1/auth/mock-login', {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify({ email: 'aarav@example.com' }),
  });
  await assertEq(directBlock.status, 401, 'Serverpod blocks unauthenticated internal calls');
  console.log('✅ 2. Serverpod internal service auth enforced (401 without secret)');

  // 3. Reset Demo via Next.js Gateway -> Serverpod
  const resetRes = await fetch(`${BASE}/api/v1/demo/reset`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: '{}',
  });
  await assertEq(resetRes.status, 200, 'demo reset status');
  await assertEq(resetRes.headers.get('x-aeropool-provider'), 'serverpod', 'gateway header');

  // 4. Sign in Riya, Aarav, Kabir, Neha
  async function login(email, method = 'MOCK_CORPORATE_EMAIL') {
    const r = await fetch(`${BASE}/api/v1/auth/mock-login`, {
      method: 'POST',
      headers: { 'content-type': 'application/json' },
      body: JSON.stringify({ email, verification_method: method }),
    });
    await assertEq(r.status, 200, `login ${email}`);
    const j = await r.json();
    return j.data.session_token;
  }

  const riyaToken = await login('riya@example.com');
  const aaravToken = await login('aarav@example.com', 'MOCK_LINKEDIN');
  const kabirToken = await login('kabir@example.com', 'MOCK_LINKEDIN');
  const nehaToken = await login('neha@example.com');

  // 5. Women-only direct API bypass rejection
  const bypassPref = await fetch(`${BASE}/api/v1/users/me/preferences`, {
    method: 'PATCH',
    headers: { 'content-type': 'application/json', authorization: `Bearer ${aaravToken}` },
    body: JSON.stringify({ gender_preference: 'WOMEN_ONLY' }),
  });
  await assertEq(bypassPref.status, 403, 'MAN blocked from setting WOMEN_ONLY preference');
  console.log('✅ 3. Women-only direct API restriction verified (403)');

  // 6. Concurrent last-seat booking race over real PostgreSQL + Serverpod
  const createPoolRes = await fetch(`${BASE}/api/v1/pools/create`, {
    method: 'POST',
    headers: { 'content-type': 'application/json', authorization: `Bearer ${riyaToken}` },
    body: JSON.stringify({
      trip_id: 'live-race-trip',
      flight_id: 'flight-ap102-uuid',
      destination_zone_id: 'DEL_GUR_CYBER',
      max_passengers: 2,
    }),
  });
  await assertEq(createPoolRes.status, 201, 'create 2-seat pool');
  const tinyPoolId = (await createPoolRes.json()).data.pool.id;

  const [raceA, raceB] = await Promise.all([
    fetch(`${BASE}/api/v1/pools/${tinyPoolId}/join`, {
      method: 'POST',
      headers: { 'content-type': 'application/json', authorization: `Bearer ${aaravToken}` },
      body: JSON.stringify({ trip_id: 'race-a', flight_id: 'flight-ap101-uuid' }),
    }),
    fetch(`${BASE}/api/v1/pools/${tinyPoolId}/join`, {
      method: 'POST',
      headers: { 'content-type': 'application/json', authorization: `Bearer ${kabirToken}` },
      body: JSON.stringify({ trip_id: 'race-b', flight_id: 'flight-ap103-uuid' }),
    }),
  ]);
  const raceStatuses = [raceA.status, raceB.status].sort((a, b) => a - b);
  if (raceStatuses[0] !== 200 || raceStatuses[1] !== 409) {
    throw new Error(`Expected concurrent last-seat race [200, 409], got ${raceStatuses.join(',')}`);
  }
  console.log('✅ 4. Real concurrent PostgreSQL FOR UPDATE seat lock verified ([200, 409])');

  // 7. City Rides manipulated fare ignored + full flow
  const guestRes = await fetch(`${BASE}/api/v1/auth/guest`, { method: 'POST', body: '{}' });
  const guestToken = (await guestRes.json()).data.session_token;
  const bookRes = await fetch(`${BASE}/api/v1/rides/book`, {
    method: 'POST',
    headers: {
      'content-type': 'application/json',
      authorization: `Bearer ${guestToken}`,
      'idempotency-key': `live-city-${Date.now()}`,
    },
    body: JSON.stringify({
      pickup_location: 'Connaught Place',
      drop_location: 'India Gate',
      vehicle_type: 'AUTO',
      payment_method: 'CASH',
      estimated_fare_paise: 1,
    }),
  });
  await assertEq(bookRes.status, 201, 'city ride book');
  const booking = (await bookRes.json()).data.booking;
  // AUTO base 35 + 14 * 4.2 = 93.8 INR = 9380 paise
  await assertEq(booking.estimated_fare_paise, 9380, 'server-authoritative fare ignores tampered client price');

  // IDOR test: Neha cannot cancel Guest's ride
  const idorCancel = await fetch(`${BASE}/api/v1/rides/${booking.id}/cancel`, {
    method: 'POST',
    headers: { 'content-type': 'application/json', authorization: `Bearer ${nehaToken}` },
    body: '{}',
  });
  await assertEq(idorCancel.status, 404, 'IDOR cross-user cancel blocked');
  console.log('✅ 5. City Ride server-authoritative pricing & ownership enforcement verified');

  // 8. AeroBot over /api/chat -> Serverpod
  const chatRes = await fetch(`${BASE}/api/chat`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify({
      messages: [{ sender: 'user', text: 'Find pool for AP101 to Cyber City' }],
      context: {},
    }),
  });
  await assertEq(chatRes.status, 200, '/api/chat status');
  await assertEq(chatRes.headers.get('x-aeropool-provider'), 'serverpod', '/api/chat Serverpod header');
  const chatJson = await chatRes.json();
  if (!chatJson.message?.card || chatJson.message.card.type !== 'pool_match') {
    throw new Error('AeroBot did not return pool_match card from Serverpod');
  }
  console.log(`✅ 6. AeroBot orchestrated on Serverpod (${chatJson.mode}) with Redis quota tracking`);

  // 9. Verify real Redis keys written in Docker aeropool_redis
  const keysRaw = execSync(
    `node -e "const fs=require('fs');const m=fs.readFileSync('backend/aeropool/aeropool_server/config/passwords.yaml','utf8').match(/development:[\\\\s\\\\S]*?redis:\\\\s*'([^']+)'/);process.stdout.write(m[1])" | xargs -I{} docker exec aeropool_redis redis-cli -a {} --no-auth-warning KEYS "aeropool:*"`,
    { encoding: 'utf8' }
  );
  if (!keysRaw.includes('aeropool:development:')) {
    throw new Error('Expected aeropool:development:* keys in Redis, got: ' + keysRaw);
  }
  console.log('✅ 7. Verified real namespaced Redis keys created in aeropool_redis');
  console.log('ALL HYBRID VERIFICATION CHECKS PASSED!');
}

main().catch((err) => {
  console.error('Hybrid Verification Failed:', err);
  process.exit(1);
});
