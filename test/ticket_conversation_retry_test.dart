// Regression test: the ticket conversation error state must render its message
// and retry on tap. It used to call the load method during build and pass the
// resulting Future as the retry callback.
import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/widget/custom_error_view.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/ticket_comments_response_model/ticket_comments_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/domain/usecases/get_ticket_comments_usecase.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/providers/my_ticketing_providers.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/screens/ticket_conversation_screen.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

const _ticketId = 77;

class _FakeHive extends Fake implements HiveService {
  @override
  int? readCashierIdAsInt() => null;
}

class _FakeCommentsUseCase extends Fake implements GetTicketCommentsUseCase {
  _FakeCommentsUseCase(this.results);

  final List<Either<Failure, TicketCommentsResponseModel>> results;
  final calls = <int>[];

  @override
  Future<Either<Failure, TicketCommentsResponseModel>> call(int ticketId) async {
    calls.add(ticketId);
    return results[calls.length - 1];
  }
}

Future<void> _pump(
  WidgetTester tester,
  Locale locale,
  GetTicketCommentsUseCase useCase,
) async {
  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'unused-codegen-loader',
      assetLoader: const CodegenLoader(),
      startLocale: locale,
      saveLocale: false,
      child: ProviderScope(
        overrides: [
          hiveServiceProvider.overrideWithValue(_FakeHive()),
          getTicketCommentsUseCaseProvider.overrideWithValue(useCase),
        ],
        child: ScreenUtilInit(
          designSize: const Size(414, 896),
          builder: (context, _) => MaterialApp(
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: const TicketConversationScreen(ticketId: _ticketId),
          ),
        ),
      ),
    ),
  );
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  for (final locale in const [Locale('en'), Locale('ar')]) {
    testWidgets('a failed load shows the error once and retries only on tap '
        '(${locale.languageCode})', (tester) async {
      final useCase = _FakeCommentsUseCase([
        left(const ServerFailure(message: 'comments failed')),
        right(const TicketCommentsResponseModel(comments: [])),
      ]);

      await _pump(tester, locale, useCase);

      expect(tester.takeException(), isNull);
      expect(find.byType(CustomErrorView), findsOneWidget);
      expect(find.text('comments failed'), findsOneWidget);
      expect(useCase.calls, [_ticketId], reason: 'build must not reload');

      final retry = CodegenLoader.mapLocales[locale.languageCode]![
          LocaleKeys.try_again] as String;
      await tester.tap(find.text(retry));
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      expect(tester.takeException(), isNull);
      expect(useCase.calls, [_ticketId, _ticketId]);
      expect(find.byType(CustomErrorView), findsNothing);
    });
  }
}
