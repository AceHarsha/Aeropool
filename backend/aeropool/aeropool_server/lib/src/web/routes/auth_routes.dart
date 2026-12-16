import 'package:serverpod/serverpod.dart';

import '../../constants/aeropool_constants.dart';
import '../../generated/protocol.dart';
import '../../models/api_exception.dart';
import '../../serializers/dto_serializers.dart';
import '../../services/auth/service_authentication.dart';
import '../../services/redis/redis_service.dart';
import 'http_helpers.dart';

class MockLoginRoute extends Route {
  final ServiceAuthentication auth;
  final AeroRedisService Function(Session) redisFactory;

  MockLoginRoute({required this.auth, required this.redisFactory})
    : super(methods: {Method.post});

  @override
  Future<Result> handleCall(Session session, Request request) {
    return executeRoute(() async {
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );

      final body = await readJsonBody(request);
      final rawEmail = (body['email'] as String?)?.trim().toLowerCase() ?? '';
      final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
      if (!emailRegex.hasMatch(rawEmail)) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'A valid email address is required.',
        );
      }

      final method =
          (body['verification_method'] as String?)?.trim() ??
          'MOCK_CORPORATE_EMAIL';
      if (!{
        'MOCK_LINKEDIN',
        'MOCK_GOOGLE',
        'MOCK_CORPORATE_EMAIL',
      }.contains(method)) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'Invalid verification method.',
        );
      }

      final fullName = (body['full_name'] as String?)?.trim();
      final demoUserId = (body['demo_user_id'] as String?)?.trim();

      AeroUser? user;
      if (demoUserId != null && demoUserId.isNotEmpty) {
        user = await AeroUser.db.findFirstRow(
          session,
          where: (t) => t.externalId.equals(demoUserId),
        );
      }
      user ??= await AeroUser.db.findFirstRow(
        session,
        where: (t) => t.email.equals(rawEmail),
      );

      if (user == null) {
        final fallbackName = rawEmail.split('@').first;
        final resolvedName = (fullName != null && fullName.isNotEmpty)
            ? fullName
            : fallbackName;
        user = await AeroUser.db.insertRow(
          session,
          AeroUser(
            externalId: generateUuidV4(),
            fullName: resolvedName,
            displayName: resolvedName,
            email: rawEmail,
            verificationMethod: method,
            verificationStatus: 'VERIFIED',
            verificationIsSimulated: true,
            corporateDomain: rawEmail.split('@').last,
            gender: 'MAN',
            genderPreference: 'ANY',
            luggageSize: 'MEDIUM',
            luggageUnits: 2,
            destinationZoneId: 'DEL_GUR_CYBER',
            rating: 4.9,
            ratingIsSimulated: true,
          ),
        );
      }

      final sessionToken = auth.issueSessionToken(user.externalId, session);
      final expiresAt = DateTime.now()
          .toUtc()
          .add(const Duration(days: 7))
          .toIso8601String();

      return jsonSuccess(
        {
          'session_token': sessionToken,
          'user': DtoSerializers.user(user),
          'expires_at': expiresAt,
          'verification_is_simulated': true,
        },
        message: 'Demo login successful',
      );
    });
  }
}

class GuestLoginRoute extends Route {
  final ServiceAuthentication auth;
  final AeroRedisService Function(Session) redisFactory;

  GuestLoginRoute({required this.auth, required this.redisFactory})
    : super(methods: {Method.post});

  @override
  Future<Result> handleCall(Session session, Request request) {
    return executeRoute(() async {
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );

      final userId = generateUuidV4();
      final user = await AeroUser.db.insertRow(
        session,
        AeroUser(
          externalId: userId,
          fullName: 'City Guest',
          displayName: 'City Guest',
          email: 'guest-$userId@demo.aeropool.invalid',
          verificationMethod: 'MOCK_GUEST',
          verificationStatus: 'UNVERIFIED',
          verificationIsSimulated: true,
          gender: 'UNDISCLOSED',
          genderPreference: 'ANY',
          luggageSize: 'SMALL',
          luggageUnits: 1,
          rating: 5.0,
          ratingIsSimulated: true,
        ),
      );

      final sessionToken = auth.issueSessionToken(user.externalId, session);
      return jsonSuccess({
        'user': DtoSerializers.user(user),
        'session_token': sessionToken,
        'verification_is_simulated': true,
      });
    });
  }
}

class AuthMeRoute extends Route {
  final ServiceAuthentication auth;
  final AeroRedisService Function(Session) redisFactory;

  AuthMeRoute({required this.auth, required this.redisFactory})
    : super(methods: {Method.get});

  @override
  Future<Result> handleCall(Session session, Request request) {
    return executeRoute(() async {
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);
      return jsonSuccess({
        'user': DtoSerializers.user(user),
        'authenticated': true,
      });
    });
  }
}

class UpdatePreferencesRoute extends Route {
  final ServiceAuthentication auth;
  final AeroRedisService Function(Session) redisFactory;

  UpdatePreferencesRoute({required this.auth, required this.redisFactory})
    : super(methods: {Method.patch});

  @override
  Future<Result> handleCall(Session session, Request request) {
    return executeRoute(() async {
      auth.verifyGatewayRequest(request, session);
      await redisFactory(session).checkApiRateLimit(
        auth.hashClientIdentifier(request, session),
      );
      final user = await auth.requireAuthenticatedUser(request, session);
      final body = await readJsonBody(request);

      final gender = body['gender'] as String?;
      final genderPref = body['gender_preference'] as String?;
      final luggageSize = body['luggage_size'] as String?;
      final destinationZoneId = body['destination_zone_id'] as String?;

      if (gender != null &&
          !{'MAN', 'WOMAN', 'NON_BINARY', 'UNDISCLOSED'}.contains(gender)) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'Invalid gender value.',
        );
      }
      if (genderPref != null &&
          !{'ANY', 'SAME_GENDER', 'WOMEN_ONLY'}.contains(genderPref)) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'Invalid gender_preference value.',
        );
      }
      if (luggageSize != null && !luggageUnitsMap.containsKey(luggageSize)) {
        throw const AeroApiException(
          400,
          'VALIDATION_ERROR',
          'Invalid luggage_size value.',
        );
      }

      // Enforce that an UNDISCLOSED user cannot set WOMEN_ONLY
      final nextGender = gender ?? user.gender;
      final nextPref = genderPref ?? user.genderPreference;
      if (nextPref == 'WOMEN_ONLY' && nextGender != 'WOMAN') {
        throw const AeroApiException(
          403,
          'WOMEN_ONLY_ELIGIBILITY_REQUIRED',
          'WOMEN_ONLY pooling preference is restricted to profiles declaring WOMAN.',
        );
      }

      final updated = await AeroUser.db.updateRow(
        session,
        user.copyWith(
          gender: nextGender,
          genderPreference: nextPref,
          luggageSize: luggageSize ?? user.luggageSize,
          luggageUnits: luggageSize != null
              ? (luggageUnitsMap[luggageSize] ?? 2)
              : user.luggageUnits,
          destinationZoneId: destinationZoneId ?? user.destinationZoneId,
          updatedAt: DateTime.now().toUtc(),
        ),
      );

      return jsonSuccess(
        {
          'user': DtoSerializers.user(updated),
          'preferences_saved': true,
        },
        message: 'Preferences updated successfully',
      );
    });
  }
}
