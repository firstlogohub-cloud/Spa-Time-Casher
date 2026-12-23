import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';

void main() {
  test('real empty queue body parses as an empty queue', () {
    final body = jsonDecode(
      File('test/fixtures/real_center_queue_2026-11-01.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    expect(body['code'], 'queue_loaded');
    final parsed = QuickRequestsResponseModel.fromJson(body);
    expect(parsed.data?.requests, isEmpty);
    expect(parsed.message, 'تم تحميل صف الطلبات.');
  });
}
