import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/config/environment.dart';
import 'package:spatime_cashier/core/network/api_client.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/network/network_state_manager.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';
import 'package:spatime_cashier/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:spatime_cashier/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/datasources/quick_requests_remote_datasource.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/repositories/quick_requests_repository_impl.dart';

const _mockUrl = String.fromEnvironment('QR_MOCK_URL');
const _customerToken = 'mock-customer-token-7885';
const _cashier = 329;
const _specialist = 335;

class _MemSecureStorage extends Fake implements SecureStorageService {
  String? token;
  @override
  Future<void> writeToken(String value) async => token = value;
  @override
  Future<String?> readToken() async => token;
  @override
  Future<void> deleteToken() async => token = null;
  @override
  Future<void> clearAll() async => token = null;
}

class _MemHive extends Fake implements HiveService {
  final values = <String, String>{};
  @override
  String? readCashierId() => values['cashierId'];
  @override
  int? readCashierIdAsInt() => int.tryParse(values['cashierId'] ?? '');
  @override
  Future<void> writeCashierId(String value) async => values['cashierId'] = value;
  @override
  Future<void> deleteCashierId() async => values.remove('cashierId');
  @override
  String? readCenterId() => values['centerId'];
  @override
  int? readCenterIdAsInt() => int.tryParse(values['centerId'] ?? '');
  @override
  Future<void> writeCenterId(String value) async => values['centerId'] = value;
  @override
  Future<void> deleteCenterId() async => values.remove('centerId');
}

class _LoopbackOnly extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    final client = super.createHttpClient(context);
    client.connectionFactory = (uri, proxyHost, proxyPort) {
      if (uri.host != '127.0.0.1') {
        return Future.error(SocketException('blocked: ${uri.host}'));
      }
      return Socket.startConnect(uri.host, uri.port);
    };
    return client;
  }
}

Future<Map<String, dynamic>> _raw(String method, String path,
    {Map<String, dynamic>? body, String? token}) async {
  final client = HttpClient();
  try {
    final req = await client.openUrl(method, Uri.parse('$_mockUrl$path'));
    req.headers.contentType = ContentType.json;
    if (token != null) req.headers.set('Authorization', 'Bearer $token');
    if (body != null) req.write(jsonEncode(body));
    final res = await req.close();
    final json = jsonDecode(await utf8.decodeStream(res)) as Map<String, dynamic>;
    return {'_http': res.statusCode, ...json};
  } finally {
    client.close(force: true);
  }
}

Future<Map<String, dynamic>> _state() async =>
    ((await _raw('GET', '/__mock/state'))['data'] as Map).cast<String, dynamic>();

Map<String, dynamic> _request(Map<String, dynamic> s, int id) =>
    ((s['requests'] as List).cast<Map>().firstWhere((r) => r['id'] == id))
        .cast<String, dynamic>();

Future<int> _customerCreates() async {
  final r = await _raw('POST', '/mdq/end-user/v2/quick-requests',
      token: _customerToken,
      body: {
        'duration': 60,
        'service_at': 'h',
        'window_start': '2026-11-02 09:00',
        'window_end': '2026-11-02 12:00',
        'lat': 24.75,
        'lng': 46.67,
      });
  expect(r['status'], isTrue, reason: '$r');
  return r['data']['id'] as int;
}

Future<Map<String, dynamic>> _customerShows(int id) async =>
    (await _raw('GET', '/mdq/end-user/v2/quick-requests/$id', token: _customerToken))['data']
        as Map<String, dynamic>;

T _right<T>(Either<Failure, T> e) =>
    e.fold((l) => fail('expected success, got ${l.message} (${l.errorCode})'), (r) => r);

