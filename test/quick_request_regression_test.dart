import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/core/constants/api_endpoints.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/network/api_client.dart';
import 'package:spatime_cashier/core/network/base_response.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/utils/json_num.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/datasources/quick_requests_remote_datasource.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_accept_response_model/quick_accept_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_reject_response_model/quick_reject_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_request_details_response_model/quick_request_details_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_send_offer_response_model/quick_send_offer_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_specialists_response_model/quick_specialists_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/repositories/quick_requests_repository_impl.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/domain/repositories/quick_requests_repository.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/domain/usecases/quick_requests_usecases.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/features/quick_request_pricing/presentation/controllers/quick_request_pricing_controller.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/controllers/quick_requests_controller.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/providers/quick_requests_providers.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/utils/quick_request_formatter.dart';

class _CannedApi implements ApiClient {
  final bodies = <String, Map<String, dynamic>>{};
  final calls = <String>[];

  @override
  Future<BaseResponse<T>> request<T>({
    required String url,
    required String method,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(Map<String, dynamic> json)? fromJsonT,
  }) async {
    calls.add('$method $url');
    final body = bodies['$method $url'];
    if (body == null) throw StateError('no canned body for $method $url');
    return BaseResponse<T>.fromJson(Map<String, dynamic>.from(body), fromJsonT);
  }

  @override
  Future<void> retryPendingRequests() async {}
}

Map<String, dynamic> _time(String v) => {
      'date': v.split(' ').first,
      'time': v.split(' ').last,
      'datetime': v,
    };

Map<String, dynamic> _stringyRequest({String status = 'collecting_offers'}) => {
      'id': '151',
      'status': status,
      'service_at': 'h',
      'duration': '60',
      'category': {
        'id': '1',
        'name': {'en': 'Massage', 'ar': 'مساج'},
      },
      'window_start': _time('2026-11-02 09:00'),
      'window_end': _time('2026-11-02 12:00'),
      'seconds_left': '600',
      'offers_count': '1',
      'distance_km': '3.2',
      'can_price': false,
      'my_offer': {
        'id': '79',
        'price': '250',
        'commission_rate': '10',
        'commission': '25.00',
        'net': '225',
        'specialist': {
          'id': '335',
          'name': {'en': 'Khaled'},
          'rating': '4.8',
          'rating_count': '37',
        },
        'starts_at': _time('2026-11-02 10:30'),
        'status': 'sent',
      },
    };

class _FakeHive extends Fake implements HiveService {
  @override
  int? readCashierIdAsInt() => 329;
  @override
  String? readCashierId() => '329';
}

class _Repo implements QuickRequestsRepository {
  int listCalls = 0;
  int detailsCalls = 0;
  int acceptCalls = 0;
  Either<Failure, QuickAcceptResponseModel> acceptResult =
      const Right(QuickAcceptResponseModel(message: 'ok'));
  Either<Failure, QuickRequestDetailsResponseModel> detailsResult =
      const Right(QuickRequestDetailsResponseModel());

  @override
  Future<Either<Failure, QuickRequestsResponseModel>> getQuickRequests(
      int cashierId) async {
    listCalls++;
    return const Right(QuickRequestsResponseModel(
      data: QuickRequestsDataModel(requests: [
        QuickRequestModel(id: 151, status: 'collecting_offers'),
      ]),
    ));
  }

  @override
  Future<Either<Failure, QuickRequestDetailsResponseModel>> getQuickRequestDetails(
      int requestId, int cashierId) async {
    detailsCalls++;
    return detailsResult;
  }

  @override
  Future<Either<Failure, QuickSpecialistsResponseModel>> getQuickRequestSpecialists(
          int requestId, int cashierId) async =>
      const Right(QuickSpecialistsResponseModel(
        data: QuickSpecialistsDataModel(specialists: [
          QuickSpecialistModel(id: 335, slots: ['2026-11-02 10:30']),
        ]),
      ));

  @override
  Future<Either<Failure, QuickSendOfferResponseModel>> sendOffer({
    required int requestId,
    required int cashierId,
    required num price,
    required int employeeId,
    required String startsAt,
  }) async =>
      const Right(QuickSendOfferResponseModel(message: 'sent'));

  @override
  Future<Either<Failure, QuickAcceptResponseModel>> acceptRequest(
      int requestId, int cashierId) async {
    acceptCalls++;
    return acceptResult;
  }

