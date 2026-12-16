import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../../models/api_exception.dart';

Headers securityJsonHeaders({bool noStore = true}) => Headers.fromMap({
  if (noStore) 'cache-control': ['no-store'],
  'x-content-type-options': ['nosniff'],
  'x-frame-options': ['DENY'],
  'referrer-policy': ['no-referrer'],
});

Response jsonSuccess(
  Object? data, {
  int statusCode = 200,
  String? message,
  bool noStore = true,
}) {
  final payload = <String, dynamic>{
    'success': true,
    'message': ?message,
    'data': data,
  };
  return Response(
    statusCode,
    body: Body.fromString(
      jsonEncode(payload),
      mimeType: MimeType.json,
    ),
    headers: securityJsonHeaders(noStore: noStore),
  );
}

Response jsonRaw(
  int statusCode,
  Object payload, {
  bool noStore = true,
}) {
  return Response(
    statusCode,
    body: Body.fromString(
      jsonEncode(payload),
      mimeType: MimeType.json,
    ),
    headers: securityJsonHeaders(noStore: noStore),
  );
}

Response errorResponse(AeroApiException error) {
  return jsonRaw(error.statusCode, {
    'success': false,
    'error': {
      'code': error.code,
      'message': error.message,
      'details': ?error.details,
    },
  });
}

Future<Map<String, dynamic>> readJsonBody(
  Request request, {
  bool allowEmpty = false,
}) async {
  final raw = await request.readAsString();
  if (raw.trim().isEmpty) {
    if (allowEmpty) return <String, dynamic>{};
    throw const AeroApiException(
      400,
      'INVALID_JSON',
      'Request body must be a JSON object.',
    );
  }
  try {
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Expected JSON object');
    }
    return decoded;
  } catch (_) {
    throw const AeroApiException(
      400,
      'INVALID_JSON',
      'Request body must be valid JSON.',
    );
  }
}

Future<Result> executeRoute(
  Future<Result> Function() fn,
) async {
  try {
    return await fn();
  } on AeroApiException catch (e) {
    return errorResponse(e);
  } catch (e) {
    return errorResponse(
      const AeroApiException(
        500,
        'INTERNAL_SERVER_ERROR',
        'Internal server error',
      ),
    );
  }
}
