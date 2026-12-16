import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/cache_busting.dart';
import 'src/generated/protocol.dart';
import 'src/generated/serverpod.dart';
import 'src/services/ai/aerobot_service.dart';
import 'src/services/auth/service_authentication.dart';
import 'src/services/redis/redis_service.dart';
import 'src/services/seed/seed_service.dart';
import 'src/web/routes/auth_routes.dart';
import 'src/web/routes/chat_routes.dart';
import 'src/web/routes/city_ride_routes.dart';
import 'src/web/routes/demo_routes.dart';
import 'src/web/routes/flight_trip_routes.dart';
import 'src/web/routes/health_routes.dart';
import 'src/web/routes/pool_routes.dart';
import 'src/web/routes/root.dart';

/// Custom HealthIndicator checking native Redis TCP/TLS ping on `/readyz`.
class RedisHealthIndicator extends HealthIndicator<String> {
  final Serverpod Function() _podLookup;

  RedisHealthIndicator(this._podLookup);

  @override
  String get name => 'aeropool:redis';

  @override
  String get componentType => HealthComponentType.datastore.name;

  @override
  Future<HealthCheckResult> check() async {
    try {
      final controller = _podLookup().redisController;
      if (controller == null) {
        return fail(output: 'Redis controller not configured');
      }
      final ok = await controller.ping();
      return ok
          ? pass(observedValue: 'pong')
          : fail(output: 'Redis ping failed');
    } catch (e) {
      return fail(output: 'Redis error: $e');
    }
  }
}

Future<void> run(List<String> args) async {
  late Serverpod pod;
  final auth = ServiceAuthentication();
  final aeroBot = AeroBotService();

  AeroRedisService redisFactory(Session session) => AeroRedisService(
    ServerpodRedisBackend(session.serverpod.redisController),
    envNamespace: session.serverpod.runMode,
  );

  pod = Serverpod(
    args,
    authenticationHandler: (session, key) async => null,
    healthConfig: HealthConfig(
      cacheTtl: const Duration(seconds: 2),
      additionalReadinessIndicators: [
        RedisHealthIndicator(() => pod),
      ],
    ),
  );

  // Public project landing & safe health/readiness endpoints.
  pod.webServer.addRoute(RootRoute(), '/');
  pod.webServer.addRoute(RootRoute(), '/index.html');
  pod.webServer.addRoute(HealthRoute(aeroBot: aeroBot), '/health');
  pod.webServer.addRoute(ReadyRoute(aeroBot: aeroBot), '/ready');

  // Authenticated gateway-to-Serverpod REST endpoints.
  pod.webServer.addRoute(
    MockLoginRoute(auth: auth, redisFactory: redisFactory),
    '/api/v1/auth/mock-login',
  );
  pod.webServer.addRoute(
    GuestLoginRoute(auth: auth, redisFactory: redisFactory),
    '/api/v1/auth/guest',
  );
  pod.webServer.addRoute(
    AuthMeRoute(auth: auth, redisFactory: redisFactory),
    '/api/v1/auth/me',
  );
  pod.webServer.addRoute(
    UpdatePreferencesRoute(auth: auth, redisFactory: redisFactory),
    '/api/v1/users/me/preferences',
  );

  pod.webServer.addRoute(
    DestinationsRoute(auth: auth, redisFactory: redisFactory),
    '/api/v1/destinations',
  );
  pod.webServer.addRoute(
    FlightSyncRoute(auth: auth, redisFactory: redisFactory),
    '/api/v1/flights/sync',
  );
  pod.webServer.addRoute(
    TripPlanRoute(auth: auth, redisFactory: redisFactory),
    '/api/v1/trips/plan',
  );

  pod.webServer.addRoute(
    PoolsModule(auth: auth, redisFactory: redisFactory),
    '/api/v1/pools',
  );
  pod.webServer.addRoute(
    FallbackModule(auth: auth, redisFactory: redisFactory),
    '/api/v1/fallback',
  );
  pod.webServer.addRoute(
    DemoModule(auth: auth, redisFactory: redisFactory),
    '/api/v1/demo',
  );
  pod.webServer.addRoute(
    CityRidesModule(auth: auth, redisFactory: redisFactory),
    '/api/v1/rides',
  );
  pod.webServer.addRoute(
    AeroBotChatRoute(
      auth: auth,
      redisFactory: redisFactory,
      aeroBot: aeroBot,
    ),
    '/api/v1/chat',
  );

  // Serve static web assets.
  pod.webServer.addRoute(
    StaticRoute.withCacheBusting(cacheBustingConfig),
    cacheBustingConfig.mountPrefix,
  );

  // Cloud storage
  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  await pod.start();

  // Seed initial synthetic demo data idempotently if DB is empty
  if (pod.runMode != ServerpodRunMode.test) {
    final session = await pod.createSession(enableLogging: false);
    try {
      final existingUser = await AeroUser.db.findFirstRow(session);
      if (existingUser == null) {
        await SeedService.seedDatabase(session, scenario: 'SUCCESSFUL_POOL');
      }
    } catch (e) {
      session.log(
        'Non-fatal: unable to run startup demo seed: $e',
        level: LogLevel.warning,
      );
    } finally {
      await session.close();
    }
  }
}
