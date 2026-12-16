import 'package:serverpod/serverpod.dart';

import '../../services/ai/aerobot_service.dart';
import '../../services/auth/service_authentication.dart';
import '../../services/redis/redis_service.dart';
import 'http_helpers.dart';

class AeroBotChatRoute extends Route {
  final ServiceAuthentication auth;
  final AeroRedisService Function(Session) redisFactory;
  final AeroBotService aeroBot;

  AeroBotChatRoute({
    required this.auth,
    required this.redisFactory,
    required this.aeroBot,
  }) : super(methods: {Method.post});

  @override
  Future<Result> handleCall(Session session, Request request) {
    return executeRoute(() async {
      auth.verifyGatewayRequest(request, session);
      final redis = redisFactory(session);
      final clientHash = auth.hashClientIdentifier(request, session);
      await redis.checkApiRateLimit(clientHash);

      final body = await readJsonBody(request);
      final rawMessages = (body['messages'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .toList();
      final context = (body['context'] as Map<String, dynamic>?) ?? const {};

      final result = await aeroBot.processChat(
        session,
        messages: rawMessages,
        context: context,
        redisService: redis,
        clientHash: clientHash,
      );

      return jsonRaw(200, {
        'success': true,
        'mode': result['mode'],
        'isSimulatedDemo': result['isSimulatedDemo'],
        'message': result['message'],
      });
    });
  }
}