void main() {
  late QuickRequestsRepositoryImpl repo;

  setUpAll(() async {
    HttpOverrides.global = _LoopbackOnly();
    final storage = _MemSecureStorage();
    final hive = _MemHive();
    final session = AuthSessionNotifier(storage, hive);
    final client = DioApiClient(NetworkStateNotifier(), storage, session);
    if (_mockUrl.isEmpty) return;
    await _raw('POST', '/__mock/reset');
    final auth = AuthRepositoryImpl(AuthRemoteDataSourceImpl(client), storage, hive, session);
    _right(await auth.login(username: 'mock_cashier', password: 'mock-pass'));
    expect(hive.readCashierIdAsInt(), _cashier);
    expect(hive.readCenterIdAsInt(), 99);
    repo = QuickRequestsRepositoryImpl(QuickRequestsRemoteDatasourceImpl(client));
  });

  test('safety: BASE_URL and the mock are loopback only', () {
    expect(Uri.parse(Environment.baseUrl).host, '127.0.0.1');
    expect(Uri.parse(_mockUrl).host, '127.0.0.1');
  }, skip: _mockUrl.isEmpty);

  test('queue → details → specialists → offer → customer receives it → '
      'withdraw (Route 10) → ignore (Route 11) → customer cancels', () async {
    final id = await _customerCreates();

    final queue = _right(await repo.getQuickRequests(_cashier)).data!.requests!;
    expect(queue.map((r) => r!.id), [id]);
    expect(queue.single!.status, 'collecting_offers');
    expect(queue.single!.canPrice, isTrue);

    final details = _right(await repo.getQuickRequestDetails(id, _cashier)).data!;
    expect(details.id, id);
    expect(details.customer?.name, isNotNull);

    final specialists = _right(await repo.getQuickRequestSpecialists(id, _cashier))
        .data!.specialists!;
    final khaled = specialists.firstWhere((s) => s!.id == _specialist)!;
    final slot = khaled.slots!.first!;

    _right(await repo.sendOffer(
        requestId: id, cashierId: _cashier, price: 250, employeeId: _specialist, startsAt: slot));
    var seen = await _customerShows(id);
    expect((seen['offers'] as List).map((o) => o['id']), [79], reason: 'customer receives offer');

    final withdrawn = _right(await repo.withdrawOffer(id, _cashier));
    expect(withdrawn, isNotEmpty);
    expect((_request(await _state(), id)['offers'] as List).single['status'], 'withdrawn');
    seen = await _customerShows(id);
    expect(seen['offers'], isEmpty);
    final after = _right(await repo.getQuickRequestDetails(id, _cashier)).data!;
    expect(after.myOffer, isNull);
    expect(after.canPrice, isTrue);

    final again = await repo.withdrawOffer(id, _cashier);
    expect(again.isLeft(), isTrue);

    _right(await repo.ignoreRequest(id, _cashier));
    final queueAfter = _right(await repo.getQuickRequests(_cashier)).data!.requests!;
    expect(queueAfter.map((r) => r!.id), isNot(contains(id)));
    expect(_request(await _state(), id)['ignored_by_center'], isTrue);

    final cancel = await _raw('POST', '/mdq/end-user/v2/quick-requests/$id/cancel',
        token: _customerToken);
    expect(cancel['status'], isTrue);
    expect(_request(await _state(), id)['status'], 'cancelled');
  }, skip: _mockUrl.isEmpty);

  test('offer → customer pays → awaiting_confirmation in the queue → accept '
      '→ confirmed with order id', () async {
    final id = await _customerCreates();
    final slot = _right(await repo.getQuickRequestSpecialists(id, _cashier))
        .data!.specialists!.firstWhere((s) => s!.id == _specialist)!.slots!.first!;
    _right(await repo.sendOffer(
        requestId: id, cashierId: _cashier, price: 250, employeeId: _specialist, startsAt: slot));
    final offerId = ((await _customerShows(id))['offers'] as List).single['id'];
    final pay = await _raw('POST', '/mdq/end-user/v2/quick-requests/$id/pay',
        token: _customerToken, body: {'offer_id': offerId, 'payment_method': 'c'});
    expect(pay['data']['status'], 'awaiting_confirmation');

    final row = _right(await repo.getQuickRequests(_cashier))
        .data!.requests!.firstWhere((r) => r!.id == id)!;
    expect(row.status, 'awaiting_confirmation');
    expect(row.selectedOffer?.id, offerId);

    final accepted = _right(await repo.acceptRequest(id, _cashier));
    expect(accepted.data?.orderId, isNotNull);
    final seen = await _customerShows(id);
    expect(seen['status'], 'confirmed');
    expect(seen['order_id'], accepted.data!.orderId);
  }, skip: _mockUrl.isEmpty);

  test('Route 13: reject sends `reason`; the request is rejected', () async {
    final id = await _customerCreates();
    final slot = _right(await repo.getQuickRequestSpecialists(id, _cashier))
        .data!.specialists!.firstWhere((s) => s!.id == _specialist)!.slots!.first!;
    _right(await repo.sendOffer(
        requestId: id, cashierId: _cashier, price: 300, employeeId: _specialist, startsAt: slot));
    final offerId = ((await _customerShows(id))['offers'] as List).single['id'];
    await _raw('POST', '/mdq/end-user/v2/quick-requests/$id/pay',
        token: _customerToken, body: {'offer_id': offerId, 'payment_method': 'c'});

    _right(await repo.rejectRequest(id, _cashier, reason: 'Specialist unavailable'));
    final r = _request(await _state(), id);
    expect(r['status'], 'rejected');
    expect(r['reject_reason'], 'Specialist unavailable');

    final log = ((await _raw('GET', '/__mock/log'))['data']['log'] as List).cast<Map>();
    final rejectBody = log.lastWhere((e) => (e['path'] as String).endsWith('/reject'))['body'];
    expect(rejectBody, {'reason': 'Specialist unavailable'});
    expect((await _customerShows(id))['status'], 'rejected');
  }, skip: _mockUrl.isEmpty);

  test('real 404 shape: unknown request → Failure with request_not_found',
      () async {
    final r = await repo.getQuickRequestDetails(9999, _cashier);
    r.fold((f) {
      expect(f.errorCode, 'request_not_found');
      expect(f.message, 'الطلب غير موجود.');
    }, (_) => fail('expected a failure'));
  }, skip: _mockUrl.isEmpty);
}
