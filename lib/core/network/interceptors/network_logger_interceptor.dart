import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../utils/helper/app_log.dart';

/// يسجّل حالة كل request/response/error بشكل واضح في debug mode.
class NetworkLoggerInterceptor extends Interceptor {
  static const _requestStartKey = 'network_logger_start_ms';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      options.extra[_requestStartKey] = DateTime.now().millisecondsSinceEpoch;
      AppLog.networkRequest(
        method: options.method,
        url: _fullUrl(options),
        headers: options.headers,
        queryParameters: options.queryParameters,
        body: options.data,
      );
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      final startedAt = response.requestOptions.extra[_requestStartKey] as int?;
      final duration = startedAt != null
          ? Duration(milliseconds: DateTime.now().millisecondsSinceEpoch - startedAt)
          : null;

      AppLog.networkResponse(
        method: response.requestOptions.method,
        url: _fullUrl(response.requestOptions),
        statusCode: response.statusCode,
        duration: duration,
        body: response.data,
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      final startedAt = err.requestOptions.extra[_requestStartKey] as int?;
      final duration = startedAt != null
          ? Duration(milliseconds: DateTime.now().millisecondsSinceEpoch - startedAt)
          : null;

      AppLog.networkError(
        method: err.requestOptions.method,
        url: _fullUrl(err.requestOptions),
        statusCode: err.response?.statusCode,
        duration: duration,
        type: err.type.name,
        message: err.message,
        body: err.response?.data,
      );
    }
    handler.next(err);
  }

  String _fullUrl(RequestOptions options) {
    if (options.uri.toString().isNotEmpty) {
      return options.uri.toString();
    }
    return '${options.baseUrl}${options.path}';
  }
}
