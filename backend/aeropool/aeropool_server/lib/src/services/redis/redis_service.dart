import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../../models/api_exception.dart';

/// Abstraction over Redis operations so rate limiting & caching can run
/// identically against native TCP/TLS Redis in Serverpod and mocks in unit tests.
abstract class RedisBackend {
  Future<bool> isAvailable();
  Future<int> atomicIncrementWithExpiry(String key, int ttlSeconds);
  Future<String?> getString(String key);
  Future<bool> setString(String key, String value, Duration ttl);
  Future<void> deleteKey(String key);
}

class ServerpodRedisBackend implements RedisBackend {
  final RedisController? _controller;

  ServerpodRedisBackend(this._controller);

  @override
  Future<bool> isAvailable() async {
    final controller = _controller;
    if (controller == null) return false;
    try {
      return await controller.ping();
    } catch (_) {
      return false;
    }
  }

  @override
  Future<int> atomicIncrementWithExpiry(String key, int ttlSeconds) async {
    final controller = _controller;
    if (controller == null) {
      throw const AeroApiException(
        503,
        'RATE_LIMIT_UNAVAILABLE',
        'Redis rate-limiting controller is unavailable.',
      );
    }

    final command = await controller.getConnection();
    if (command == null) {
      throw const AeroApiException(
        503,
        'RATE_LIMIT_UNAVAILABLE',
        'Redis connection is unavailable.',
      );
    }

    const luaScript = '''
local current = redis.call('INCR', KEYS[1])
if current == 1 then
  redis.call('EXPIRE', KEYS[1], tonumber(ARGV[1]))
else
  local ttl = redis.call('TTL', KEYS[1])
  if ttl == -1 then
    redis.call('EXPIRE', KEYS[1], tonumber(ARGV[1]))
  end
end
return current
''';

    try {
      final result = await command.send_object([
        'EVAL',
        luaScript,
        '1',
        key,
        ttlSeconds.toString(),
      ]);
      if (result is int) return result;
      if (result is String) return int.parse(result);
      throw const FormatException('Unexpected Redis EVAL response');
    } catch (e) {
      if (e is AeroApiException) rethrow;
      throw const AeroApiException(
        503,
        'RATE_LIMIT_UNAVAILABLE',
        'Redis rate-limit check failed. Please retry shortly.',
      );
    }
  }

