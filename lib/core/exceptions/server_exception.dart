/// Custom exceptions for the ShopEase application.
library;

/// Thrown when a network/server request fails.
class ServerException implements Exception {
  const ServerException({required this.message, this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => 'ServerException: $message (status: $statusCode)';
}

/// Thrown when there is no network connectivity.
class NetworkException implements Exception {
  const NetworkException({this.message = 'No internet connection.'});

  final String message;

  @override
  String toString() => 'NetworkException: $message';
}

/// Thrown when local storage operations fail.
class CacheException implements Exception {
  const CacheException({this.message = 'Cache operation failed.'});

  final String message;

  @override
  String toString() => 'CacheException: $message';
}
