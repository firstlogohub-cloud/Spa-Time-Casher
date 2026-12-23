import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/core/network/base_response.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';

const _createdJson = {
  'status': true,
  'code': 'request_created',
  'message': 'تم إنشاء الطلب.',
  'data': {
    'id': 12,
    'status': 'collecting_offers',
    'service_at': 'h',
    'duration': 30,
    'category': {
      'id': 3,
      'name': {'ar': 'مساج', 'en': 'Massage'},
    },
    'window_start': {
      'date': '2026-10-05',
      'time': '13:52',
      'iso': '2026-10-05T13:52:00+03:00',
      'datetime': '2026-10-05 13:52',
    },
    'window_end': {
      'date': '2026-10-05',
      'time': '19:52',
      'iso': '2026-10-05T19:52:00+03:00',
      'datetime': '2026-10-05 19:52',
    },
    'expires_at': {
      'date': '2026-10-05',
      'time': '14:02',
      'iso': '2026-10-05T14:02:27+03:00',
      'datetime': '2026-10-05 14:02',
    },
    'seconds_left': 600,
    'offers_count': 0,
    'address': 'حي الاختبار، الرياض',
    'targets_count': 1,
    'offers': <dynamic>[],
    'selected_offer': null,
    'pricing': null,
    'order_id': null,
  },
};

void main() {
  group('request_created response', () {
    late BaseResponse<QuickRequestModel> response;

    setUp(() {
      response = BaseResponse<QuickRequestModel>.fromJson(
        _createdJson,
        QuickRequestModel.fromJson,
      );
    });

    test('is a success with a string code and empty offers', () {
      expect(response.success, isTrue);
      expect(response.code, isNull);
      expect(() => response.dataOrThrow, returnsNormally);
    });

    test('parses the request in its collecting_offers state', () {
      final request = response.dataOrThrow;

      expect(request.id, 12);
      expect(request.status, 'collecting_offers');
      expect(request.serviceAt, 'h');
      expect(request.duration, 30);
      expect(request.secondsLeft, 600);
      expect(request.offersCount, 0);
    });

    test('parses the category with its localized name', () {
      final category = response.dataOrThrow.category!;

      expect(category.id, 3);
      expect(category.name?.ar, 'مساج');
      expect(category.name?.en, 'Massage');
    });

    test('parses the nested time objects', () {
      final request = response.dataOrThrow;

      expect(request.windowStart?.date, '2026-10-05');
      expect(request.windowStart?.time, '13:52');
      expect(request.windowStart?.iso, '2026-10-05T13:52:00+03:00');
      expect(request.windowStart?.datetime, '2026-10-05 13:52');
      expect(request.windowEnd?.datetime, '2026-10-05 19:52');
      expect(request.expiresAt?.iso, '2026-10-05T14:02:27+03:00');
    });

    test('keeps null selected_offer, pricing and order_id as null', () {
      final request = response.dataOrThrow;

      expect(request.selectedOffer, isNull);
      expect(request.pricing, isNull);
      expect(request.orderId, isNull);
      expect(request.myOffer, isNull);
    });
  });
}