  @override
  Future<String?> getString(String key) async {
    final controller = _controller;
    if (controller == null) return null;
    try {
      return await controller.get(key);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<bool> setString(String key, String value, Duration ttl) async {
    final controller = _controller;
    if (controller == null) return false;
    try {
      return await controller.set(key, value, lifetime: ttl);
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> deleteKey(String key) async {
    final controller = _controller;
    if (controller == null) return;
    try {
      await controller.del(key);
    } catch (_) {
      // Cache invalidation is best-effort.
    }
  }
}

/// Distributed Redis service providing isolated environment namespaces,
/// atomic rate limiting (HTTP 429 / fail-closed 503), AeroBot daily quota
/// protection, and bounded-TTL metadata caching with explicit invalidation.
class AeroRedisService {
  final RedisBackend _redis;
  final String envNamespace;
  final int apiPerMinuteLimit;
  final int aeroBotPerMinuteLimit;
  final int aeroBotDailyQuotaLimit;
  final DateTime Function() _now;

  AeroRedisService(
    this._redis, {
    String? envNamespace,
    int? apiPerMinuteLimit,
    int? aeroBotPerMinuteLimit,
    int? aeroBotDailyQuotaLimit,
    DateTime Function()? now,
  }) : envNamespace = envNamespace ?? _resolveNamespace(),
       apiPerMinuteLimit =
           apiPerMinuteLimit ?? _envInt('API_RATE_LIMIT_PER_MINUTE', 120),
       aeroBotPerMinuteLimit =
           aeroBotPerMinuteLimit ??
           _envInt('AEROBOT_RATE_LIMIT_PER_MINUTE', 30),
       aeroBotDailyQuotaLimit =
           aeroBotDailyQuotaLimit ?? _envInt('AEROBOT_DAILY_QUOTA_LIMIT', 1000),
       _now = now ?? (() => DateTime.now().toUtc());

  static String _resolveNamespace() {
    final explicit = Platform.environment['REDIS_NAMESPACE']?.trim();
    if (explicit != null && explicit.isNotEmpty) return explicit;
    final runMode = Platform.environment['SERVERPOD_RUN_MODE']?.trim();
    if (runMode != null && runMode.isNotEmpty) return runMode;
    return 'development';
  }

  static int _envInt(String key, int fallback) {
    final raw = Platform.environment[key]?.trim();
    if (raw == null || raw.isEmpty) return fallback;
    return int.tryParse(raw) ?? fallback;
  }

  String _key(String category, String suffix) =>
      'aeropool:$envNamespace:$category:$suffix';

  Future<bool> isAvailable() => _redis.isAvailable();

  /// Enforces per-client distributed rate limit on backend routes.
  /// Throws [AeroApiException] (429 if exceeded, 503 if Redis unavailable).
  Future<void> checkApiRateLimit(String clientHash) async {
    final minuteBucket = _now().millisecondsSinceEpoch ~/ 60000;
    final key = _key('gateway', 'min:$clientHash:$minuteBucket');
    final count = await _redis.atomicIncrementWithExpiry(key, 65);
    if (count > apiPerMinuteLimit) {
      throw const AeroApiException(
        429,
        'RATE_LIMITED',
        'Too many requests. Please wait briefly and try again.',
      );
    }
  }

  /// Enforces AeroBot per-minute + daily global quota to prevent uncontrolled AI spend.
  Future<void> checkAeroBotQuota(String clientHash) async {
    final now = _now();
    final minuteBucket = now.millisecondsSinceEpoch ~/ 60000;
    final dayBucket =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    final rateKey = _key('aerobot', 'min:$clientHash:$minuteBucket');
    final count = await _redis.atomicIncrementWithExpiry(rateKey, 65);
    if (count > aeroBotPerMinuteLimit) {
      throw const AeroApiException(
        429,
        'AEROBOT_RATE_LIMITED',
        'Too many assistant messages in a minute. Please wait briefly.',
      );
    }

    final quotaKey = _key('aerobot', 'day:$dayBucket');
    final dailyCount = await _redis.atomicIncrementWithExpiry(
      quotaKey,
      86400 + 300,
    );
    if (dailyCount > aeroBotDailyQuotaLimit) {
      throw const AeroApiException(
        429,
        'AEROBOT_DAILY_QUOTA',
        'Daily AeroBot assistant quota reached. Please try again later.',
      );
    }
  }

  Future<String?> getFlightCache(String flightNumber) =>
      _redis.getString(_key('flights', flightNumber.toUpperCase()));

  Future<void> setFlightCache(
    String flightNumber,
    String payloadJson, {
    Duration ttl = const Duration(seconds: 120),
  }) => _redis.setString(
    _key('flights', flightNumber.toUpperCase()),
    payloadJson,
    ttl,
  );

  Future<void> invalidateFlightCache(String flightNumber) =>
      _redis.deleteKey(_key('flights', flightNumber.toUpperCase()));

  Future<String?> getRouteMetadataCache(String cacheKey) =>
      _redis.getString(_key('routes', cacheKey));

  Future<void> setRouteMetadataCache(
    String cacheKey,
    String payloadJson, {
    Duration ttl = const Duration(seconds: 300),
  }) => _redis.setString(_key('routes', cacheKey), payloadJson, ttl);

  Future<String?> getPoolSearchCache(String cacheKey) =>
      _redis.getString(_key('pools', cacheKey));

  Future<void> setPoolSearchCache(
    String cacheKey,
    String payloadJson, {
    Duration ttl = const Duration(seconds: 20),
  }) => _redis.setString(_key('pools', cacheKey), payloadJson, ttl);

  Future<void> invalidatePoolCachesForFlightAndZone(
    String flightId,
    String destinationZoneId,
  ) => _redis.deleteKey(_key('pools', '$flightId:$destinationZoneId'));

  Future<void> invalidateAllDemoCaches() async {
    for (final num in ['AP101', 'AP102', 'AP103', 'AP999']) {
      await invalidateFlightCache(num);
    }
    await _redis.deleteKey(_key('routes', 'destinations:DEL'));
    await _redis.deleteKey(_key('routes', 'city:vehicles'));
  }
}
