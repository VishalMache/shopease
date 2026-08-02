import 'package:dio/dio.dart';
import '../exceptions/server_exception.dart';
import '../constants/app_constants.dart';

/// Singleton Dio HTTP client with interceptors for logging and error handling.
class DioClient {
  DioClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // ignore: avoid_print
          print('[DioClient] → ${options.method} ${options.path}');
          handler.next(options);
        },
        onResponse: (response, handler) {
          // ignore: avoid_print
          print('[DioClient] ← ${response.statusCode} ${response.requestOptions.path}');
          handler.next(response);
        },
        onError: (DioException error, handler) {
          // ignore: avoid_print
          print('[DioClient] ✗ ${error.message}');
          handler.next(error);
        },
      ),
    );
  }

  static final DioClient _instance = DioClient._internal();

  factory DioClient() => _instance;

  late final Dio _dio;

  /// Performs a GET request. Throws [ServerException] on failure.
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return response;
    } on DioException catch (e) {
      throw ServerException(
        message: _parseErrorMessage(e),
        statusCode: e.response?.statusCode,
      );
    } catch (e) {
      throw ServerException(message: 'An unexpected error occurred: $e');
    }
  }

  String _parseErrorMessage(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timed out. Please check your internet.';
      case DioExceptionType.receiveTimeout:
        return 'Server is taking too long to respond.';
      case DioExceptionType.badResponse:
        return 'Server error (${e.response?.statusCode}): ${e.response?.statusMessage}';
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
      case DioExceptionType.unknown:
      default:
        return 'Network error: ${e.message}';
    }
  }
}
