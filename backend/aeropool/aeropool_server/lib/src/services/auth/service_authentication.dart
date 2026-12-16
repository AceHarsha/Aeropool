import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../../models/api_exception.dart';

/// Handles gateway-to-Serverpod authentication (`X-Internal-Secret`) as well
/// as signed end-user Bearer session validation (`ap_tok_<userExternalId>.<exp>.<sig>`).
class ServiceAuthentication {
  final String? overrideSecret;

  ServiceAuthentication({this.overrideSecret});

  String? resolveInternalSecret(Session? session) {
    final override = overrideSecret?.trim();
    if (override != null && override.isNotEmpty) return override;

    final envSecret = Platform.environment['SERVERPOD_INTERNAL_SECRET']?.trim();
    if (envSecret != null && envSecret.isNotEmpty) return envSecret;

    final passwordSecret =
        session?.passwords['internalGatewaySecret']?.trim() ??
        Platform.environment['SERVERPOD_PASSWORD_internalGatewaySecret']
            ?.trim();
    if (passwordSecret != null && passwordSecret.isNotEmpty) {
      return passwordSecret;
    }

    final testFallback = session?.serverpod.runMode == ServerpodRunMode.test
        ? 'aeropool-test-internal-secret'
        : null;
    return testFallback;
  }

  String resolveSessionSigningKey(Session? session) {
    final explicit = Platform.environment['SESSION_SIGNING_SECRET']?.trim();
    if (explicit != null && explicit.isNotEmpty) return explicit;
    return resolveInternalSecret(session) ?? 'aeropool-dev-fallback-key';
  }

  /// Validates the internal service secret presented in `X-Internal-Secret`.
  void verifyGatewayRequest(Request request, Session session) {
    final expected = resolveInternalSecret(session);
    if (expected == null || expected.isEmpty) {
      throw const AeroApiException(
        503,
        'INTERNAL_AUTH_NOT_CONFIGURED',
        'Internal service authentication secret is not configured.',
      );
    }

    final provided =
        request.headers['x-internal-secret']?.firstOrNull?.trim() ?? '';
    if (provided.isEmpty || !constantTimeEquals(expected, provided)) {
      throw const AeroApiException(
        401,
        'GATEWAY_UNAUTHORIZED',
        'Valid internal service authentication is required.',
      );
    }
  }

  /// Issues an HMAC-SHA256 signed opaque user session token.
  String issueSessionToken(
    String userExternalId,
    Session? session, {
    int ttlDays = 7,
  }) {
    final expiresMs = DateTime.now()
        .toUtc()
        .add(Duration(days: ttlDays))
        .millisecondsSinceEpoch;
    final payload = '$userExternalId.$expiresMs';
    final sig = _signPayload(payload, resolveSessionSigningKey(session));
    return 'ap_tok_$payload.$sig';
  }

  String _signPayload(String payload, String secret) {
    final hmac = Hmac(sha256, utf8.encode(secret));
    return hmac.convert(utf8.encode(payload)).toString();
  }

  /// Verifies the signed `Authorization: Bearer <token>` header and loads the
  /// authoritative [AeroUser] record from PostgreSQL.
  Future<AeroUser> requireAuthenticatedUser(
    Request request,
    Session session,
  ) async {
    final rawAuthHeader =
        request.headers['authorization']?.firstOrNull?.trim() ?? '';
    final authHeader = rawAuthHeader.isNotEmpty
        ? rawAuthHeader
        : (request.headers.authorization?.headerValue ?? '').trim();
    if (!authHeader.toLowerCase().startsWith('bearer ') ||
        authHeader.length <= 7) {
      throw const AeroApiException(
        401,
        'UNAUTHORIZED',
        'Missing or invalid Authorization header. Expected Bearer token.',
      );
    }

    final token = authHeader.substring(7).trim();
    if (!token.startsWith('ap_tok_')) {
      throw const AeroApiException(
        401,
        'UNAUTHORIZED',
        'Invalid or unsigned session token.',
      );
    }

    final body = token.substring('ap_tok_'.length);
    final parts = body.split('.');
    if (parts.length != 3) {
      throw const AeroApiException(
        401,
        'UNAUTHORIZED',
        'Malformed session token.',
      );
    }

    final userId = parts[0];
    final expMs = int.tryParse(parts[1]);
    final sig = parts[2];
    if (userId.isEmpty || expMs == null || sig.isEmpty) {
      throw const AeroApiException(
        401,
        'UNAUTHORIZED',
        'Malformed session token.',
      );
    }

    if (DateTime.now().toUtc().millisecondsSinceEpoch > expMs) {
      throw const AeroApiException(
        401,
        'SESSION_EXPIRED',
        'Session token has expired. Please sign in again.',
      );
    }

    final expectedSig = _signPayload(
      '$userId.$expMs',
      resolveSessionSigningKey(session),
    );
    if (!constantTimeEquals(expectedSig, sig)) {
      throw const AeroApiException(
        401,
        'UNAUTHORIZED',
        'Invalid session signature.',
      );
    }

    final user = await AeroUser.db.findFirstRow(
      session,
      where: (t) => t.externalId.equals(userId),
    );
    if (user == null) {
      throw const AeroApiException(
        401,
        'UNAUTHORIZED',
        'Invalid session token or user does not exist.',
      );
    }

    return user;
  }

  static bool constantTimeEquals(String a, String b) {
    final digestA = sha256.convert(utf8.encode(a)).bytes;
    final digestB = sha256.convert(utf8.encode(b)).bytes;
    var diff = 0;
    for (var i = 0; i < digestA.length; i++) {
      diff |= digestA[i] ^ digestB[i];
    }
    return diff == 0 && a.length == b.length;
  }

  String hashClientIdentifier(Request request, Session? session) {
    final forwardedFor = request.headers['x-forwarded-for']?.firstOrNull
        ?.split(',')
        .firstOrNull
        ?.trim();
    final rawClient = (forwardedFor != null && forwardedFor.isNotEmpty)
        ? forwardedFor
        : (request.headers['x-client-id']?.firstOrNull?.trim() ?? 'gateway');
    final salt = resolveInternalSecret(session) ?? 'aeropool-rate-salt';
    final digest = sha256.convert(utf8.encode('$salt:$rawClient')).toString();
    return digest.substring(0, 16);
  }
}
