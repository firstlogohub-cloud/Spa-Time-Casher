// The cashier's in-app notifications against spatime-backend
// NotificationAPIController (read 2026-11-25), with bodies as the live
// server sent them for test cashier 851 (center 278) on 2026-11-25:
//   GET  emp/notifications?per_page&page  {notifications, unread_count, meta}
//   GET  emp/notifications/unread-count   {unread_count}
//   POST emp/notifications/read {ids} | {} {updated, unread_count}
import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/core/constants/api_endpoints.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/network/api_client.dart';
import 'package:spatime_cashier/core/network/base_response.dart';
import 'package:spatime_cashier/core/network/error/app_exception.dart';
import 'package:spatime_cashier/features/notifications/data/cashier_notification.dart';
import 'package:spatime_cashier/features/notifications/presentation/cashier_notifications_controller.dart';
import 'package:spatime_cashier/features/notifications/presentation/cashier_notifications_screen.dart';
import 'package:spatime_cashier/features/notifications/presentation/notifications_bell.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

Map<String, dynamic> _row(
  String id,
  Map<String, dynamic> data, {
  String? readAt,
  String createdAt = '2026-11-25T14:11:27.000000Z',
}) =>
    {
      'id': id,
      'type': r'App\Notifications\end_user\orderStatusNotification',
      'notifiable_type': r'App\Models\Employee',
      'notifiable_id': 851,
      'data': data,
      'read_at': readAt,
      'created_at': createdAt,
      'updated_at': createdAt,
    };

final _canceled = _row('d0620e35-d9aa-4a64-a38c-69fd2cc55a03', {
  'order_id': 1292,
  'message_key': 'order_status',
  'message_ar': 'تم إلغاء الطلب رقم #1292',
  'order_status': 3,
  'message_en': 'Order #1292 has been canceled by the user',
  'type': 'order_canceled',
});

final _newOrder = _row(
  'cc2395e5-9009-4f9e-acda-7f786ac1b289',
  {
    'order_id': 1292,
    'message_key': 'order_status',
    'message_ar': 'حجز جديد رقم #1292',
    'order_status': '1',
    'message_en': 'New Order #1292',
    'type': 'new_order',
  },
  readAt: '2026-11-25T14:20:00.000000Z',
  createdAt: '2026-11-25T14:10:40.000000Z',
);

final _quickRequest = _row('5b0c1e0a-0000-4000-8000-000000000001', {
  'type': 'quick_request_new',
  'message_key': 'quick_request',
  'quick_request_id': 88,
  'expires_at': '2026-11-25T14:30:00Z',
  'message_ar': 'طلب سريع جديد',
  'message_en': 'New quick request',
});

Map<String, dynamic> _page(
  List<Map<String, dynamic>> rows, {
  int page = 1,
  int lastPage = 1,
  int unread = 17,
}) =>
    {
      'notifications': rows,
      'unread_count': unread,
      'meta': {
        'current_page': page,
        'last_page': lastPage,
        'per_page': 20,
        'total': rows.length,
      },
    };

typedef _Call = ({
  String url,
  String method,
  dynamic data,
  Map<String, dynamic>? query,
});

/// Answers like DioApiClient: the body goes through BaseResponse.fromJson.
class _FakeApi implements ApiClient {
  _FakeApi(this.answer);

  FutureOr<Map<String, dynamic>> Function(_Call call) answer;
  final calls = <_Call>[];

  @override
  Future<BaseResponse<T>> request<T>({
    required String url,
    required String method,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(Map<String, dynamic> json)? fromJsonT,
  }) async {
    final call = (url: url, method: method, data: data, query: queryParameters);
    calls.add(call);
    final json = await answer(call);
    return BaseResponse<T>.fromJson(json, fromJsonT);
  }

  @override
  Future<void> retryPendingRequests() async {}

  List<_Call> to(String url) => calls.where((c) => c.url == url).toList();
}

