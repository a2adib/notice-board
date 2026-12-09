sealed class AppException implements Exception {
  const AppException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;
}

final class ServerException extends AppException {
  const ServerException([
    super.message = 'Server request failed.',
    int? statusCode,
  ]) : super(statusCode: statusCode);
}

final class NetworkException extends AppException {
  const NetworkException([super.message = 'Unable to connect to the server.']);
}

final class CacheException extends AppException {
  const CacheException([super.message = 'Local storage operation failed.']);
}
