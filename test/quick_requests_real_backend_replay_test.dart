import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/core/constants/api_endpoints.dart';
import 'package:spatime_cashier/core/network/api_client.dart';
import 'package:spatime_cashier/core/network/base_response.dart';
import 'package:spatime_cashier/core/network/error/app_exception.dart';
import 'package:spatime_cashier/features/auth/data/model/login_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/datasources/quick_requests_remote_datasource.dart';

Map<String, dynamic> _fixture(String name) =>
    jsonDecode(File('test/fixtures/$name').readAsStringSync())
        as Map<String, dynamic>;

class _CannedApi implements ApiClient {
  final bodies = <String, Map<String, dynamic>>{};
  final calls = <String>[];
  final sentData = <String, dynamic>{};
  final sentQuery = <String, Map<String, dynamic>?>{};

  @override
  Future<BaseResponse<T>> request<T>({
    required String url,
    required String method,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(Map<String, dynamic> json)? fromJsonT,
  }) async {
    calls.add('$method $url');
    sentData['$method $url'] = data;
    sentQuery['$method $url'] = queryParameters;
    final body = bodies['$method $url'];
    if (body == null) throw StateError('no canned body for $method $url');
    return BaseResponse<T>.fromJson(Map<String, dynamic>.from(body), fromJsonT);
  }

  @override
  Future<void> retryPendingRequests() async {}
}

void main() {
  test('real cashier login: token at top level, center 99, cashier 329', () {
    final login = LoginResponseModel.fromJson(
      _fixture('real_cashier_login_2026-11-02.json'),
    );
    expect(login.token, '<redacted-jwt>');
    expect(login.center!.single!.id, 99);
    expect(login.center!.single!.name?.en, 'Health house');
    expect(login.cashier!.single!.id, 329);
  });

  test('real empty queue through the datasource the app uses', () async {
    final api = _CannedApi()
      ..bodies['GET ${ApiEndpoints.quickRequests}'] =
          _fixture('real_center_queue_2026-11-02.json');
    final response =
        await QuickRequestsRemoteDatasourceImpl(api).getQuickRequests(329);
    expect(api.calls, ['GET ${ApiEndpoints.quickRequests}']);
    expect(response.data?.requests, isEmpty);
  });

  test('real 404 request_not_found becomes NotFound with the server message',
      () {
    final body = _fixture('real_quick_request_not_found_2026-11-02.json');
    final options = RequestOptions(path: ApiEndpoints.quickRequestDetails(106));
    final exception = handleDioError(DioException(
      requestOptions: options,
      type: DioExceptionType.badResponse,
      response: Response(requestOptions: options, statusCode: 404, data: body),
    ));
    expect(exception, isA<NotFoundException>());
    expect(exception.message, body['message']);
  });

  test('reject accepted by the server stays a success when request is odd',
      () async {
    final api = _CannedApi()
      ..bodies['POST ${ApiEndpoints.quickRequestReject(151)}'] = {
        'status': true,
        'message': 'تم الرفض',
        'data': {
          'request': {'id': 151, 'window_start': 'not a date'},
        },
      };
    final response = await QuickRequestsRemoteDatasourceImpl(api)
        .rejectRequest(151, 329);
    expect(response.message, 'تم الرفض');
    expect(response.data?.request, isNull);
  });

  group('quick-request calls', () {
    late _CannedApi api;
    late QuickRequestsRemoteDatasourceImpl ds;
    setUp(() {
      api = _CannedApi();
      ds = QuickRequestsRemoteDatasourceImpl(api);
    });

    test('PHP empty object `data: []` on the queue is an empty queue', () async {
      api.bodies['GET ${ApiEndpoints.quickRequests}'] = {
        'status': true,
        'code': 'queue_loaded',
        'message': '',
        'data': <dynamic>[],
      };
      final response = await ds.getQuickRequests(329);
      expect(response.data?.requests, isNull);
    });

    test('`data: []` on details is an error with the generic message, '
        'not an empty request or Dart type error', () async {
      api.bodies['GET ${ApiEndpoints.quickRequestDetails(151)}'] = {
        'status': true,
        'message': '',
        'data': <dynamic>[],
      };
      await expectLater(
        ds.getQuickRequestDetails(151, 329),
        throwsA(isA<ServerException>()
            .having((e) => e.message, 'message', isNot(contains('TypeError')))
            .having((e) => e.message, 'message', isNot(contains('subtype')))),
      );
    });

    test('a refused call keeps the server message even with `data: []`',
        () async {
      api.bodies['POST ${ApiEndpoints.quickRequestAccept(151)}'] = {
        'status': false,
        'code': 'request_not_found',
        'message': 'الطلب غير موجود.',
        'data': <dynamic>[],
      };
      await expectLater(
        ds.acceptRequest(151, 329),
        throwsA(isA<ServerException>()
            .having((e) => e.message, 'message', 'الطلب غير موجود.')),
      );
    });

    test('send offer: exactly the contract body (price numeric, employee_id '
        'integer, starts_at Y-m-d H:i), no cashier_id', () async {
      final key = 'POST ${ApiEndpoints.quickRequestOffers(151)}';
      api.bodies[key] = {'status': true, 'message': 'تم إرسال العرض'};
      await ds.sendOffer(
        requestId: 151,
        cashierId: 329,
        price: 250,
        employeeId: 335,
        startsAt: '2026-11-02 10:30',
      );
      final body = api.sentData[key] as Map;
      expect(body, {'price': 250, 'employee_id': 335, 'starts_at': '2026-11-02 10:30'});
      expect(body['price'], isA<num>());
      expect(body['employee_id'], isA<int>());
      expect(api.sentQuery[key], isNull);
    });

    test('no quick-request call sends cashier_id', () async {
      for (final key in [
        'GET ${ApiEndpoints.quickRequests}',
        'GET ${ApiEndpoints.quickRequestDetails(151)}',
        'GET ${ApiEndpoints.quickRequestSpecialists(151)}',
        'POST ${ApiEndpoints.quickRequestAccept(151)}',
        'POST ${ApiEndpoints.quickRequestReject(151)}',
        'POST ${ApiEndpoints.quickRequestIgnore(151)}',
        'DELETE ${ApiEndpoints.quickRequestOffers(151)}',
      ]) {
        api.bodies[key] = {'status': true, 'message': 'ok', 'data': {}};
      }
      await ds.getQuickRequests(329);
      await ds.getQuickRequestDetails(151, 329).then((_) {}, onError: (_) {});
      await ds.getQuickRequestSpecialists(151, 329).then((_) {}, onError: (_) {});
      await ds.acceptRequest(151, 329);
      await ds.rejectRequest(151, 329);
      await ds.ignoreRequest(151, 329);
      await ds.withdrawOffer(151, 329);
      expect(api.calls, hasLength(7));
      for (final query in api.sentQuery.values) {
        expect(query?.containsKey('cashier_id') ?? false, isFalse);
      }
    });
  });
}
