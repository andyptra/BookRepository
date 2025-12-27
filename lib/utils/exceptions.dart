// custom exceptions buat error handling yang lebih rapi
library;

abstract class AppException implements Exception {
  final String message;
  final dynamic originalError;

  AppException(this.message, {this.originalError});

  @override
  String toString() => message;
}

// jaringan/koneksi
class NetworkException extends AppException {
  NetworkException(super.message, {super.originalError});
}

// request kelamaan
class TimeoutException extends AppException {
  TimeoutException([String? msg, dynamic err])
      : super(msg ?? 'Request timed out', originalError: err);
}

// general http error
class ApiException extends AppException {
  final int? statusCode;

  ApiException(super.message, {this.statusCode, super.originalError});

  @override
  String toString() {
    if (statusCode != null) {
      return 'ApiException: $message (Status: $statusCode)';
    }
    return 'ApiException: $message';
  }
}

// 404
class NotFoundException extends ApiException {
  NotFoundException(super.message, {super.originalError}) : super(statusCode: 404);
}

// 5xx errors
class ServerException extends ApiException {
  ServerException(super.message, {int? statusCode, super.originalError})
      : super(statusCode: statusCode ?? 500);
}

// parsing error
class DataException extends AppException {
  DataException(super.message, {super.originalError});
}

// 401/403
class AuthException extends ApiException {
  AuthException(super.message, {int? statusCode, super.originalError})
      : super(statusCode: statusCode ?? 401);
}

// 400
class BadRequestException extends ApiException {
  BadRequestException(super.message, {super.originalError}) : super(statusCode: 400);
}
