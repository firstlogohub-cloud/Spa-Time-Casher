// Request counts and object disposal, measured in the test environment. These
// are counts, not frame times.
// ignore_for_file: depend_on_referenced_packages
import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/core/navigation/controller/navigation_controller.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/data/models/quick_requests_response_model/quick_requests_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/domain/usecases/quick_requests_usecases.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/controllers/quick_requests_controller.dart';
import 'package:spatime_cashier/features/bookings/features/quick_requests/presentation/providers/quick_requests_providers.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/ticket_comments_response_model/ticket_comments_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/controllers/my_ticketing_controller.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/widgets/conversation_content.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';

class _Hive extends Fake implements HiveService {
  @override
  int? readCashierIdAsInt() => 7;
}

class _Requests extends Fake implements GetQuickRequestsUseCase {
  var calls = 0;
  var running = 0;
  var mostRunning = 0;
  var delay = Duration.zero;
  var status = 'pending';

  @override
  Future<Either<Failure, QuickRequestsResponseModel>> call(int cashierId) async {
    calls++;
    running++;
    if (running > mostRunning) mostRunning = running;
    final answer = status;
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    running--;
    return Right(
      QuickRequestsResponseModel(
        data: QuickRequestsDataModel(
          requests: [QuickRequestModel(status: answer)],
        ),
      ),
    );
  }
}

class _Tickets extends MyTicketingController {
  @override
  MyTicketingState build() => const MyTicketingState(
    comments: [MessageData(sender: 'center')],
  );
}

void _steps(WidgetTester tester, List<AppLifecycleState> states) {
  for (final state in states) {
    tester.binding.handleAppLifecycleStateChanged(state);
  }
}

const _toBackground = [
  AppLifecycleState.inactive,
  AppLifecycleState.hidden,
  AppLifecycleState.paused,
];
const _toForeground = [
  AppLifecycleState.hidden,
  AppLifecycleState.inactive,
  AppLifecycleState.resumed,
];


