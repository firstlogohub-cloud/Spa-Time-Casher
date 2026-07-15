import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart' hide Environment;
import '../auth/auth_session_notifier.dart';
import '../constants/app_constants.dart';
import '../service/secure_storage_service.dart';
import '../config/app_config.dart';
import '../config/environment.dart';
import 'base_response.dart';
import 'error/app_exception.dart';
import 'interceptors/main_network_interceptor.dart';
import 'interceptors/network_logger_interceptor.dart';
import 'network_state_manager.dart';

abstract class ApiClient {
  Future<BaseResponse<T>> request<T>({
    required String url,
    required String method,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(Map<String, dynamic> json)? fromJsonT,
  });

  Future<void> retryPendingRequests();
}

@LazySingleton(as: ApiClient)
class DioApiClient implements ApiClient {
  late final Dio _dio;
  final NetworkStateNotifier _stateNotifier;
  final SecureStorageService _secureStorage;
  final AuthSessionNotifier _authSession;

  DioApiClient(
    this._stateNotifier,
    this._secureStorage,
    this._authSession,
  ) {
    _dio = Dio(BaseOptions(
      baseUrl: AppConfig.baseUrl,
      connectTimeout: Environment.connectionTimeout,
      receiveTimeout: Environment.receiveTimeout,
      headers: {
        'Accept': 'application/json',
        'Content-Type': AppConstants.contentType,
      },
    ));

    _dio.interceptors.addAll([
      MainNetworkInterceptor(_dio, _stateNotifier, _secureStorage, _authSession),
      NetworkLoggerInterceptor(),
    ]);
  }

  @override
  Future<BaseResponse<T>> request<T>({
    required String url,
    required String method,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(Map<String, dynamic> json)? fromJsonT,
  }) async {
    try {
      final response = await _dio.request(
        url,
        data: data,
        queryParameters: queryParameters,
        options: Options(method: method),
      );

      final Map<String, dynamic> parsedJson = response.data is String
          ? await compute(_parseJson, response.data.toString())
          : _asMap(response.data);

      return BaseResponse<T>.fromJson(parsedJson, fromJsonT);
    } on DioException catch (e) {
      throw handleDioError(e);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> retryPendingRequests() {
    return _stateNotifier.retryAllFailedRequests(_dio);
  }

  static Map<String, dynamic> _parseJson(String text) => json.decode(text);

  Map<String, dynamic> _asMap(dynamic data) {
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    throw ServerException(message: 'Unexpected response format');
  }
}
