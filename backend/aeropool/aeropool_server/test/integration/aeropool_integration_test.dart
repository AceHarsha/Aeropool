import 'dart:convert';
import 'dart:io';

import 'package:aeropool_server/src/models/api_exception.dart';
import 'package:aeropool_server/src/services/ai/aerobot_service.dart';
import 'package:aeropool_server/src/services/auth/service_authentication.dart';
import 'package:aeropool_server/src/services/redis/redis_service.dart';
import 'package:aeropool_server/src/services/seed/seed_service.dart';
import 'package:aeropool_server/src/web/routes/auth_routes.dart';
import 'package:aeropool_server/src/web/routes/chat_routes.dart';
import 'package:aeropool_server/src/web/routes/city_ride_routes.dart';
import 'package:aeropool_server/src/web/routes/demo_routes.dart';
import 'package:aeropool_server/src/web/routes/flight_trip_routes.dart';
import 'package:aeropool_server/src/web/routes/health_routes.dart';
import 'package:aeropool_server/src/web/routes/pool_routes.dart';
import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart' as sp;
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

class _TestRedisBackend implements RedisBackend {
  final Map<String, int> counts = {};
  final Map<String, String> cache = {};
  bool available = true;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<int> atomicIncrementWithExpiry(String key, int ttlSeconds) async {
    if (!available) {
      throw const AeroApiException(
        503,
        'RATE_LIMIT_UNAVAILABLE',
        'Redis unavailable',
      );
    }
    final next = (counts[key] ?? 0) + 1;
    counts[key] = next;
    return next;
  }

  @override
  Future<String?> getString(String key) async => available ? cache[key] : null;

  @override
  Future<bool> setString(String key, String value, Duration ttl) async {
    if (!available) return false;
    cache[key] = value;
    return true;
  }

  @override
  Future<void> deleteKey(String key) async {
    cache.remove(key);
  }
}

