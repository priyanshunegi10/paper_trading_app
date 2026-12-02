import 'package:dio/dio.dart';
import 'package:paper_trading_app/core/constants/api_constants.dart';

final class RetryInterceptor extends Interceptor {
  final Dio _dio;

  const RetryInterceptor(this._dio);

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Check kar rahe hain ki ye request pehle kitni baar retry ho chuki hai.
    final retryCount = (err.requestOptions.extra['retryCount'] as int?) ?? 0;

    // Agar error retry karne layak hai AUR abhi 3 attempts poore nahi hue hain:
    if (_shouldRetry(err) && retryCount < ApiConstants.maxRetries) {
      // Counter ko 1 badha ke isi request ke 'extra' map mein save kar rahe hain
      // taaki agli baar bhi Dio ko yaad rahe ki kitne retry ho chuke hain.
      err.requestOptions.extra['retryCount'] = retryCount + 1;

      final delay = _getRetryDelay(err, retryCount);
      await Future.delayed(delay);

      try {
        // Jo original request fail hui thi (same URL, headers, query params),
        // usko exact waise hi dobara fire kar rahe hain.
        final response = await _dio.fetch(err.requestOptions);
        return handler.resolve(response);
      } on DioException catch (e) {
        return handler.next(e);
      }
    }
    return handler.next(err);
  }
}

bool _shouldRetry(DioException err) {
  switch (err.type) {
    // Net slow hai, timeout hua, ya connection drop hua — in sab pe retry banta hai.
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.connectionError:
      return true;

    case DioExceptionType.badResponse:
      final statusCode = err.response?.statusCode;

      return statusCode == 429 ||
          statusCode == 500 ||
          statusCode == 502 ||
          statusCode == 503 ||
          statusCode == 504;

    default:
      return false;
  }
}

Duration _getRetryDelay(DioException err, int retryCount) {
  // Agar CoinGecko ne header mein khud likh ke bheja hai ki 'itne second ruk ja',
  // toh hum apna timer chhod ke utna hi wait karenge.

  final retryAfterHeader = err.response?.headers.value('retry-after');
  if (retryAfterHeader != null) {
    final seconds = int.tryParse(retryAfterHeader);
    if (seconds != null && seconds > 0) {
      return Duration(seconds: seconds);
    }
  }
  // Warna har fail attempt pe wait time double hoga:
  // 1st fail = 2s, 2nd fail = 4s, 3rd fail = 8s.
  return ApiConstants.initialRetryDelay * (1 << retryCount);
}
