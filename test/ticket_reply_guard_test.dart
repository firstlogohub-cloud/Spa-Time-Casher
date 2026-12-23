// The cashier's ticket conversation and list, against spatime-backend
// (read 2026-11-25):
// * get_order_details' ticket_id is the booking's first ticket of ANY
//   source; send_comment would store the cashier's text in a customer's
//   ticket as the customer's own words. hasTicket (880 yes / 890 no) tells
//   whether the booking has the cashier's own ticket.
// * get_my_ticket_cashier and create_new_ticket sit behind api.jwt, which
//   answers a cashier token with 401 token_not_for_user.
import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/my_ticket_response_model/my_ticket_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/ticket_comments_response_model/ticket_comments_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/domain/usecases/get_my_ticketing_usecase.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/domain/usecases/get_ticket_comments_usecase.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/domain/usecases/send_comment_usecase.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/controllers/my_ticketing_controller.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/providers/my_ticketing_providers.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/providers/ticket_ownership_provider.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/screens/ticket_conversation_screen.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

const _ticketId = 971;
const _orderId = 1271;
const _cashierId = 852;

class _FakeHive extends Fake implements HiveService {
  @override
  int? readCashierIdAsInt() => _cashierId;
}

class _Comments extends Fake implements GetTicketCommentsUseCase {
  @override
  Future<Either<Failure, TicketCommentsResponseModel>> call(
          int ticketId) async =>
      right(
        const TicketCommentsResponseModel(
          comments: [
            MessageData(
              sender: 'Sara',
              content: 'The specialist was late.',
              commentDate: '2026-11-24 10:00:00',
            ),
          ],
        ),
      );
}

class _Send extends Fake implements SendCommentUseCase {
  Either<Failure, void> reply = right(null);
  final sent = <(int, int, String)>[];

  @override
  Future<Either<Failure, void>> call({
    required int userId,
    required int ticketId,
    required String content,
  }) async {
    sent.add((userId, ticketId, content));
    await Future<void>.delayed(const Duration(milliseconds: 10));
    return reply;
  }
}

class _List extends Fake implements GetMyTicketingUseCase {
  _List(this.reply);
  final Either<Failure, MyTicketResponseModel> reply;

  @override
  Future<Either<Failure, MyTicketResponseModel>> call(int userId) async =>
      reply;
}