/// The queue is on screen: the Bookings bottom tab is the active one.
class _OnBookingsTab extends NavigationController {
  @override
  NavigationState build() =>
      const NavigationState(activeTab: NavigationTab.bookings);
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  group('quick request polling', () {
    late _Requests requests;

    Future<ProviderContainer> start(WidgetTester tester) async {
      requests = _Requests();
      final container = ProviderContainer(
        overrides: [
          hiveServiceProvider.overrideWithValue(_Hive()),
          getQuickRequestsUseCaseProvider.overrideWithValue(requests),
          navigationControllerProvider.overrideWith(_OnBookingsTab.new),
        ],
      );
      addTearDown(
        () => tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        ),
      );
      container.listen(quickRequestsControllerProvider, (_, __) {});
      await tester.pump();
      return container;
    }

    testWidgets('keeps polling every 10 seconds in the foreground while the '
        'queue is shown', (
      tester,
    ) async {
      final container = await start(tester);
      final first = requests.calls;
      await tester.pump(const Duration(seconds: 60));
      debugPrint('MEASURE foreground polls per minute: ${requests.calls - first}');
      expect(requests.calls - first, 6);
      // The poll timer must be gone before the test ends.
      container.dispose();
    });

    testWidgets('makes no requests in the background', (tester) async {
      final container = await start(tester);
      _steps(tester, _toBackground);
      await tester.pump();
      final first = requests.calls;

      await tester.pump(const Duration(seconds: 60));

      debugPrint('MEASURE background polls per minute: ${requests.calls - first}');
      expect(requests.calls - first, 0);
      // The poll timer must be gone before the test ends.
      container.dispose();
    });

    testWidgets('fetches at once on return, then polls again', (tester) async {
      final container = await start(tester);
      _steps(tester, _toBackground);
      await tester.pump(const Duration(seconds: 60));
      final first = requests.calls;

      _steps(tester, _toForeground);
      await tester.pump();
      expect(requests.calls - first, 1);

      await tester.pump(const Duration(seconds: 20));
      expect(requests.calls - first, 3);
      // The poll timer must be gone before the test ends.
      container.dispose();
    });

    testWidgets('a notification shade does not interrupt polling', (
      tester,
    ) async {
      final container = await start(tester);
      final first = requests.calls;
      _steps(tester, const [
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]);
      await tester.pump(const Duration(seconds: 20));
      expect(requests.calls - first, 2);
      // The poll timer must be gone before the test ends.
      container.dispose();
    });

    testWidgets('slow answers do not pile up', (tester) async {
      final container = await start(tester);
      requests.delay = const Duration(seconds: 12);
      await tester.pump(const Duration(seconds: 60));
      debugPrint('MEASURE polls running at once: ${requests.mostRunning}');
      expect(requests.mostRunning, 1);
      await tester.pump(const Duration(seconds: 13));
      expect(container.read(quickRequestsControllerProvider).requests, isNotEmpty);
      container.read(quickRequestsControllerProvider.notifier).stopPolling();
      await tester.pump(const Duration(seconds: 13));
      // The poll timer must be gone before the test ends.
      container.dispose();
    });

    testWidgets('unchanged answers notify nobody; a change does', (
      tester,
    ) async {
      final container = await start(tester);
      await tester.pump();
      var updates = 0;
      container.listen(quickRequestsControllerProvider, (_, __) => updates++);

      await tester.pump(const Duration(seconds: 60));
      debugPrint('MEASURE list updates per minute, nothing new: $updates');
      expect(updates, 0);

      requests.status = 'accepted';
      await tester.pump(QuickRequestsController.visibleInterval);
      expect(updates, 1);
      expect(
        container.read(quickRequestsControllerProvider).requests.single.status,
        'accepted',
      );
      // The poll timer must be gone before the test ends.
      container.dispose();
    });

    testWidgets('stopping polling by hand is not undone by a return', (
      tester,
    ) async {
      final container = await start(tester);
      container.read(quickRequestsControllerProvider.notifier).stopPolling();
      final first = requests.calls;
      _steps(tester, _toBackground);
      _steps(tester, _toForeground);
      await tester.pump(const Duration(seconds: 10));
      expect(requests.calls - first, 0);
      // The poll timer must be gone before the test ends.
      container.dispose();
    });
  });

  group('ticket reply box', () {
    Future<void> pump(WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            myTicketingControllerProvider.overrideWith(_Tickets.new),
          ],
          child: EasyLocalization(
            supportedLocales: const [Locale('en'), Locale('ar')],
            path: 'unused-codegen-loader',
            startLocale: const Locale('en'),
            saveLocale: false,
            assetLoader: const CodegenLoader(),
            child: ScreenUtilInit(
              designSize: const Size(375, 812),
              builder: (context, _) => MaterialApp(
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                home: const Scaffold(body: ConversationContent(1)),
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }

    testWidgets('a rebuild keeps the typed text', (tester) async {
      await pump(tester);
      await tester.enterText(find.byType(TextFormField), 'hello');
      tester.element(find.byType(ConversationContent)).markNeedsBuild();
      await tester.pump();
      expect(find.text('hello'), findsOneWidget);
    });

    testWidgets('rebuilds create no extra controllers, and leaving disposes', (
      tester,
    ) async {
      var created = 0;
      var disposed = 0;
      void listener(ObjectEvent event) {
        if (event.object is! TextEditingController) return;
        if (event is ObjectCreated) created++;
        if (event is ObjectDisposed) disposed++;
      }

      FlutterMemoryAllocations.instance.addListener(listener);
      addTearDown(
        () => FlutterMemoryAllocations.instance.removeListener(listener),
      );
      await pump(tester);
      for (var i = 0; i < 10; i++) {
        tester.element(find.byType(ConversationContent)).markNeedsBuild();
        await tester.pump();
      }
      final whileOpen = created;
      await tester.pumpWidget(const SizedBox());
      await tester.pump();

      debugPrint(
        'MEASURE reply box controllers: created=$whileOpen '
        'not disposed=${created - disposed}',
      );
      expect(whileOpen, 1);
      expect(created - disposed, 0);
    });
  });
}
