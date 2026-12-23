import 'dart:convert';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/auth/bearer_token.dart';
import 'package:spatime_cashier/core/constants/api_endpoints.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/network/base_response.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/network/interceptors/main_network_interceptor.dart';
import 'package:spatime_cashier/core/network/network_state_manager.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';
import 'package:spatime_cashier/core/utils/helper/app_log.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_accept_response_model/quick_accept_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_reject_response_model/quick_reject_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_request_details_response_model/quick_request_details_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_send_offer_response_model/quick_send_offer_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_specialists_response_model/quick_specialists_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/domain/repositories/quick_requests_repository.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/domain/usecases/quick_requests_usecases.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_details/presentation/controllers/quick_request_details_controller.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_pricing/presentation/controllers/quick_request_pricing_controller.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/controllers/quick_requests_controller.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/providers/quick_requests_providers.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/utils/quick_request_formatter.dart';

class _MockSecureStorage extends Mock implements SecureStorageService {}

class _MockSession extends Mock implements AuthSessionNotifier {}

class _CannedAdapter implements HttpClientAdapter {
  final requests = <RequestOptions>[];
  Map<String, dynamic> body = {'status': true, 'data': {}};
  int statusCode = 200;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? s,
      Future<void>? c) async {
    requests.add(options);
    return ResponseBody.fromString(jsonEncode(body), statusCode, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    });
  }

  @override
  void close({bool force = false}) {}
}

class _FakeHive extends Fake implements HiveService {
  @override
  int? readCashierIdAsInt() => 329;
}

const _slot = '2026-11-02 10:30';

class _Repo implements QuickRequestsRepository {
  int listCalls = 0, detailsCalls = 0, sendCalls = 0, acceptCalls = 0;
  Either<Failure, QuickSendOfferResponseModel> sendResult =
      const Right(QuickSendOfferResponseModel(message: 'sent'));
  Either<Failure, QuickAcceptResponseModel> acceptResult =
      const Left(ServerFailure(message: 'timeout', statusCode: 408));
  QuickRequestModel details =
      const QuickRequestModel(id: 151, status: 'collecting_offers', canPrice: true);

  @override
  Future<Either<Failure, QuickRequestsResponseModel>> getQuickRequests(int c) async {
    listCalls++;
    return const Right(QuickRequestsResponseModel(
        data: QuickRequestsDataModel(requests: [])));
  }

  @override
  Future<Either<Failure, QuickRequestDetailsResponseModel>> getQuickRequestDetails(
      int r, int c) async {
    detailsCalls++;
    return Right(QuickRequestDetailsResponseModel(data: details));
  }

  @override
  Future<Either<Failure, QuickSpecialistsResponseModel>> getQuickRequestSpecialists(
          int r, int c) async =>
      const Right(QuickSpecialistsResponseModel(
        data: QuickSpecialistsDataModel(specialists: [
          QuickSpecialistModel(id: 335, availability: 'now', slots: [_slot]),
          QuickSpecialistModel(id: 336, availability: 'busy', slots: []),
        ]),
      ));

  @override
  Future<Either<Failure, QuickSendOfferResponseModel>> sendOffer({
    required int requestId,
    required int cashierId,
    required num price,
    required int employeeId,
    required String startsAt,
  }) async {
    sendCalls++;
    return sendResult;
  }

  @override
  Future<Either<Failure, QuickAcceptResponseModel>> acceptRequest(int r, int c) async {
    acceptCalls++;
    return acceptResult;
  }

  @override
  Future<Either<Failure, QuickRejectResponseModel>> rejectRequest(int r, int c,
          {String? reason}) =>
      throw UnimplementedError();

  @override
  Future<Either<Failure, String>> withdrawOffer(int requestId, int cashierId) =>
      throw UnimplementedError();

  @override
  Future<Either<Failure, String>> ignoreRequest(int requestId, int cashierId) =>
      throw UnimplementedError();
}

