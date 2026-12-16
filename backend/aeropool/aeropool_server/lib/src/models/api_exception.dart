class AeroApiException implements Exception {
  final int statusCode;
  final String code;
  final String message;
  final Map<String, dynamic>? details;

  const AeroApiException(
    this.statusCode,
    this.code,
    this.message, {
    this.details,
  });

  @override
  String toString() => 'AeroApiException($statusCode, $code, $message)';
}
