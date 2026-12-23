import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/core/network/base_response.dart';
import 'package:spatime_cashier/core/network/error/app_exception.dart';

void main() {
  Map<String, dynamic> asMap(Map<String, dynamic> json) => json;

  BaseResponse<Map<String, dynamic>> parse(Map<String, dynamic> json) =>
      BaseResponse<Map<String, dynamic>>.fromJson(json, asMap);

  test('status true with data: success, data returned', () {
    final r = parse({
      'status': true,
      'code': 'queue_loaded',
      'message': 'ok',
      'data': {'requests': <dynamic>[]},
    });
    expect(r.success, isTrue);
    expect(r.isExplicitFailure, isFalse);
    expect(r.isEffectiveSuccess, isTrue);
    expect(r.dataOrThrow, {'requests': <dynamic>[]});
  });

  test('status false with data: failure, dataOrThrow throws the message', () {
    final r = parse({
      'status': false,
      'code': 'offer_not_allowed',
      'message': 'لا يمكن إرسال العرض',
      'data': {'request': {'id': 151}},
    });
    expect(r.data, isNotNull, reason: 'payload is still parsed');
    expect(r.success, isFalse);
    expect(r.isExplicitFailure, isTrue);
    expect(r.isEffectiveSuccess, isFalse);
    expect(
      () => r.dataOrThrow,
      throwsA(isA<ServerException>()
          .having((e) => e.message, 'message', 'لا يمكن إرسال العرض')),
    );
  });

  test('status false without data: failure', () {
    final r = parse({'status': false, 'message': 'Not allowed'});
    expect(r.success, isFalse);
    expect(r.isEffectiveSuccess, isFalse);
    expect(() => r.dataOrThrow, throwsA(isA<ServerException>()));
  });

  test('status false wins over a numeric success code', () {
    final r = parse({'code': 200, 'status': false, 'data': {'id': 1}});
    expect(r.success, isFalse);
    expect(r.isEffectiveSuccess, isFalse);
  });

  test('missing status with data: still a success (legacy payloads)', () {
    final r = parse({'data': {'id': 1}});
    expect(r.isExplicitFailure, isFalse);
    expect(r.isEffectiveSuccess, isTrue);
    expect(r.dataOrThrow, {'id': 1});
  });

  test('missing status, top-level payload (cashier login shape): success', () {
    final r = parse({'token': 't', 'center': <dynamic>[], 'cashier': <dynamic>[]});
    expect(r.isEffectiveSuccess, isTrue);
    expect(r.dataOrThrow['token'], 't');
  });

  test('status true without data: success, but dataOrThrow still throws', () {
    final r = BaseResponse<Map<String, dynamic>>.fromJson(
      {'status': true, 'message': 'done'},
      null,
    );
    expect(r.success, isTrue);
    expect(r.isEffectiveSuccess, isTrue);
    expect(r.data, isNull);
    expect(() => r.dataOrThrow, throwsA(isA<ServerException>()));
  });

  test('a non-bool status is not treated as an explicit failure', () {
    final r = parse({'status': 'false', 'data': {'id': 1}});
    expect(r.isExplicitFailure, isFalse);
  });
}