ProviderContainer _container(_Repo repo) {
  final c = ProviderContainer(overrides: [
    hiveServiceProvider.overrideWithValue(_FakeHive()),
    getQuickRequestsUseCaseProvider.overrideWithValue(GetQuickRequestsUseCase(repo)),
    getQuickRequestDetailsUseCaseProvider
        .overrideWithValue(GetQuickRequestDetailsUseCase(repo)),
    getQuickRequestSpecialistsUseCaseProvider
        .overrideWithValue(GetQuickRequestSpecialistsUseCase(repo)),
    sendQuickOfferUseCaseProvider.overrideWithValue(SendQuickOfferUseCase(repo)),
    acceptQuickRequestUseCaseProvider.overrideWithValue(AcceptQuickRequestUseCase(repo)),
  ]);
  addTearDown(c.dispose);
  return c;
}

Future<QuickRequestPricingController> _readyPricing(ProviderContainer c) async {
  final provider = quickRequestPricingControllerProvider(151);
  c.listen(provider, (_, __) {});
  await pumpEventQueue();
  final notifier = c.read(provider.notifier)
    ..onPriceChanged('250')
    ..selectSlot(335, _slot);
  return notifier;
}

void main() {
  group('Bearer token', () {
    test('normalizeBearerToken strips every leading Bearer and blanks', () {
      expect(normalizeBearerToken('jwt'), 'jwt');
      expect(normalizeBearerToken('  Bearer jwt '), 'jwt');
      expect(normalizeBearerToken('bearer Bearer jwt'), 'jwt');
      expect(normalizeBearerToken('Bearer '), isNull);
      expect(normalizeBearerToken(''), isNull);
      expect(normalizeBearerToken(null), isNull);
    });

    late _MockSecureStorage storage;
    late _MockSession session;
    late _CannedAdapter adapter;
    late Dio dio;
    setUp(() {
      storage = _MockSecureStorage();
      session = _MockSession();
      adapter = _CannedAdapter();
      dio = Dio(BaseOptions(baseUrl: 'https://example.invalid/mdq'))
        ..httpClientAdapter = adapter;
      dio.interceptors.add(
          MainNetworkInterceptor(dio, NetworkStateNotifier(), storage, session));
      when(() => session.signOut()).thenAnswer((_) async {});
    });

    test('a stored "Bearer <jwt>" goes out with one Bearer prefix', () async {
      when(() => storage.readToken()).thenAnswer((_) async => 'Bearer jwt-1');
      await dio.get<dynamic>(ApiEndpoints.quickRequests);
      final h = adapter.requests.single.headers;
      expect(h['Authorization'], 'Bearer jwt-1');
      expect(h['X-Authorization'], 'Bearer jwt-1');
    });

    test('HTTP 200 + status:false + token_expired asks to log in, keeps the '
        'session',
        () async {
      when(() => storage.readToken()).thenAnswer((_) async => 'jwt-1');
      adapter.body = {'status': false, 'code': 'token_expired', 'message': 'expired'};
      final r = await dio.get<dynamic>(ApiEndpoints.quickRequests);
      expect((r.data as Map)['status'], false, reason: 'caller still sees the failure');
      verify(() => session.markSessionExpired()).called(1);
      verifyNever(() => session.signOut());
    });

    test('HTTP 200 + status:false with a business code keeps the session',
        () async {
      when(() => storage.readToken()).thenAnswer((_) async => 'jwt-1');
      adapter.body = {'status': false, 'code': 'pricing_window_closed'};
      await dio.post<dynamic>(ApiEndpoints.quickRequestOffers(151));
      verifyNever(() => session.signOut());
    });

    test('a late token_expired for an older token leaves the new session alone',
        () async {
      var stored = 'jwt-old';
      when(() => storage.readToken()).thenAnswer((_) async => stored);
      adapter.body = {'status': false, 'code': 'token_expired'};
      dio.interceptors.insert(
          0, InterceptorsWrapper(onResponse: (r, h) {
        stored = 'jwt-new';
        h.next(r);
      }));
      await dio.get<dynamic>(ApiEndpoints.quickRequests);
      verifyNever(() => session.signOut());
    });
  });

  group('Logs never contain a JWT or password', () {
    test('redact masks secrets at any depth and keeps the rest', () {
      final out = AppLog.redact({
        'username': 'cashier',
        'password': 'p@ss',
        'token': 'eyJ.jwt',
        'data': {
          'user_new_token': 'eyJ.u',
          'list': [
            {'access_token': 'a', 'id': 1}
          ],
        },
        'X-Authorization': 'Bearer eyJ',
      }) as Map;
      final text = jsonEncode(out);
      for (final secret in ['p@ss', 'eyJ', '"a"']) {
        expect(text.contains(secret), isFalse, reason: secret);
      }
      expect(out['username'], '***');
      expect((out['data'] as Map)['list'][0]['id'], 1);
    });
  });

  group('String error codes', () {
    test('BaseResponse keeps the v2 string code', () {
      final r = BaseResponse<dynamic>.fromJson(
          {'status': false, 'code': 'pricing_window_closed', 'message': 'm'}, null);
      expect(r.errorCode, 'pricing_window_closed');
      expect(r.isEffectiveSuccess, isFalse);
      expect(() => r.dataOrThrow, throwsA(isA<Exception>()));
    });
  });

  group('09 specialists parsing', () {
    test('malformed rows are dropped; names and slots are taken as sent', () {
      final data = parseQuickSpecialistsData({
        'specialists': [
          {
            'id': '335',
            'name': {'ar': 'خالد', 'en': 'Khaled'},
            'photo': 'p.jpg',
            'availability': 'now',
            'available_from': '2026-11-02 10:00',
            'slots': [_slot, null, 7, '', _slot, '2026-11-02 11:30'],
          },
          {'id': 336, 'name': 'Sara', 'availability': 'busy', 'slots': null},
          {'name': 'no id', 'slots': [_slot]},
          'not an object',
          null,
        ],
      });
      final s = data.specialists!;
      expect(s.map((e) => e!.id), [335, 336]);
      expect(s[0]!.name?.en, 'Khaled');
      expect(s[0]!.name?.ar, 'خالد');
      expect(s[0]!.slots, [_slot, '2026-11-02 11:30']);
      expect(s[0]!.availableFrom, '2026-11-02 10:00');
      expect(s[1]!.name?.en, 'Sara');
      expect(s[1]!.slots, isEmpty, reason: 'no slots are invented for a busy specialist');
    });

    test('missing specialists list parses as empty, not as an error', () {
      expect(parseQuickSpecialistsData({}).specialists, isEmpty);
    });
  });

  group('08 details normalization', () {
    test('can_price as 1/0/strings, date strings, string names', () {
      final r = parseQuickRequest({
        'id': '151',
        'status': 'collecting_offers',
        'can_price': 1,
        'seconds_left': '42',
        'window_start': '2026-11-02 09:00',
        'window_end': {'datetime': '2026-11-02 12:00'},
        'expires_at': null,
        'category': {'id': '1', 'name': 'Massage'},
        'customer': 'Fatima',
        'map': {'lat': '24.7136', 'lng': 46.6753},
        'rivals_count': '2',
        'my_offer': null,
        'distance_km': '3.5',
      });
      expect(r.canPrice, isTrue);
      expect(r.secondsLeft, 42);
      expect(r.windowStart?.datetime, '2026-11-02 09:00');
      expect(r.windowEnd?.datetime, '2026-11-02 12:00');
      expect(r.expiresAt, isNull);
      expect(r.category?.name?.en, 'Massage');
      expect(r.customer?.name, 'Fatima');
      expect(r.map?.lat, 24.7136);
      expect(r.rivalsCount, 2);
      expect(r.myOffer, isNull);
      expect(r.distanceKm, 3.5);
      expect(parseQuickRequest({'id': 1, 'can_price': '0'}).canPrice, isFalse);
      expect(parseQuickRequest({'id': 1, 'can_price': 'maybe'}).canPrice, isNull);
    });

    test('a non-date string is a malformed row', () {
      expect(() => parseQuickRequest({'id': 1, 'window_start': 'soon'}),
          throwsFormatException);
      expect(tryParseQuickRequest({'id': 1, 'window_start': 'soon'}), isNull);
    });

    test('my_offer with string times and specialist name', () {
      final r = parseQuickRequest({
        'id': 151,
        'my_offer': {
          'id': '79',
          'price': '250',
          'status': 'pending',
          'starts_at': _slot,
          'specialist': {'id': 335, 'name': 'Khaled'},
        },
      });
      expect(r.myOffer?.id, 79);
      expect(r.myOffer?.price, 250);
      expect(r.myOffer?.startsAt?.datetime, _slot);
      expect(r.myOffer?.specialist?.name?.en, 'Khaled');
    });

    test('seconds_left 0 closes pricing even when can_price is still true', () {
      expect(
          QuickRequestFormatter.canPrice(const QuickRequestModel(
              id: 1, status: 'collecting_offers', canPrice: true, secondsLeft: 0)),
          isFalse);
      expect(
          QuickRequestFormatter.canPrice(const QuickRequestModel(
              id: 1, status: 'collecting_offers', canPrice: true, secondsLeft: 30)),
          isTrue);
    });
  });

  group('10 offer submission', () {
    test('a slot not in the specialists response cannot be chosen', () async {
      final repo = _Repo();
      final c = _container(repo);
      final p = await _readyPricing(c);
      p.selectSlot(335, '2026-11-02 23:00');
      p.selectSlot(336, _slot);
      p.selectSlot(999, _slot);
      final s = c.read(quickRequestPricingControllerProvider(151));
      expect(s.selectedSpecialistId, 335);
      expect(s.selectedSlot, _slot);
    });

    test('sends once; a second sendOffer after success sends nothing', () async {
      final repo = _Repo();
      final c = _container(repo);
      c.listen(quickRequestsControllerProvider, (_, __) {});
      final p = await _readyPricing(c);
      expect(await p.sendOffer(), 'sent');
      expect(await p.sendOffer(), isNull);
      expect(repo.sendCalls, 1);
    });

    test('not sent when the loaded details say pricing is closed', () async {
      final repo = _Repo()
        ..details = const QuickRequestModel(
            id: 151, status: 'collecting_offers', canPrice: false);
      final c = _container(repo);
      c.listen(quickRequestDetailsControllerProvider(151), (_, __) {});
      final p = await _readyPricing(c);
      expect(await p.sendOffer(), isNull);
      expect(repo.sendCalls, 0);
    });

    test('pricing_window_closed: explicit error, details refreshed, no resend',
        () async {
      final repo = _Repo()
        ..sendResult = const Left(ServerFailure(
            message: 'closed', errorCode: 'pricing_window_closed'));
      final c = _container(repo);
      c.listen(quickRequestsControllerProvider, (_, __) {});
      c.listen(quickRequestDetailsControllerProvider(151), (_, __) {});
      final p = await _readyPricing(c);
      final detailsBefore = repo.detailsCalls;
      expect(await p.sendOffer(), isNull);
      await pumpEventQueue();
      final s = c.read(quickRequestPricingControllerProvider(151));
      expect(s.sendError, isNot('closed'), reason: 'localized pricing-closed message');
      expect(repo.sendCalls, 1);
      expect(repo.detailsCalls, greaterThan(detailsBefore));
    });

    test('timeout + offer found in details = sent, without a second POST',
        () async {
      final repo = _Repo()
        ..sendResult = const Left(ServerFailure(message: 'timeout', statusCode: 408))
        ..details = const QuickRequestModel(
          id: 151,
          status: 'collecting_offers',
          myOffer: QuickRequestOfferModel(
              id: 79, status: 'pending', specialist: SpecialistModel(id: 335)),
        );
      final c = _container(repo);
      c.listen(quickRequestsControllerProvider, (_, __) {});
      final p = await _readyPricing(c);
      expect(await p.sendOffer(), '');
      expect(repo.sendCalls, 1);
      expect(c.read(quickRequestPricingControllerProvider(151)).isSent, isTrue);
    });

    test('timeout + no offer in details = error, still one POST', () async {
      final repo = _Repo()
        ..sendResult = const Left(ServerFailure(message: 'timeout', statusCode: 408));
      final c = _container(repo);
      c.listen(quickRequestsControllerProvider, (_, __) {});
      final p = await _readyPricing(c);
      expect(await p.sendOffer(), isNull);
      expect(c.read(quickRequestPricingControllerProvider(151)).sendError, 'timeout');
      expect(repo.sendCalls, 1);
    });
  });

  group('12 accept', () {
    test('a failed accept is not retried and the queue is reloaded', () async {
      final repo = _Repo();
      final c = _container(repo);
      c.listen(quickRequestsControllerProvider, (_, __) {});
      await c.read(quickRequestsControllerProvider.notifier)
          .loadRequests(forceRefresh: true);
      final listBefore = repo.listCalls;
      final result =
          await c.read(quickRequestsControllerProvider.notifier).acceptRequest(151);
      await pumpEventQueue();
      expect(result, isNull);
      expect(repo.acceptCalls, 1);
      expect(repo.listCalls, greaterThan(listBefore));
    });
  });
}