  @override
  Future<Either<Failure, QuickRejectResponseModel>> rejectRequest(
          int requestId, int cashierId, {String? reason}) async =>
      const Right(QuickRejectResponseModel(message: 'rejected'));

  @override
  Future<Either<Failure, String>> withdrawOffer(int requestId, int cashierId) =>
      throw UnimplementedError();

  @override
  Future<Either<Failure, String>> ignoreRequest(int requestId, int cashierId) =>
      throw UnimplementedError();
}

void main() {
  group('json_num', () {
    test('ints', () {
      expect(parseFlexibleInt(79), 79);
      expect(parseFlexibleInt(79.0), 79);
      expect(parseFlexibleInt('79'), 79);
      expect(parseFlexibleInt(' 1266 '), 1266);
      expect(parseFlexibleInt('1266.0'), 1266);
      for (final bad in [null, '', 'abc', 79.5, true, <String, dynamic>{}, 'NaN']) {
        expect(parseFlexibleInt(bad), isNull, reason: '$bad');
      }
    });

    test('doubles', () {
      expect(parseFlexibleDouble(250), 250.0);
      expect(parseFlexibleDouble(32.61), 32.61);
      expect(parseFlexibleDouble('32.61'), 32.61);
      expect(parseFlexibleDouble('250'), 250.0);
      for (final bad in [null, '', 'x', false, [], 'Infinity', 'NaN']) {
        expect(parseFlexibleDouble(bad), isNull, reason: '$bad');
      }
    });
  });

  group('numeric strings through the real datasource', () {
    late _CannedApi api;
    late QuickRequestsRemoteDatasourceImpl ds;

    setUp(() {
      api = _CannedApi();
      ds = QuickRequestsRemoteDatasourceImpl(api);
    });

    test('06 list', () async {
      api.bodies['GET ${ApiEndpoints.quickRequests}'] = {
        'status': true,
        'data': {'requests': [_stringyRequest()]},
      };
      final r = (await ds.getQuickRequests(329)).data!.requests!.single!;
      expect(r.id, 151);
      expect(r.duration, 60);
      expect(r.secondsLeft, 600);
      expect(r.offersCount, 1);
      expect(r.distanceKm, 3.2);
      expect(r.category?.id, 1);
      expect(r.myOffer?.id, 79);
      expect(r.myOffer?.price, 250.0);
      expect(r.myOffer?.commission, 25.0);
      expect(r.myOffer?.net, 225.0);
      expect(r.myOffer?.specialist?.id, 335);
      expect(r.myOffer?.specialist?.rating, 4.8);
      expect(r.myOffer?.specialist?.ratingCount, 37);
    });

    test('06 list: one malformed row does not drop the others', () async {
      api.bodies['GET ${ApiEndpoints.quickRequests}'] = {
        'status': true,
        'data': {
          'requests': [
            _stringyRequest(),
            'not an object',
            {'id': 152, 'window_start': 'not an object', 'status': 'x'},
            null,
            {'id': 153, 'status': 'collecting_offers', 'price': 'n/a'},
          ],
        },
      };
      final rows = (await ds.getQuickRequests(329)).data!.requests!;
      expect(rows.map((r) => r!.id), [151, 153]);
    });

    test('07 details', () async {
      api.bodies['GET ${ApiEndpoints.quickRequestDetails(151)}'] = {
        'status': true,
        'data': {
          ..._stringyRequest(),
          'customer': {'name': 'Fatima'},
          'map': {'lat': '24.7136', 'lng': '46.6753'},
          'rivals_count': '2',
        },
      };
      final r = (await ds.getQuickRequestDetails(151, 329)).data!;
      expect(r.id, 151);
      expect(r.map?.lat, 24.7136);
      expect(r.map?.lng, 46.6753);
      expect(r.rivalsCount, 2);
      expect(r.myOffer?.price, 250.0);
    });

    test('08 specialists', () async {
      api.bodies['GET ${ApiEndpoints.quickRequestSpecialists(151)}'] = {
        'status': true,
        'data': {
          'specialists': [
            {
              'id': '335',
              'name': {'en': 'Khaled'},
              'slots': ['2026-11-02 10:30'],
            },
            {'id': 336, 'name': {'en': 'Busy'}, 'slots': []},
          ],
        },
      };
      final s = (await ds.getQuickRequestSpecialists(151, 329)).data!.specialists!;
      expect(s.map((x) => x!.id), [335, 336]);
      expect(s.first!.slots, ['2026-11-02 10:30']);
    });

    test('12 accept: string order_id and string pricing', () async {
      api.bodies['POST ${ApiEndpoints.quickRequestAccept(151)}'] = {
        'status': true,
        'message': 'تم تأكيد الحجز.',
        'data': {
          'request': {
            ..._stringyRequest(status: 'confirmed'),
            'selected_offer': _stringyRequest()['my_offer'],
            'pricing': {
              'price': '250',
              'vat_rate': '15',
              'vat_value': '32.61',
              'total': '250.00',
              'currency': 'SAR',
            },
          },
          'order_id': '1266',
        },
      };
      final r = await ds.acceptRequest(151, 329);
      expect(r.data?.orderId, 1266);
      expect(r.data?.request?.status, 'confirmed');
      expect(r.data?.request?.selectedOffer?.id, 79);
      expect(r.data?.request?.pricing?.total, 250.0);
      expect(r.data?.request?.pricing?.vatValue, 32.61);
    });

    test('12 accept: integer order_id', () async {
      api.bodies['POST ${ApiEndpoints.quickRequestAccept(151)}'] = {
        'status': true,
        'data': {
          'request': {'id': 151, 'status': 'confirmed'},
          'order_id': 1266,
        },
      };
      expect((await ds.acceptRequest(151, 329)).data?.orderId, 1266);
    });

    test('12 accept: a malformed request keeps the order_id', () async {
      api.bodies['POST ${ApiEndpoints.quickRequestAccept(151)}'] = {
        'status': true,
        'data': {'request': 'broken', 'order_id': '1266'},
      };
      final r = await ds.acceptRequest(151, 329);
      expect(r.data?.orderId, 1266);
      expect(r.data?.request, isNull);
    });

    test('12 accept: status:false with data is a failure', () async {
      api.bodies['POST ${ApiEndpoints.quickRequestAccept(151)}'] = {
        'status': false,
        'message': 'Request is confirmed',
        'data': {'order_id': 1266},
      };
      await expectLater(ds.acceptRequest(151, 329), throwsA(anything));
    });
  });

  group('accept needs confirmed evidence (B11)', () {
    late _Repo repo;
    late ProviderContainer container;

    setUp(() {
      repo = _Repo();
      container = ProviderContainer(overrides: [
        hiveServiceProvider.overrideWithValue(_FakeHive()),
        getQuickRequestsUseCaseProvider.overrideWithValue(GetQuickRequestsUseCase(repo)),
        getQuickRequestDetailsUseCaseProvider
            .overrideWithValue(GetQuickRequestDetailsUseCase(repo)),
        acceptQuickRequestUseCaseProvider.overrideWithValue(AcceptQuickRequestUseCase(repo)),
        rejectQuickRequestUseCaseProvider.overrideWithValue(RejectQuickRequestUseCase(repo)),
        getQuickRequestSpecialistsUseCaseProvider
            .overrideWithValue(GetQuickRequestSpecialistsUseCase(repo)),
        sendQuickOfferUseCaseProvider.overrideWithValue(SendQuickOfferUseCase(repo)),
      ]);
      container.listen(quickRequestsControllerProvider, (_, __) {});
    });
    tearDown(() => container.dispose());

    QuickRequestsController ctrl() =>
        container.read(quickRequestsControllerProvider.notifier);

    test('confirmed in the accept response: success, no extra call', () async {
      repo.acceptResult = const Right(QuickAcceptResponseModel(
        message: 'ok',
        data: QuickAcceptDataModel(
          request: QuickRequestModel(id: 151, status: 'confirmed'),
          orderId: 1266,
        ),
      ));
      final r = await ctrl().acceptRequest(151);
      expect(r?.data?.orderId, 1266);
      expect(repo.detailsCalls, 0);
    });

    test('missing data, details say confirmed: success with the details '
        'order_id', () async {
      repo.detailsResult = const Right(QuickRequestDetailsResponseModel(
        data: QuickRequestModel(id: 151, status: 'confirmed', orderId: 1266),
      ));
      final r = await ctrl().acceptRequest(151);
      expect(repo.detailsCalls, 1);
      expect(r?.data?.request?.status, 'confirmed');
      expect(r?.data?.orderId, 1266);
    });

    test('missing data, details still awaiting: NOT shown as accepted',
        () async {
      repo.detailsResult = const Right(QuickRequestDetailsResponseModel(
        data: QuickRequestModel(id: 151, status: 'awaiting_confirmation'),
      ));
      final r = await ctrl().acceptRequest(151);
      expect(r, isNull);
      expect(container.read(quickRequestsControllerProvider).actionError,
          isNotNull);
      expect(repo.acceptCalls, 1, reason: 'accept is never re-sent');
    });

    test('missing data and the details call fails: NOT accepted', () async {
      repo.detailsResult = Left(ServerFailure(message: 'offline'));
      expect(await ctrl().acceptRequest(151), isNull);
      expect(container.read(quickRequestsControllerProvider).actionError,
          isNotNull);
    });

    test('accept says awaiting but carries an order_id: still verified',
        () async {
      repo.acceptResult = const Right(QuickAcceptResponseModel(
        data: QuickAcceptDataModel(
          request: QuickRequestModel(id: 151, status: 'awaiting_confirmation'),
          orderId: 1266,
        ),
      ));
      repo.detailsResult = const Right(QuickRequestDetailsResponseModel(
        data: QuickRequestModel(id: 151, status: 'confirmed'),
      ));
      final r = await ctrl().acceptRequest(151);
      expect(repo.detailsCalls, 1);
      expect(r?.data?.orderId, 1266, reason: 'accept order_id is kept');
    });

    test('details for another request id is not evidence', () async {
      repo.detailsResult = const Right(QuickRequestDetailsResponseModel(
        data: QuickRequestModel(id: 999, status: 'confirmed'),
      ));
      expect(await ctrl().acceptRequest(151), isNull);
    });
  });

  group('withdrawn offer allows repricing (B13)', () {
    const withdrawn = QuickRequestOfferModel(id: 79, status: 'withdrawn');
    test('collecting_offers + withdrawn my_offer, no can_price', () {
      const r = QuickRequestModel(status: 'collecting_offers', myOffer: withdrawn);
      expect(QuickRequestFormatter.isOfferSent(r), isFalse);
      expect(QuickRequestFormatter.canPrice(r), isTrue);
    });
    test('withdrawn + can_price true', () {
      const r = QuickRequestModel(
          status: 'collecting_offers', myOffer: withdrawn, canPrice: true);
      expect(QuickRequestFormatter.canPrice(r), isTrue);
    });
    test('withdrawn + explicit can_price false is still respected', () {
      const r = QuickRequestModel(
          status: 'collecting_offers', myOffer: withdrawn, canPrice: false);
      expect(QuickRequestFormatter.canPrice(r), isFalse);
    });
    test('an active offer still blocks repricing', () {
      const r = QuickRequestModel(
        status: 'collecting_offers',
        myOffer: QuickRequestOfferModel(id: 79, status: 'sent'),
        canPrice: true,
      );
      expect(QuickRequestFormatter.canPrice(r), isFalse);
    });
  });

  test('B14: the request list reloads after an offer is sent', () async {
    final repo = _Repo();
    final container = ProviderContainer(overrides: [
      hiveServiceProvider.overrideWithValue(_FakeHive()),
      getQuickRequestsUseCaseProvider.overrideWithValue(GetQuickRequestsUseCase(repo)),
      getQuickRequestSpecialistsUseCaseProvider
          .overrideWithValue(GetQuickRequestSpecialistsUseCase(repo)),
      sendQuickOfferUseCaseProvider.overrideWithValue(SendQuickOfferUseCase(repo)),
    ]);
    addTearDown(container.dispose);
    container.listen(quickRequestsControllerProvider, (_, __) {});
    await container
        .read(quickRequestsControllerProvider.notifier)
        .loadRequests(forceRefresh: true);
    final before = repo.listCalls;

    final pricing = quickRequestPricingControllerProvider(151);
    container.listen(pricing, (_, __) {});
    await pumpEventQueue();
    final notifier = container.read(pricing.notifier)
      ..onPriceChanged('250')
      ..selectSlot(335, '2026-11-02 10:30');
    expect(await notifier.sendOffer(), 'sent');
    await pumpEventQueue();
    expect(repo.listCalls, greaterThan(before),
        reason: 'the queue already loaded must still be refreshed');
  });
}
