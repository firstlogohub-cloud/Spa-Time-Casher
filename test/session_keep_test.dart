// The cashier stays signed in until they log out. When the backend confirms
// the token is no longer accepted, the app asks them to log in again but
// deletes nothing.
// ignore_for_file: depend_on_referenced_packages
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/app/router/app_router.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/network/network_state_manager.dart';
import 'package:spatime_cashier/core/network/widgets/network_status_wrapper.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';
import 'package:spatime_cashier/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:spatime_cashier/features/auth/data/model/login_response_model.dart';
import 'package:spatime_cashier/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';

class _Storage extends Fake implements SecureStorageService {
  String? token;
  @override
  Future<void> writeToken(String value) async => token = value;
  @override
  Future<String?> readToken() async => token;
  @override
  Future<void> deleteToken() async => token = null;
  @override
  Future<void> clearAll() async => token = null;
}

class _Hive extends Fake implements HiveService {
  final values = <String, String>{};
  @override
  Future<void> writeCenterId(String value) async => values['centerId'] = value;
  @override
  Future<void> writeCashierId(String value) async =>
      values['cashierId'] = value;
  @override
  Future<void> deleteCashierId() async => values.remove('cashierId');
  @override
  Future<void> deleteCenterId() async => values.remove('centerId');
}

class _Remote implements AuthRemoteDataSource {
  Object? failure;
  @override
  Future<LoginResponseModel> login({
    required String username,
    required String password,
  }) async {
    final error = failure;
    if (error != null) throw error;
    return const LoginResponseModel(
      token: 'new-token',
      center: [CenterData(id: 99)],
      cashier: [CashierData(id: 329)],
    );
  }
}

void main() {
  late _Storage storage;
  late _Hive hive;
  late AuthSessionNotifier session;

  setUp(() {
    storage = _Storage()..token = 'old-token';
    hive = _Hive()
      ..values['cashierId'] = '329'
      ..values['centerId'] = '99';
    session = AuthSessionNotifier(storage, hive);
  });

  group('the expired flag', () {
    test('a rejection marks the session expired and deletes nothing', () async {
      var notified = 0;
      session.addListener(() => notified++);

      session.markSessionExpired();
      session.markSessionExpired();

      expect(session.sessionExpired, isTrue);
      expect(notified, 1);
      expect(storage.token, 'old-token');
      expect(hive.values, hasLength(2));
      expect(await session.hasValidSession(), isTrue);
    });

    test('a new login clears it', () async {
      session.markSessionExpired();
      await session.onLoginSuccess();
      expect(session.sessionExpired, isFalse);
    });

    test('a manual log out clears it and the session', () async {
      session.markSessionExpired();
      await session.signOut();
      expect(session.sessionExpired, isFalse);
      expect(storage.token, isNull);
      expect(hive.values, isEmpty);
    });
  });

  group('router', () {
    String? redirect(String location, {bool signedIn = true, bool expired = false}) =>
        AppRouter.resolveRedirect(
          location: location,
          isAuthenticated: signedIn,
          sessionExpired: expired,
        );

    test('a signed-in cashier is kept away from login', () {
      expect(redirect(AppRoutes.login), AppRoutes.home);
    });

    test('an expired session may open login to sign in again', () {
      expect(redirect(AppRoutes.login, expired: true), isNull);
    });

    test('an expired session goes to login, with no message', () {
      expect(redirect(AppRoutes.home, expired: true), AppRoutes.login);
      expect(redirect(AppRoutes.bookingDetails, expired: true), AppRoutes.login);
    });

    test('without a session every screen goes to login', () {
      expect(redirect(AppRoutes.home, signedIn: false), AppRoutes.login);
    });
  });

  group('signing in again', () {
    test('a network failure keeps the old session', () async {
      final remote = _Remote()
        ..failure = DioException(
          requestOptions: RequestOptions(path: '/login_cashier'),
          type: DioExceptionType.connectionError,
        );
      session.markSessionExpired();

      final result = await AuthRepositoryImpl(remote, storage, hive, session)
          .login(username: 'x', password: 'y');

      expect(result.isLeft(), isTrue);
      expect(storage.token, 'old-token');
      expect(hive.values, {'cashierId': '329', 'centerId': '99'});
    });

    test('success replaces the token and clears the expired flag', () async {
      session.markSessionExpired();

      final result = await AuthRepositoryImpl(_Remote(), storage, hive, session)
          .login(username: 'x', password: 'y');

      expect(result.isRight(), isTrue);
      expect(storage.token, 'new-token');
      expect(session.sessionExpired, isFalse);
    });
  });

  group('the session banner', () {
    setUpAll(() async {
      SharedPreferences.setMockInitialValues({});
      await EasyLocalization.ensureInitialized();
    });

    Future<void> pump(WidgetTester tester, NetworkUIStatus status, String code) =>
        tester.pumpWidget(
          ProviderScope(
            overrides: [
              networkStateProvider.overrideWith(
                (ref) => NetworkStateNotifier()..state = status,
              ),
            ],
            child: EasyLocalization(
              supportedLocales: const [Locale('en'), Locale('ar')],
              path: 'unused-codegen-loader',
              startLocale: Locale(code),
              saveLocale: false,
              assetLoader: const CodegenLoader(),
              child: Builder(
                builder: (context) => MaterialApp(
                  locale: context.locale,
                  supportedLocales: context.supportedLocales,
                  localizationsDelegates: context.localizationDelegates,
                  home: const NetworkStatusWrapper(child: SizedBox()),
                ),
              ),
            ),
          ),
        ).then((_) => tester.pump(const Duration(milliseconds: 100)));

    for (final code in const ['en', 'ar']) {
      testWidgets('an expired session shows no message ($code)', (
        tester,
      ) async {
        await pump(tester, NetworkUIStatus.authRequired, code);
        for (final text in const [
          'Your session has expired. Please log in again.',
          'انتهت جلستك. يرجى تسجيل الدخول مرة أخرى.',
          'Session expired, please login again',
        ]) {
          expect(find.textContaining(text), findsNothing);
        }
        expect(find.byType(TextButton), findsNothing);
        expect(find.byType(SnackBar), findsNothing);
      });
    }

    testWidgets('a lost connection still shows its banner', (tester) async {
      await pump(tester, NetworkUIStatus.connectionLost, 'en');
      expect(find.text('try_again'.tr()), findsOneWidget);
    });

    testWidgets('a stable connection shows no banner', (tester) async {
      await pump(tester, NetworkUIStatus.stable, 'en');
      expect(find.byType(TextButton), findsNothing);
    });
  });
}
