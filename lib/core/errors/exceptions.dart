/// Base exception class for the application
class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic details;

  AppException(this.message, {this.code, this.details});

  @override
  String toString() => 'AppException: $message';
}

/// Network related exceptions
class NetworkException extends AppException {
  NetworkException(super.message, {super.code, super.details});
}

/// Authentication related exceptions
class AuthException extends AppException {
  AuthException(super.message, {super.code, super.details});
}

/// Validation related exceptions
class ValidationException extends AppException {
  ValidationException(super.message, {super.code, super.details});
}

/// Not found exceptions
class NotFoundException extends AppException {
  NotFoundException(super.message, {super.code, super.details});
}

/// Unauthorized exceptions
class UnauthorizedException extends AppException {
  UnauthorizedException([String message = 'Unauthorized'])
      : super(message, code: 'UNAUTHORIZED');
}

/// Forbidden exceptions
class ForbiddenException extends AppException {
  ForbiddenException([String message = 'Forbidden'])
      : super(message, code: 'FORBIDDEN');
}

/// Server error exceptions
class ServerException extends AppException {
  ServerException([String message = 'Server error'])
      : super(message, code: 'SERVER_ERROR');
}

/// Cache related exceptions
class CacheException extends AppException {
  CacheException(super.message, {super.code, super.details});
}

/// Storage related exceptions
class StorageException extends AppException {
  StorageException(super.message, {super.code, super.details});
}
