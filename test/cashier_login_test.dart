import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spatime_cashier/core/constants/api_endpoints.dart';
import 'package:spatime_cashier/core/localization/l10n.dart';
import 'package:spatime_cashier/core/network/api_client.dart';
import 'package:spatime_cashier/core/network/base_response.dart';
import 'package:spatime_cashier/core/network/error/app_exception.dart';
import 'package:spatime_cashier/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:spatime_cashier/features/auth/data/model/login_response_model.dart';

class _MockApiClient extends Mock implements ApiClient {}

class _StubAdapter implements HttpClientAdapter {
  final int statusCode;
  final Map<String, dynamic> body;

  _StubAdapter(this.statusCode, this.body);

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  group('cashier login', () {
    test('successful response is parsed into LoginResponseModel', () async {
      const successJson = {
        'token': 'test-token',
        'center': [
          {'id': 7},
        ],
        'cashier': [
          {'id': 3, 'photo_url': null},
        ],
      };
      final apiClient = _MockApiClient();
      when(() => apiClient.request<LoginResponseModel>(
            url: ApiEndpoints.loginCashier,
            method: 'POST',
            data: {'username': 'cashier', 'password': 'secret'},
            fromJsonT: any(named: 'fromJsonT'),
          )).thenAnswer((invocation) async {
        final fromJsonT = invocation.namedArguments[#fromJsonT] as LoginResponseModel Function(Map<String, dynamic>);
        return BaseResponse<LoginResponseModel>.fromJson(Map<String, dynamic>.from(successJson), fromJsonT);
      });

      final result = await AuthRemoteDataSourceImpl(apiClient).login(username: 'cashier', password: 'secret');

      expect(result.token, 'test-token');
      expect(result.center?.first?.id, 7);
      expect(result.cashier?.first?.id, 3);
    });

    test('400 {"error":"invalid_credentials"} maps to an invalid-credentials message', () async {
      final dio = Dio()..httpClientAdapter = _StubAdapter(400, {'error': 'invalid_credentials'});

      AppException? exception;
      try {
        await dio.post(ApiEndpoints.loginCashier, data: {'username': 'u', 'password': 'p'});
      } on DioException catch (e) {
        exception = handleDioError(e);
      }

      expect(exception, isA<BadRequestException>());
      expect(exception!.statusCode, 400);
      expect(exception.message, L10n.invalidCredentials);
      expect(exception.message, isNot(L10n.unexpectedServerError));
    });

    test('API "message" still takes precedence over the error code', () async {
      final dio = Dio()
        ..httpClientAdapter = _StubAdapter(400, {'message': 'Account disabled', 'error': 'invalid_credentials'});

      AppException? exception;
      try {
        await dio.post(ApiEndpoints.loginCashier);
      } on DioException catch (e) {
        exception = handleDioError(e);
      }

      expect(exception!.message, 'Account disabled');
    });

    test('unknown error code falls back to the generic message', () async {
      final dio = Dio()..httpClientAdapter = _StubAdapter(400, {'error': 'something_new'});

      AppException? exception;
      try {
        await dio.post(ApiEndpoints.loginCashier);
      } on DioException catch (e) {
        exception = handleDioError(e);
      }

      expect(exception!.message, L10n.unexpectedServerError);
    });
  });
}
