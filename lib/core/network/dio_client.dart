import 'package:dio/dio.dart';
import 'package:paper_trading_app/core/constants/api_constants.dart';
import 'package:paper_trading_app/core/error/app_exceptions.dart';
import 'package:paper_trading_app/core/network/retry_interceptor.dart';

final class DioClient {
  final Dio _dio;

  DioClient(this._dio) {
    _dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: ApiConstants.connectTimeout,
      receiveTimeout: ApiConstants.receiveTimeout,
      headers: const {'Accept': 'application/json'},
    );

    _dio.interceptors.add(RetryInterceptor(_dio));
  }

  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.get(path, queryParameters: queryParameters);
    } on DioException catch (e) {
      throw _mapDioException(e);
    }
  }
}

AppException _mapDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.connectionError:
      return const NetworkException(
        'No internet connection or request timed out.',
      );

    case DioExceptionType.badResponse:
      final statusCode = e.response?.statusCode;

      if (statusCode == 429) {
        return RateLimitException(
          'Too many requests. Please try again later',
          retryAfter: _parseRetryAfter(e.response),
        );
      }
      return ServerException(
        _extractErrorMessage(e.response) ?? 'Server error occurred.',
        statusCode: statusCode,
      );

    default:
      return ServerException(
        e.message ?? 'Unexpected network error occurred.',
        statusCode: e.response?.statusCode,
      );
  }
}

Duration? _parseRetryAfter(Response<dynamic>? response) {
  final header = response?.headers.value('retry-after');
  if (header == null) return null;

  final seconds = int.tryParse(header);
  if (seconds != null && seconds > 0) {
    return Duration(seconds: seconds);
  }
  return null;
}

String? _extractErrorMessage(Response<dynamic>? response) {
  final data = response?.data;

  if (data is Map<String, dynamic>) {
    return (data['error'] ?? data['message'])?.toString();
  }
  return null;
}
