/// Base exception class for the application
abstract class AppException implements Exception {
  final String message;
  final String? code;

  const AppException(this.message, [this.code]);

  @override
  String toString() => 'AppException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Exception thrown when there's a server error
class ServerException extends AppException {
  const ServerException(String message, [String? code]) : super(message, code);

  @override
  String toString() => 'ServerException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Exception thrown when there's a cache error
class CacheException extends AppException {
  const CacheException(String message, [String? code]) : super(message, code);

  @override
  String toString() => 'CacheException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Exception thrown when there's a network error
class NetworkException extends AppException {
  const NetworkException(String message, [String? code]) : super(message, code);

  @override
  String toString() => 'NetworkException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Exception thrown when authentication fails
class AuthException extends AppException {
  const AuthException(String message, [String? code]) : super(message, code);

  @override
  String toString() => 'AuthException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Exception thrown when validation fails
class ValidationException extends AppException {
  final Map<String, List<String>>? errors;

  const ValidationException(String message, [String? code, this.errors]) : super(message, code);

  @override
  String toString() => 'ValidationException: $message${code != null ? ' (Code: $code)' : ''}${errors != null ? ' Errors: $errors' : ''}';
}

/// Exception thrown when permission is denied
class PermissionException extends AppException {
  const PermissionException(String message, [String? code]) : super(message, code);

  @override
  String toString() => 'PermissionException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Exception thrown when a resource is not found
class NotFoundException extends AppException {
  const NotFoundException(String message, [String? code]) : super(message, code);

  @override
  String toString() => 'NotFoundException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Exception thrown when there's a timeout
class TimeoutException extends AppException {
  const TimeoutException(String message, [String? code]) : super(message, code);

  @override
  String toString() => 'TimeoutException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Exception thrown when there's a format error
class FormatException extends AppException {
  const FormatException(String message, [String? code]) : super(message, code);

  @override
  String toString() => 'FormatException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Exception thrown when OCR processing fails
class OcrException extends AppException {
  const OcrException(String message, [String? code]) : super(message, code);

  @override
  String toString() => 'OcrException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Exception thrown when camera operations fail
class CameraException extends AppException {
  const CameraException(String message, [String? code]) : super(message, code);

  @override
  String toString() => 'CameraException: $message${code != null ? ' (Code: $code)' : ''}';
}

