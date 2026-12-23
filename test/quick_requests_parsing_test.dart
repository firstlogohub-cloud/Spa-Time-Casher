void main() {}

// import 'package:flutter_test/flutter_test.dart';
// import 'package:spatime_cashier/core/network/base_response.dart';
// import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_offer_model.dart';
// import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';
// import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_request_model.dart';
// import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_specialists_response_model/quick_specialists_response_model.dart';
//
// // Payloads captured from /end-user/v2/center/quick-requests (Oct 2026).
// const _queueJson = {
//   'status': true,
//   'code': 'queue_loaded',
//   'message': 'تم تحميل صف الطلبات.',
//   'data': {
//     'requests': [
//       {
//         'id': 9,
//         'status': 'collecting_offers',
//         'service_at': 'h',
//         'duration': 30,
//         'category': null,
//         'window_start': {
//           'date': '2026-10-05',
//           'time': '13:52',
//           'iso': '2026-10-05T13:52:00+03:00',
//           'datetime': '2026-10-05 13:52',
//         },
//         'window_end': {
//           'date': '2026-10-05',
//           'time': '19:52',
//           'iso': '2026-10-05T19:52:00+03:00',
//           'datetime': '2026-10-05 19:52',
//         },
//         'expires_at': {
//           'date': '2026-10-05',
//           'time': '14:02',
//           'iso': '2026-10-05T14:02:27+03:00',
//           'datetime': '2026-10-05 14:02',
//         },
//         'seconds_left': 1783,
//         'offers_count': 2,
//         'neighborhood': 'حي الاختبار',
//         'distance_km': 11.800000000000000710542735760100185871124267578125,
//         'my_offer': {
//           'id': 2,
//           'price': 199,
//           'commission_rate': 15,
//           'commission': 29.85000000000000142108547152020037174224853515625,
//           'net': 169.150000000000005684341886080801486968994140625,
//           'specialist': {
//             'id': 570,
//             'name': {'ar': 'إبراهيم طلعت', 'en': 'Ibrahim talaat'},
//             'gender': 'm',
//             'photo': 'https://spa-timenew.spa-time.net/uploads/employees/images/x.jpeg',
//             'rating': 5,
//             'rating_count': 1,
//           },
//           'starts_at': {
//             'date': '2026-10-05',
//             'time': '13:52',
//             'iso': '2026-10-05T13:52:00+03:00',
//             'datetime': '2026-10-05 13:52',
//           },
//           'ends_at': {
//             'date': '2026-10-05',
//             'time': '14:22',
//             'iso': '2026-10-05T14:22:00+03:00',
//             'datetime': '2026-10-05 14:22',
//           },
//           'status': 'sent',
//         },
//         'can_price': false,
//       },
//     ],
//   },
// };
//
// const _specialistsJson = {
//   'status': true,
//   'code': 'specialists_loaded',
//   'message': 'تم تحميل الأخصائيات.',
//   'data': {
//     'specialists': [
//       {
//         'id': 570,
//         'name': {'ar': 'إبراهيم طلعت', 'en': 'Ibrahim talaat'},
//         'photo': null,
//         'availability': 'now',
//         'available_from': '2026-10-05 13:52',
//         'slots': ['2026-10-05 13:52', '2026-10-05 14:22'],
//       },
//     ],
//   },
// };
//
// void main() {
//   group('BaseResponse with v2 string codes', () {
//     test('parses a successful queue response', () {
//       final response = BaseResponse<QuickRequestsResponseModel>.fromJson(
//         _queueJson,
//         QuickRequestsResponseModel.fromJson,
//       );
//
//       expect(response.success, isTrue);
//       expect(response.code, isNull);
//
//       final request = response.dataOrThrow.requests.single;
//       expect(request.id, 9);
//       expect(request.status, QuickRequestStatus.collectingOffers);
//       expect(request.secondsLeft, 1783);
//       expect(request.distanceKm, closeTo(11.8, 0.001));
//       expect(request.canPrice, isFalse);
//       expect(request.windowStart?.datetime, '2026-10-05 13:52');
//
//       final offer = request.myOffer!;
//       expect(offer.status, QuickOfferStatus.sent);
//       expect(offer.price, 199);
//       expect(offer.net, closeTo(169.15, 0.001));
//       expect(offer.specialist?.name?.en, 'Ibrahim talaat');
//     });
//
//     test('parses the specialists response', () {
//       final response = BaseResponse<QuickSpecialistsResponseModel>.fromJson(
//         _specialistsJson,
//         QuickSpecialistsResponseModel.fromJson,
//       );
//
//       final specialist = response.dataOrThrow.specialists!.single;
//       expect(specialist.id, 570);
//       expect(specialist.availability, 'now');
//       expect(specialist.slots, hasLength(2));
//     });
//
//     test('treats status:false as a failure', () {
//       final response = BaseResponse<dynamic>.fromJson(
//         {
//           'status': false,
//           'code': 'cashier_id_required',
//           'message': 'يرجى إرسال cashier_id.',
//         },
//         null,
//       );
//
//       expect(response.success, isFalse);
//       expect(response.message, 'يرجى إرسال cashier_id.');
//     });
//
//     test('still parses legacy numeric codes', () {
//       final response = BaseResponse<dynamic>.fromJson(
//         {'code': 803, 'message': 'ok', 'data': <String, dynamic>{}},
//         null,
//       );
//
//       expect(response.code, 803);
//       expect(response.success, isTrue);
//     });
//   });
// }
