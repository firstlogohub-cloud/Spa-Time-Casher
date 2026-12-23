import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/network/error/app_exception.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';
import 'package:spatime_cashier/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:spatime_cashier/features/auth/data/model/login_response_model.dart';
import 'package:spatime_cashier/features/auth/data/repositories/auth_repository_impl.dart';

class _MockRemote extends Mock implements AuthRemoteDataSource {}

class _MockSecureStorage extends Mock implements SecureStorageService {}

class _MockHive extends Mock implements HiveService {}

class _MockSession extends Mock implements AuthSessionNotifier {}

void main() {
  late _MockRemote remote;
  late _MockSecureStorage storage;
  late _MockHive hive;
  late _MockSession session;
  late AuthRepositoryImpl repo;

  setUp(() {
    remote = _MockRemote();
    storage = _MockSecureStorage();
    hive = _MockHive();
    session = _MockSession();
    repo = AuthRepositoryImpl(remote, storage, hive, session);

    when(() => storage.writeToken(any())).thenAnswer((_) async {});
    when(() => storage.deleteToken()).thenAnswer((_) async {});
    when(() => hive.writeCenterId(any())).thenAnswer((_) async {});
    when(() => hive.writeCashierId(any())).thenAnswer((_) async {});
    when(() => session.onLoginSuccess()).thenAnswer((_) async {});
    when(() => session.clearSessionIds()).thenAnswer((_) async {});
  });

  void respond(LoginResponseModel model) {
    when(() => remote.login(
          username: any(named: 'username'),
          password: any(named: 'password'),
        )).thenAnswer((_) async => model);
  }

  Future<bool> login() async =>
      (await repo.login(username: 'cashier-for-test', password: 'x')).isRight();

  const center = [CenterData(id: 99)];
  const cashier = [CashierData(id: 329)];

  test('a response with a token logs in and stores it', () async {
    respond(const LoginResponseModel(
      token: 'jwt-new',
      center: center,
      cashier: cashier,
    ));

    expect(await login(), isTrue);
    verify(() => storage.writeToken('jwt-new')).called(1);
    verify(() => hive.writeCenterId('99')).called(1);
    verify(() => hive.writeCashierId('329')).called(1);
    verify(() => session.onLoginSuccess()).called(1);
    verifyNever(() => storage.deleteToken());
  });

  for (final token in [null, '', '   ']) {
    test('a response with token ${token == null ? 'missing' : '"$token"'} '
        'fails and keeps the old session', () async {
      respond(LoginResponseModel(
        token: token,
        center: center,
        cashier: cashier,
      ));

      expect(await login(), isFalse);
      verifyNever(() => storage.deleteToken());
      verifyNever(() => storage.writeToken(any()));
      verifyNever(() => session.onLoginSuccess());
      verifyNever(() => hive.writeCashierId(any()));
      verifyNever(() => hive.writeCenterId(any()));
    });
  }

  test('a rejected login (server error) keeps the old session', () async {
    when(() => remote.login(
          username: any(named: 'username'),
          password: any(named: 'password'),
        )).thenThrow(ServerException(message: 'invalid', statusCode: 400));

    expect(await login(), isFalse);
    verifyNever(() => storage.deleteToken());
    verifyNever(() => session.onLoginSuccess());
  });

  test('a storage failure while clearing still reports the login failure',
      () async {
    respond(const LoginResponseModel(token: null));
    when(() => storage.deleteToken()).thenThrow(Exception('keychain'));

    expect(await login(), isFalse);
  });
}