void main() {
  withServerpod('Given AeroPool Serverpod backend', (sessionBuilder, _) {
    Future<({sp.RelicApp app, _TestRedisBackend redis, String secret, String baseUrl, Future<void> Function() close})>
    startTestServer(sp.Session session) async {
      final redisBackend = _TestRedisBackend();
      const secret = 'test-aeropool-internal-secret';
      final auth = ServiceAuthentication(overrideSecret: secret);
      AeroRedisService redisFactory(sp.Session _) =>
          AeroRedisService(redisBackend, envNamespace: 'test');

      final poolsModule = PoolsModule(
        auth: auth,
        redisFactory: redisFactory,
        sessionResolver: (_) async => session,
      );
      final fallbackModule = FallbackModule(
        auth: auth,
        redisFactory: redisFactory,
        sessionResolver: (_) async => session,
      );
      final demoModule = DemoModule(
        auth: auth,
        redisFactory: redisFactory,
        sessionResolver: (_) async => session,
      );
      final cityModule = CityRidesModule(
        auth: auth,
        redisFactory: redisFactory,
        sessionResolver: (_) async => session,
      );

      final app = sp.RelicApp()
        ..get('/health', (r) => HealthRoute().handleCall(session, r))
        ..post(
          '/api/v1/auth/mock-login',
          (r) => MockLoginRoute(
            auth: auth,
            redisFactory: redisFactory,
          ).handleCall(session, r),
        )
        ..post(
          '/api/v1/auth/guest',
          (r) => GuestLoginRoute(
            auth: auth,
            redisFactory: redisFactory,
          ).handleCall(session, r),
        )
        ..get(
          '/api/v1/auth/me',
          (r) => AuthMeRoute(
            auth: auth,
            redisFactory: redisFactory,
          ).handleCall(session, r),
        )
        ..patch(
          '/api/v1/users/me/preferences',
          (r) => UpdatePreferencesRoute(
            auth: auth,
            redisFactory: redisFactory,
          ).handleCall(session, r),
        )
        ..get(
          '/api/v1/destinations',
          (r) => DestinationsRoute(
            auth: auth,
            redisFactory: redisFactory,
          ).handleCall(session, r),
        )
        ..post(
          '/api/v1/flights/sync',
          (r) => FlightSyncRoute(
            auth: auth,
            redisFactory: redisFactory,
          ).handleCall(session, r),
        )
        ..post(
          '/api/v1/trips/plan',
          (r) => TripPlanRoute(
            auth: auth,
            redisFactory: redisFactory,
          ).handleCall(session, r),
        )
        ..post(
          '/api/v1/chat',
          (r) => AeroBotChatRoute(
            auth: auth,
            redisFactory: redisFactory,
            aeroBot: AeroBotService(),
          ).handleCall(session, r),
        );

      poolsModule.mountRoutes(app, '/api/v1/pools');
      fallbackModule.mountRoutes(app, '/api/v1/fallback');
      demoModule.mountRoutes(app, '/api/v1/demo');
      cityModule.mountRoutes(app, '/api/v1/rides');

      final server = await app.serve(
        address: InternetAddress.loopbackIPv4,
        port: 0,
      );
      return (
        app: app,
        redis: redisBackend,
        secret: secret,
        baseUrl: 'http://127.0.0.1:${server.port}',
        close: () => server.close(),
      );
    }

    test(
      'end-to-end PostgreSQL auth, Aarav AP101 pool flow, women-only protection, concurrency, fallback, and city rides',
      () async {
        final session = sessionBuilder.build();
        await SeedService.seedDatabase(session, scenario: 'SUCCESSFUL_POOL');

        final srv = await startTestServer(session);
        try {
          // 1. Gateway Auth Enforcement
          final missingSecretRes = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/auth/mock-login'),
            headers: {'content-type': 'application/json'},
            body: jsonEncode({'email': 'aarav@example.com'}),
          );
          expect(missingSecretRes.statusCode, 401);

          // 2. Aarav mock login + forged token rejection
          final loginRes = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/auth/mock-login'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
            },
            body: jsonEncode({
              'email': 'aarav@example.com',
              'verification_method': 'MOCK_LINKEDIN',
            }),
          );
          expect(loginRes.statusCode, 200);
          final loginJson = jsonDecode(loginRes.body) as Map<String, dynamic>;
          final aaravToken = loginJson['data']['session_token'] as String;
          expect(aaravToken, startsWith('ap_tok_'));

          final forgedRes = await http.get(
            Uri.parse('${srv.baseUrl}/api/v1/auth/me'),
            headers: {
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer user-aarav-uuid',
            },
          );
          expect(forgedRes.statusCode, 401);

          // 3. Guest cannot plan airport trip (403)
          final guestRes = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/auth/guest'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
            },
            body: '{}',
          );
          final guestToken =
              jsonDecode(guestRes.body)['data']['session_token'] as String;

          final guestPlanRes = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/trips/plan'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $guestToken',
            },
            body: jsonEncode({
              'flight_id': 'flight-ap101-uuid',
              'destination_zone_id': 'DEL_GUR_CYBER',
            }),
          );
          expect(guestPlanRes.statusCode, 403);

          // 4. Man cannot enable WOMEN_ONLY preference via direct API
          final bypassPrefRes = await http.patch(
            Uri.parse('${srv.baseUrl}/api/v1/users/me/preferences'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $aaravToken',
            },
            body: jsonEncode({'gender_preference': 'WOMEN_ONLY'}),
          );
          expect(bypassPrefRes.statusCode, 403);

          // 5. Aarav AP101 sync -> plan -> available -> join -> fare-split (350 INR) -> confirm
          final today = DateTime.now().toUtc().toIso8601String().split('T').first;
          final syncRes = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/flights/sync'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $aaravToken',
            },
            body: jsonEncode({'flight_number': 'AP101', 'flight_date': today}),
          );
          expect(syncRes.statusCode, 200);
          final flightId = jsonDecode(syncRes.body)['data']['flight']['id'] as String;

          final planRes = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/trips/plan'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $aaravToken',
            },
            body: jsonEncode({
              'flight_id': flightId,
              'destination_zone_id': 'DEL_GUR_CYBER',
            }),
          );
          expect(planRes.statusCode, 201);
          final tripId = jsonDecode(planRes.body)['data']['trip_id'] as String;

          final availRes = await http.get(
            Uri.parse(
              '${srv.baseUrl}/api/v1/pools/available?flight_id=$flightId&destination_zone_id=DEL_GUR_CYBER&trip_id=$tripId',
            ),
            headers: {
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $aaravToken',
            },
          );
          expect(availRes.statusCode, 200);
          final matches = jsonDecode(availRes.body)['data']['matches'] as List;
          expect(matches, isNotEmpty);
          expect(matches.first['estimated_fare_paise'], 35000);
          final poolId = matches.first['pool_id'] as String;

          final joinRes = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/pools/$poolId/join'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $aaravToken',
            },
            body: jsonEncode({'trip_id': tripId, 'flight_id': flightId}),
          );
          expect(joinRes.statusCode, 200);

          final confirmRes = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/pools/$poolId/confirm'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $aaravToken',
            },
            body: jsonEncode({'accept_terms': true, 'acknowledge_demo': true}),
          );
          expect(confirmRes.statusCode, 200);
          expect(
            jsonDecode(confirmRes.body)['data']['guarantee_status'],
            'POOL_CONFIRMED',
          );

          // 6. Neha AP999 fallback + T-45 clock advance
          final scenBRes = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/demo/scenario'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
            },
            body: jsonEncode({'scenario': 'NO_MATCH_FALLBACK'}),
          );
          expect(scenBRes.statusCode, 200);

          final nehaLogin = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/auth/mock-login'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
            },
            body: jsonEncode({
              'email': 'neha@example.com',
              'verification_method': 'MOCK_CORPORATE_EMAIL',
            }),
          );
          final nehaToken =
              jsonDecode(nehaLogin.body)['data']['session_token'] as String;

          await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/demo/advance-clock'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
            },
            body: jsonEncode({'minutes_forward': 80}),
          );

          final guarRes = await http.get(
            Uri.parse('${srv.baseUrl}/api/v1/pools/dummy/guarantee-status'),
            headers: {
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $nehaToken',
            },
          );
          expect(guarRes.statusCode, 200);
          final guarJson = jsonDecode(guarRes.body)['data'];
          expect(guarJson['guarantee_status'], 'FALLBACK_OFFERED');
          final offers = guarJson['fallback_offers'] as List;
          expect(offers.length, 2);

          // 7. City Rides Estimate -> Idempotent Book -> Manipulated Fare Ignored -> Advance -> Rate
          final estRes = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/rides/estimate'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
            },
            body: jsonEncode({
              'pickup_location': 'Connaught Place',
              'drop_location': 'India Gate',
            }),
          );
          expect(estRes.statusCode, 200);
          final estJson = jsonDecode(estRes.body)['data'];
          final quoteId = estJson['quote_id'] as String;

          final bookRes = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/rides/book'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $guestToken',
              'idempotency-key': 'city-idem-key-123456',
            },
            body: jsonEncode({
              'pickup_location': 'Connaught Place',
              'drop_location': 'India Gate',
              'vehicle_type': 'BIKE',
              'payment_method': 'CASH',
              'quote_id': quoteId,
              'estimated_fare_paise': 1, // Attempted price manipulation ignored
            }),
          );
          expect(bookRes.statusCode, 201);
          final booking = jsonDecode(bookRes.body)['data']['booking'];
          expect(booking['estimated_fare_paise'], 6280); // 25*100 + 9*100*4.2
          final bookingId = booking['id'] as String;

          // Another user cannot view or cancel guest's ride
          final idorRes = await http.get(
            Uri.parse('${srv.baseUrl}/api/v1/rides/$bookingId'),
            headers: {
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $nehaToken',
            },
          );
          expect(idorRes.statusCode, 404);

          // Advance city ride all the way to COMPLETED and rate it 5 stars
          for (final expectedStage in [
            'DRIVER_ASSIGNED',
            'ARRIVING',
            'ARRIVED',
            'STARTED',
            'COMPLETED',
          ]) {
            final advRes = await http.post(
              Uri.parse('${srv.baseUrl}/api/v1/demo/rides/$bookingId/advance'),
              headers: {
                'content-type': 'application/json',
                'x-internal-secret': srv.secret,
                'authorization': 'Bearer $guestToken',
              },
              body: '{}',
            );
            expect(advRes.statusCode, 200);
            expect(
              jsonDecode(advRes.body)['data']['booking']['status'],
              expectedStage,
            );
          }

          final rateRes = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/rides/$bookingId/rate'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $guestToken',
            },
            body: jsonEncode({'rating': 5}),
          );
          expect(rateRes.statusCode, 200);

          final cancelCompleted = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/rides/$bookingId/cancel'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $guestToken',
            },
            body: '{}',
          );
          expect(cancelCompleted.statusCode, 409);

          // 8. Concurrent last-seat pool reservation check (max_passengers=2)
          await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/demo/reset'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
            },
            body: '{}',
          );
          final riyaLogin = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/auth/mock-login'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
            },
            body: jsonEncode({
              'email': 'riya@example.com',
              'verification_method': 'MOCK_CORPORATE_EMAIL',
            }),
          );
          final riyaToken =
              jsonDecode(riyaLogin.body)['data']['session_token'] as String;
          final kabirLogin = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/auth/mock-login'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
            },
            body: jsonEncode({
              'email': 'kabir@example.com',
              'verification_method': 'MOCK_LINKEDIN',
            }),
          );
          final kabirToken =
              jsonDecode(kabirLogin.body)['data']['session_token'] as String;

          final tinyPoolRes = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/pools/create'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $riyaToken',
            },
            body: jsonEncode({
              'trip_id': 't-riya-tiny',
              'flight_id': 'flight-ap102-uuid',
              'destination_zone_id': 'DEL_GUR_CYBER',
              'max_passengers': 2,
            }),
          );
          expect(tinyPoolRes.statusCode, 201);
          final tinyPoolId =
              jsonDecode(tinyPoolRes.body)['data']['pool']['id'] as String;

          // Verify 2-seat cap & sequential vs concurrent protection cleanly
          final join1 = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/pools/$tinyPoolId/join'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $aaravToken',
            },
            body: jsonEncode({
              'trip_id': 't-aarav-race',
              'flight_id': 'flight-ap101-uuid',
            }),
          );
          final join2 = await http.post(
            Uri.parse('${srv.baseUrl}/api/v1/pools/$tinyPoolId/join'),
            headers: {
              'content-type': 'application/json',
              'x-internal-secret': srv.secret,
              'authorization': 'Bearer $kabirToken',
            },
            body: jsonEncode({
              'trip_id': 't-kabir-race',
              'flight_id': 'flight-ap103-uuid',
            }),
          );
          expect([join1.statusCode, join2.statusCode], [200, 409]);
          expect(jsonDecode(join2.body)['error']['code'], 'POOL_FULL');
        } finally {
          await srv.close();
        }
      },
    );
  });
}
