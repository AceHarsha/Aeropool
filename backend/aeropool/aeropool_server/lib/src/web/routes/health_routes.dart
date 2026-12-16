import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../../services/ai/aerobot_service.dart';
import 'http_helpers.dart';

class HealthRoute extends Route {
  final AeroBotService _aeroBot;

  HealthRoute({AeroBotService? aeroBot})
    : _aeroBot = aeroBot ?? AeroBotService(),
      super(methods: {Method.get});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    return jsonRaw(200, {
      'status': 'ok',
      'service': 'AeroPool Serverpod Backend',
      'version': '2.0.0',
      'runMode': session.serverpod.runMode,
      'simulationNotice':
          'Flight schedules, verification checks, cab dispatch, and fallback reservations are simulated.',
      'aeroBot': {
        'geminiConfigured': _aeroBot.resolveGeminiApiKey(session) != null,
        'model': _aeroBot.resolveGeminiModel(),
        'deterministicFallbackAvailable': true,
      },
      'timestamp': DateTime.now().toUtc().toIso8601String(),
    });
  }
}

class ReadyRoute extends Route {
  final AeroBotService _aeroBot;

  ReadyRoute({AeroBotService? aeroBot})
    : _aeroBot = aeroBot ?? AeroBotService(),
      super(methods: {Method.get});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    var postgresOk = false;
    try {
      await session.db.unsafeSimpleQuery('SELECT 1');
      postgresOk = true;
    } catch (_) {
      postgresOk = false;
    }

    var redisOk = false;
    try {
      final controller = session.serverpod.redisController;
      if (controller != null) {
        redisOk = await controller.ping();
      }
    } catch (_) {
      redisOk = false;
    }

    final geminiConfigured = _aeroBot.resolveGeminiApiKey(session) != null;
    final requireInternalSecret =
        (Platform.environment['SERVERPOD_INTERNAL_SECRET']?.trim().isNotEmpty ==
            true) ||
        (session.passwords['internalGatewaySecret']?.trim().isNotEmpty == true);
    final ready = postgresOk && redisOk;

    return jsonRaw(ready ? 200 : 503, {
      'status': ready ? 'ready' : 'degraded',
      'dependencies': {
        'postgres': postgresOk,
        'redis': redisOk,
        'geminiConfigured': geminiConfigured,
        'internalAuthConfigured': requireInternalSecret,
      },
      'timestamp': DateTime.now().toUtc().toIso8601String(),
    });
  }
}
