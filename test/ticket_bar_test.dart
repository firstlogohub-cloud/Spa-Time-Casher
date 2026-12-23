// The booking screens' ticket bar ("تذاكري"). spatime-backend (read
// 2026-11-25):
// * CashierAPIController::getOrderDetails (cashier.jwt) returns `ticket_id`
//   and `reason` of the booking's first ticket, from any source; it has no
//   `is_ticket`, so a ticket id is what says a ticket exists.
// * get_ticket_comment?ticket_id= (cashier.jwt) answers code 636 with the
//   messages; the server checks that the ticket's booking is the cashier's
//   center's.
// An existing ticket always opens, whatever the booking status; only
// without one does the status decide whether a cancellation ticket may be
// opened (not for 2 rejected or 6 cancelled).
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/providers/ticket_ownership_provider.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';
import 'package:spatime_cashier/core/network/base_response.dart';
import 'package:spatime_cashier/core/widget/ticket_widget.dart';
import 'package:spatime_cashier/features/bookings/data/models/book_details_response_model/booking_details_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/ticket_comments_response_model/ticket_comments_response_model.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

/// get_order_details as the backend builds it: the order row, then one row
/// per service.
Map<String, dynamic> _orderDetails({required int status, int? ticketId}) => {
      'today_order': [
        {
          'number': 1271,
          'order_type': 'c',
          'status': status,
          'date': '2026-11-24',
          'client': 'Sara',
          'mobile_no': '0500000000',
          'lng': '24.71',
          'lat': '46.67',
          'payment_method': 'cash',
          'total': '345.00',
          'ticket_id': ticketId,
          'reason': ticketId == null
              ? null
              : {'ar': 'لدي ظرف مفاجئ', 'en': 'I Have Sudden Condition'},
        },
        {
          'services': {
            'id': 1,
            'name': {'ar': 'مساج', 'en': 'Massage'}
          },
          'start_time': '15:30:00',
          'end_time': '16:15:00',
        },
      ],
      'code': 812,
    };

TodayOrder _firstOrder(Map<String, dynamic> json) =>
    BookingDetailsResponseModel.fromJson(json).todayOrder!.first!;

/// Where the tap went: the conversation (with its extra) or the form.
final _visits = <String>[];

Future<void> _pumpBar(
  WidgetTester tester,
  TodayOrder order, {
  Locale locale = const Locale('ar'),
}) async {
  _visits.clear();
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(
          body: Align(
            alignment: Alignment.bottomCenter,
            // As the booking screens build it.
            child: TicketWidget(
              orderStatus: order.status ?? 0,
              ticketId: order.ticketId,
              orderId: order.number,
            ),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.ticketConversation,
        builder: (_, state) {
          final args = state.extra as TicketConversationArgs;
          _visits.add('conversation:${args.ticketId} order:${args.orderId}');
          return const Scaffold(body: Text('conversation'));
        },
      ),
      GoRoute(
        path: AppRoutes.ticketReason,
        builder: (context, state) {
          _visits.add('reason');
          return const Scaffold(body: Text('reason'));
        },
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'unused-codegen-loader',
      assetLoader: const CodegenLoader(),
      startLocale: locale,
      saveLocale: false,
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (context, _) => Builder(
          builder: (context) => MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tapBar(WidgetTester tester) async {
  await tester.tap(find.byKey(const ValueKey('ticket-bar')));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  group('ticket bar decision', () {
    test('an existing ticket opens, whatever the booking status', () {
      for (final status in [1, 2, 3, 4, 5, 6, 7, 0]) {
        expect(
          ticketBarAction(ticketId: 971, orderStatus: status),
          TicketBarAction.openTicket,
          reason: 'status $status',
        );
      }
    });

    test('no ticket: rejected (2) and cancelled (6) cannot open one', () {
      for (final status in [2, 6]) {
        expect(
          ticketBarAction(ticketId: null, orderStatus: status),
          TicketBarAction.cannotCreate,
        );
      }
      expect(
        ticketBarAction(ticketId: null, orderStatus: 3),
        TicketBarAction.createTicket,
      );
      // 0 is not a ticket id.
      expect(
        ticketBarAction(ticketId: 0, orderStatus: 6),
        TicketBarAction.cannotCreate,
      );
    });
  });

  group('booking screens', () {
    for (final (name, status) in [
      ('cancelled', 6),
      ('rejected', 2),
      ('accepted', 3),
    ]) {
      testWidgets(
          '$name booking with ticket 971: opens its conversation by '
          'ticket id, no new ticket, no alert', (tester) async {
        final order = _firstOrder(_orderDetails(status: status, ticketId: 971));
        expect(order.ticketId, 971);
        await _pumpBar(tester, order);
        await _tapBar(tester);
        expect(_visits, ['conversation:971 order:1271']);
        expect(find.text('conversation'), findsOneWidget);
        expect(find.text(LocaleKeys.cannot_open_ticket.tr()), findsNothing);
      });
    }

    for (final locale in const [Locale('ar'), Locale('en')]) {
      testWidgets(
          'cancelled booking without a ticket '
          '(${locale.languageCode}): the alert, nothing opened', (
        tester,
      ) async {
        await _pumpBar(
          tester,
          _firstOrder(_orderDetails(status: 6)),
          locale: locale,
        );
        await _tapBar(tester);
        expect(_visits, isEmpty);
        expect(find.text(LocaleKeys.cannot_open_ticket.tr()), findsOneWidget);
      });
    }

    testWidgets('rejected booking without a ticket: the alert', (tester) async {
      await _pumpBar(tester, _firstOrder(_orderDetails(status: 2)));
      await _tapBar(tester);
      expect(_visits, isEmpty);
      expect(find.text(LocaleKeys.cannot_open_ticket.tr()), findsOneWidget);
    });

    testWidgets(
        'accepted booking without a ticket: the cancellation ticket '
        'form', (tester) async {
      await _pumpBar(tester, _firstOrder(_orderDetails(status: 3)));
      await _tapBar(tester);
      expect(_visits, ['reason']);
      expect(find.text(LocaleKeys.cannot_open_ticket.tr()), findsNothing);
    });
  });

  test('get_ticket_comment (code 636, messages in `message`) parses', () {
    final response = BaseResponse<TicketCommentsResponseModel>.fromJson({
      'message': [
        {
          'title': 'لدي ظرف مفاجئ',
          'sender': 'Sara',
          'receiver': 'Spa Time',
          'content': 'لدي ظرف مفاجئ',
          'comment_date': '2026-11-24 10:00:00',
        },
      ],
      'code': 636,
    }, TicketCommentsResponseModel.fromJson);
    final comments = response.dataOrThrow.comments!;
    expect(comments, hasLength(1));
    expect(comments.first?.sender, 'Sara');
  });
}
