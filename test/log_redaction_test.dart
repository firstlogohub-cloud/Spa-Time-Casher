import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/core/network/interceptors/network_logger_interceptor.dart';
import 'package:spatime_cashier/core/utils/helper/app_log.dart';

const _secrets = {
  'password': 'Pw-7f3a-SECRET',
  'jwt': 'eyJhbGciOiJIUzI1NiJ9.SECRETJWT.sig',
  'customer name': 'Fatima Al-Qahtani',
  'customer name (ar)': 'فاطمة القحطاني',
  'email': 'fatima.secret@example.com',
  'phone': '+966500000001',
  'address': 'Building 12, Olaya Street',
  'neighborhood': 'Al Olaya District X',
  'lat': '24.713612',
  'lng': '46.675311',
};

class _Adapter implements HttpClientAdapter {
  Object body = const {};
  int status = 200;

  @override
  Future<ResponseBody> fetch(
      RequestOptions o, Stream<Uint8List>? s, Future<void>? c) async {
    return ResponseBody.fromString(jsonEncode(body), status, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    });
  }

  @override
  void close({bool force = false}) {}
}

Map<String, dynamic> _detailsResponse() => {
      'status': true,
      'code': 'request_loaded',
      'data': {
        'id': 151,
        'status': 'collecting_offers',
        'seconds_left': 42,
        'distance_km': 3.5,
        'neighborhood': _secrets['neighborhood'],
        'customer': {
          'name': _secrets['customer name'],
          'email': _secrets['email'],
          'phone': _secrets['phone'],
        },
        'customer_name': _secrets['customer name (ar)'],
        'address': _secrets['address'],
        'map': {'lat': double.parse(_secrets['lat']!), 'lng': double.parse(_secrets['lng']!)},
        'offers': [
          {
            'id': 79,
            'price': 250,
            'user': {'name': _secrets['customer name'], 'mobile': _secrets['phone']},
            'location': {'latitude': _secrets['lat'], 'longitude': _secrets['lng']},
          }
        ],
        'token': _secrets['jwt'],
      },
    };

void main() {
  late List<String> logs;
  late DebugPrintCallback original;
  late _Adapter adapter;
  late Dio dio;

  setUp(() {
    logs = [];
    original = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) {
      if (message != null) logs.add(message);
    };
    adapter = _Adapter();
    dio = Dio(BaseOptions(baseUrl: 'https://example.invalid/mdq'))
      ..httpClientAdapter = adapter
      ..interceptors.add(NetworkLoggerInterceptor());
  });

  tearDown(() => debugPrint = original);

  void expectNoSecrets() {
    final all = logs.join('\n');
    expect(all, isNotEmpty, reason: 'the logger must have printed something');
    for (final entry in _secrets.entries) {
      expect(all.contains(entry.value), isFalse,
          reason: '${entry.key} leaked into the log:\n$all');
    }
  }

  test('kDebugMode is on, so the logger really prints in this test', () {
    expect(kDebugMode, isTrue);
  });

  test('request: headers, body and query hide credentials and personal data',
      () async {
    await dio.post<dynamic>(
      '/end-user/login_cashier',
      queryParameters: {'lat': _secrets['lat'], 'lng': _secrets['lng'], 'cashier_id': 329},
      data: {'username': 'cashier_x', 'password': _secrets['password']},
      options: Options(headers: {
        'Authorization': 'Bearer ${_secrets['jwt']}',
        'X-Authorization': 'Bearer ${_secrets['jwt']}',
      }),
    );
    expectNoSecrets();
    final all = logs.join('\n');
    expect(all, contains('cashier_id'), reason: 'non-personal fields stay visible');
    expect(all, contains('329'));
  });

  test('response: customer, address, neighborhood and coordinates are hidden',
      () async {
    adapter.body = _detailsResponse();
    await dio.get<dynamic>('/end-user/v2/center/quick-requests/151');
    expectNoSecrets();
    final all = logs.join('\n');
    for (final kept in ['collecting_offers', '151', '79', '250', 'distance_km', 'request_loaded']) {
      expect(all, contains(kept), reason: '$kept should stay visible');
    }
  });

  test('error responses are redacted too', () async {
    adapter
      ..status = 422
      ..body = {
        'status': false,
        'message': 'invalid',
        'errors': {'address': _secrets['address'], 'phone': _secrets['phone']},
        'customer': {'name': _secrets['customer name']},
      };
    await expectLater(
      dio.post<dynamic>('/end-user/v2/center/quick-requests/151/offers'),
      throwsA(isA<DioException>()),
    );
    expectNoSecrets();
  });

  test('a body Dio left as a JSON string is parsed and redacted', () {
    final shown = AppLog.redact(jsonDecode(jsonEncode(_detailsResponse())));
    final text = jsonEncode(shown);
    for (final entry in _secrets.entries) {
      expect(text.contains(entry.value), isFalse, reason: entry.key);
    }
  });

  test('AppLog.e redacts a map payload', () {
    AppLog.e('details failed', {
      'customer': {'name': _secrets['customer name']},
      'lat': _secrets['lat'],
      'password': _secrets['password'],
    });
    expectNoSecrets();
  });

  test('redactUrl hides personal query values and keeps the rest', () {
    final url = AppLog.redactUrl(
        'https://x.invalid/mdq/v2/q?cashier_id=329&lat=24.71&lng=46.67&address=Olaya%2012');
    expect(url, contains('cashier_id=329'));
    expect(url, isNot(contains('24.71')));
    expect(url, isNot(contains('46.67')));
    expect(url, isNot(contains('Olaya')));
    expect(AppLog.redactUrl('https://x.invalid/a/b'), 'https://x.invalid/a/b');
  });

  test('null personal values print as null, not ***', () {
    final out = AppLog.redact({'customer': null, 'neighborhood': null, 'id': 1}) as Map;
    expect(out['customer'], isNull);
    expect(out['neighborhood'], isNull);
    expect(out['id'], 1);
  });
}