String _t(String key, String lang) =>
    CodegenLoader.mapLocales[lang]![key] as String;

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  group('parsing the live replies', () {
    test('a page: rows, unread, meta, text in each language', () {
      final page = CashierNotificationsPage.fromJson(
        _page([_canceled, _newOrder, _quickRequest], page: 1, lastPage: 3),
      );
      expect(page.items, hasLength(3));
      expect(page.unreadCount, 17);
      expect(page.page, 1);
      expect(page.lastPage, 3);

      final canceled = page.items[0];
      expect(canceled.isUnread, isTrue);
      expect(canceled.type, 'order_canceled');
      expect(canceled.orderId, 1292);
      expect(canceled.text('ar'), 'تم إلغاء الطلب رقم #1292');
      expect(canceled.text('en'), 'Order #1292 has been canceled by the user');
      expect(canceled.title('en'), isNull);

      expect(page.items[1].isUnread, isFalse);
      expect(page.items[2].orderId, isNull);
      expect(page.items[2].type, 'quick_request_new');
    });

    test(
        'other senders: message/body/title fallbacks; rows without an id '
        'are skipped', () {
      final page = CashierNotificationsPage.fromJson({
        'notifications': [
          _row('a', {
            'type': 'admin-fcm',
            'title': 'Maintenance',
            'message': 'Tonight 2am',
            'body': 'Tonight 2am',
          }),
          _row('b', {
            'title': {'ar': 'عرض', 'en': 'Offer'},
          }),
          _row('c', {'message_en': 'Only English'}),
          _row('d', {}),
          {
            'data': {'message': 'no id'}
          },
        ],
        'unread_count': '4',
      });
      expect(page.items.map((n) => n.id), ['a', 'b', 'c', 'd']);
      expect(page.unreadCount, 4);
      expect(page.lastPage, isNull);
      expect(page.items[0].text('ar'), 'Tonight 2am');
      expect(page.items[0].title('ar'), 'Maintenance');
      expect(page.items[1].text('ar'), 'عرض');
      expect(page.items[1].text('en'), 'Offer');
      expect(page.items[1].title('en'), isNull);
      expect(page.items[2].text('ar'), 'Only English');
      expect(page.items[3].text('en'), isNull);
    });

    test('unread_count replies', () {
      expect(unreadCountOf({'unread_count': 17}), 17);
      expect(unreadCountOf({'updated': 1, 'unread_count': 0}), 0);
      expect(unreadCountOf({}), isNull);
    });
  });

  group('controller', () {
    late _FakeApi api;
    late ProviderContainer container;

    ProviderContainer make() {
      final c = ProviderContainer(
        overrides: [apiClientProvider.overrideWithValue(api)],
      );
      c.listen(cashierNotificationsControllerProvider, (_, __) {});
      c.listen(cashierUnreadNotificationsProvider, (_, __) {});
      return c;
    }

    CashierNotificationsController ctrl() =>
        container.read(cashierNotificationsControllerProvider.notifier);
    CashierNotificationsState state() =>
        container.read(cashierNotificationsControllerProvider);
    int? count() => container.read(cashierUnreadNotificationsProvider);

    tearDown(() => container.dispose());

    test('loads page 1 (per_page 20) and takes its unread count', () async {
      api = _FakeApi((_) => _page([_canceled, _newOrder]));
      container = make();
      await ctrl().load();
      expect(state().status, NetworkState.success);
      expect(state().items, hasLength(2));
      expect(count(), 17);
      final call = api.calls.single;
      expect(call.url, ApiEndpoints.notifications);
      expect(call.method, 'GET');
      expect(call.query, {'per_page': 20, 'page': 1});
    });

    test('a failed first load is an error with a message', () async {
      api = _FakeApi((_) => throw InternalServerException());
      container = make();
      await ctrl().load();
      expect(state().status, NetworkState.error);
      expect(state().error, isNotEmpty);
    });

    test(
        'load more appends the next page, skips rows already shown, and '
        'stops at the last page', () async {
      api = _FakeApi(
        (call) => call.query!['page'] == 1
            ? _page([_canceled], lastPage: 2)
            : _page([_canceled, _quickRequest], page: 2, lastPage: 2),
      );
      container = make();
      await ctrl().load();
      expect(state().hasMore, isTrue);
      await ctrl().loadMore();
      expect(state().items.map((n) => n.id), [
        _canceled['id'],
        _quickRequest['id'],
      ]);
      expect(state().hasMore, isFalse);
      await ctrl().loadMore();
      expect(api.calls, hasLength(2));
    });

    test('mark one read: read at once, then the server count', () async {
      api = _FakeApi(
        (call) => call.method == 'POST'
            ? {'updated': 1, 'unread_count': 16}
            : _page([_canceled]),
      );
      container = make();
      await ctrl().load();
      final error = await ctrl().markRead(state().items.single);
      expect(error, isNull);
      expect(state().items.single.isUnread, isFalse);
      expect(count(), 16);
      final post = api.to(ApiEndpoints.notificationsRead).single;
      expect(post.data, {
        'ids': [_canceled['id']],
      });
    });

    test('mark one read refused: unread again, count checked again', () async {
      var counted = 0;
      api = _FakeApi((call) {
        if (call.url == ApiEndpoints.notificationsRead) {
          throw InternalServerException();
        }
        if (call.url == ApiEndpoints.notificationsUnreadCount) {
          counted++;
          return {'unread_count': 17};
        }
        return _page([_canceled]);
      });
      container = make();
      await ctrl().load();
      final pending = ctrl().markRead(state().items.single);
      expect(state().items.single.isUnread, isFalse, reason: 'optimistic');
      expect(count(), 16);
      expect(await pending, isNotNull);
      expect(state().items.single.isUnread, isTrue);
      await Future<void>.delayed(Duration.zero);
      expect(counted, 1);
      expect(count(), 17);
    });

    test('an already read notification sends nothing', () async {
      api = _FakeApi((_) => _page([_newOrder]));
      container = make();
      await ctrl().load();
      expect(await ctrl().markRead(state().items.single), isNull);
      expect(api.to(ApiEndpoints.notificationsRead), isEmpty);
    });

    test('mark all read: an empty body; refused → rolled back', () async {
      var refuse = false;
      api = _FakeApi((call) {
        if (call.method == 'POST') {
          if (refuse) throw InternalServerException();
          return {'updated': 17, 'unread_count': 0};
        }
        return _page([_canceled, _quickRequest, _newOrder]);
      });
      container = make();
      await ctrl().load();

      refuse = true;
      expect(await ctrl().markAllRead(), isNotNull);
      expect(state().items.where((n) => n.isUnread), hasLength(2));
      expect(state().markingAll, isFalse);

      refuse = false;
      expect(await ctrl().markAllRead(), isNull);
      expect(state().hasUnread, isFalse);
      expect(count(), 0);
      expect(api.to(ApiEndpoints.notificationsRead).last.data, isEmpty);
    });
  });

  group('screen and bell', () {
    late _FakeApi api;
    late List<Map<String, dynamic>> opened;

    Future<void> pump(
      WidgetTester tester,
      Widget child, {
      String lang = 'ar',
    }) async {
      await tester.pumpWidget(
        EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('ar')],
          path: 'unused-codegen-loader',
          assetLoader: const CodegenLoader(),
          startLocale: Locale(lang),
          saveLocale: false,
          child: ProviderScope(
            overrides: [
              apiClientProvider.overrideWithValue(api),
              notificationTargetOpenerProvider.overrideWithValue(
                (data) async => opened.add(data),
              ),
            ],
            child: ScreenUtilInit(
              designSize: const Size(414, 896),
              builder: (context, _) => MaterialApp(
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                home: Scaffold(body: child),
              ),
            ),
          ),
        ),
      );
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    setUp(() {
      opened = [];
      api = _FakeApi((call) {
        if (call.url == ApiEndpoints.notificationsUnreadCount) {
          return {'unread_count': 17};
        }
        if (call.url == ApiEndpoints.notificationsRead) {
          return {'updated': 1, 'unread_count': 16};
        }
        return _page([_canceled, _newOrder, _quickRequest]);
      });
    });

    for (final lang in const ['ar', 'en']) {
      testWidgets('the list ($lang): texts, unread marks, no errors',
          (tester) async {
        await pump(tester, const CashierNotificationsScreen(), lang: lang);
        expect(tester.takeException(), isNull);
        expect(find.text(_t(LocaleKeys.notifications, lang)), findsOneWidget);
        expect(
          find.text(
            lang == 'ar'
                ? 'تم إلغاء الطلب رقم #1292'
                : 'Order #1292 has been canceled by the user',
          ),
          findsOneWidget,
        );
        expect(
          find.text(lang == 'ar' ? 'طلب سريع جديد' : 'New quick request'),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('notification-unread-dot')),
          findsNWidgets(2),
        );
      });
    }

    testWidgets('tapping a booking notification opens it and marks it read',
        (tester) async {
      await pump(tester, const CashierNotificationsScreen());
      await tester.tap(find.byKey(ValueKey('notification-${_canceled['id']}')));
      for (var i = 0; i < 3; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(opened.single['order_id'], 1292);
      expect(api.to(ApiEndpoints.notificationsRead).single.data, {
        'ids': [_canceled['id']],
      });
      expect(
        find.byKey(const ValueKey('notification-unread-dot')),
        findsOneWidget,
      );
    });

    testWidgets('mark all: every row read', (tester) async {
      await pump(tester, const CashierNotificationsScreen(), lang: 'en');
      await tester.tap(find.byKey(const ValueKey('notifications-mark-all')));
      for (var i = 0; i < 3; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(
          find.byKey(const ValueKey('notification-unread-dot')), findsNothing);
      expect(api.to(ApiEndpoints.notificationsRead).single.data, isEmpty);
    });

    testWidgets('empty list: the empty message', (tester) async {
      api.answer = (_) => _page(const [], unread: 0);
      await pump(tester, const CashierNotificationsScreen(), lang: 'en');
      expect(
        find.text(_t(LocaleKeys.notifications_empty, 'en')),
        findsOneWidget,
      );
    });

    testWidgets('the bell shows the unread count and follows pushes',
        (tester) async {
      final pushes = StreamController<Object?>.broadcast();
      addTearDown(pushes.close);
      await pump(tester, NotificationsBell(pushEvents: pushes.stream));
      expect(tester.takeException(), isNull);
      final count = find.byKey(const ValueKey('notifications-bell-count'));
      expect(tester.widget<Text>(count).data, '17');

      api.answer = (_) => {'unread_count': 120};
      pushes.add(null);
      await tester.pump(const Duration(milliseconds: 50));
      expect(tester.widget<Text>(count).data, '99+');

      api.answer = (_) => {'unread_count': 0};
      pushes.add(null);
      await tester.pump(const Duration(milliseconds: 50));
      final badge = tester.widget<Badge>(find.byType(Badge));
      expect(badge.isLabelVisible, isFalse);
    });
  });
}