String _t(String key, String lang) =>
    CodegenLoader.mapLocales[lang]![key] as String;

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  group('sending a reply', () {
    late _Send send;
    late ProviderContainer container;

    setUp(() {
      send = _Send();
      container = ProviderContainer(
        overrides: [
          hiveServiceProvider.overrideWithValue(_FakeHive()),
          sendCommentUseCaseProvider.overrideWithValue(send),
          getMyTicketingUseCaseProvider.overrideWithValue(
            _List(right(const MyTicketResponseModel())),
          ),
        ],
      );
      container.listen(myTicketingControllerProvider, (_, __) {});
    });
    tearDown(() => container.dispose());

    MyTicketingController ctrl() =>
        container.read(myTicketingControllerProvider.notifier);

    test('sent: the reply stays, with the cashier id and the ticket id',
        () async {
      expect(await ctrl().sendComment('On my way', _ticketId, 'You'), isTrue);
      expect(send.sent, [(_cashierId, _ticketId, 'On my way')]);
      final comments = container.read(myTicketingControllerProvider).comments;
      expect(comments.single?.content, 'On my way');
      expect(comments.single?.sender, 'You');
    });

    test('failed: the reply is taken off the list again', () async {
      send.reply = left(const ServerFailure(message: 'down'));
      expect(await ctrl().sendComment('On my way', _ticketId, 'You'), isFalse);
      final state = container.read(myTicketingControllerProvider);
      expect(state.comments, isEmpty);
      expect(state.sendCommentStatus, NetworkState.error);
    });

    test('a second send while one is in flight is ignored', () async {
      final first = ctrl().sendComment('one', _ticketId, 'You');
      expect(await ctrl().sendComment('two', _ticketId, 'You'), isFalse);
      expect(await first, isTrue);
      expect(send.sent, hasLength(1));
    });
  });

  group('the backend refuses the cashier token (401 token_not_for_user)', () {
    test('My Tickets says the server does not allow it yet', () async {
      final container = ProviderContainer(
        overrides: [
          hiveServiceProvider.overrideWithValue(_FakeHive()),
          getMyTicketingUseCaseProvider.overrideWithValue(
            _List(
              left(
                ForbiddenFailure(
                  message: 'contact the center administrator',
                  errorCode: 'token_not_for_user',
                ),
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);
      container.listen(myTicketingControllerProvider, (_, __) {});
      await container
          .read(myTicketingControllerProvider.notifier)
          .getMyTicket();
      final state = container.read(myTicketingControllerProvider);
      expect(state.myTicketStatus, NetworkState.error);
      expect(state.errorMessage, LocaleKeys.cashier_tickets_unavailable.tr());
    });
  });

  group('conversation screen', () {
    late _Send send;

    setUp(() => send = _Send());

    Future<void> pump(
      WidgetTester tester, {
      int? orderId,
      bool? owns,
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
              hiveServiceProvider.overrideWithValue(_FakeHive()),
              getTicketCommentsUseCaseProvider.overrideWithValue(_Comments()),
              sendCommentUseCaseProvider.overrideWithValue(send),
              getMyTicketingUseCaseProvider.overrideWithValue(
                _List(right(const MyTicketResponseModel())),
              ),
              if (orderId != null)
                cashierOwnsBookingTicketProvider(
                  orderId,
                ).overrideWith((ref) async => owns),
            ],
            child: ScreenUtilInit(
              designSize: const Size(414, 896),
              builder: (context, _) => MaterialApp(
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                home: TicketConversationScreen(
                  ticketId: _ticketId,
                  orderId: orderId,
                ),
              ),
            ),
          ),
        ),
      );
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    for (final lang in const ['ar', 'en']) {
      testWidgets(
          'from a booking whose ticket is not the cashier\'s ($lang): '
          'read-only', (tester) async {
        await pump(tester, orderId: _orderId, owns: false, lang: lang);
        expect(tester.takeException(), isNull);
        expect(find.text('The specialist was late.'), findsOneWidget);
        expect(find.byKey(const ValueKey('ticket-reply-send')), findsNothing);
        expect(
          find.text(_t(LocaleKeys.ticket_reply_not_yours, lang)),
          findsOneWidget,
        );
      });
    }

    testWidgets('from a booking with the cashier\'s own ticket: reply box',
        (tester) async {
      await pump(tester, orderId: _orderId, owns: true);
      expect(find.byKey(const ValueKey('ticket-reply-send')), findsOneWidget);
      expect(
          find.byKey(const ValueKey('ticket-reply-not-yours')), findsNothing);
    });

    testWidgets('hasTicket unknown (failed): the reply box stays', (
      tester,
    ) async {
      await pump(tester, orderId: _orderId, owns: null);
      expect(find.byKey(const ValueKey('ticket-reply-send')), findsOneWidget);
    });

    testWidgets('from My Tickets (no booking): reply box', (tester) async {
      await pump(tester);
      expect(find.byKey(const ValueKey('ticket-reply-send')), findsOneWidget);
    });

    testWidgets('a failed reply: the text stays and an error shows', (
      tester,
    ) async {
      send.reply = left(const ServerFailure(message: 'down'));
      await pump(tester, lang: 'en');
      await tester.enterText(find.byType(TextFormField), 'On my way');
      await tester.tap(find.byKey(const ValueKey('ticket-reply-send')));
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(send.sent, hasLength(1));
      expect(
          find.text(_t(LocaleKeys.ticket_reply_failed, 'en')), findsOneWidget);
      // Typed text kept; the failed reply is not in the list.
      final field = tester.widget<TextFormField>(find.byType(TextFormField));
      expect(field.controller!.text, 'On my way');
      expect(find.text('On my way'), findsOneWidget);
    });
  });
}
