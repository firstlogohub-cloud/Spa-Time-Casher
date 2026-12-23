import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spatime_cashier/core/auth/auth_session_notifier.dart';
import 'package:spatime_cashier/core/network/error/app_exception.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/core/service/secure_storage_service.dart';
import 'package:spatime_cashier/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:spatime_cashier/features/auth/data/model/login_response_model.dart';
import 'package:spatime_cashier/features/auth/data/repositories/auth_repository_impl.dart';

class _FakeHive extends Fake implements HiveService {
  final values = <String, String>{};

  @override
  Future<void> writeCashierId(String value) async => values['cashierId'] = value;
  @override
  String? readCashierId() => values['cashierId'];
  @override
  int? readCashierIdAsInt() => int.tryParse(values['cashierId'] ?? '');
  @override
  Future<void> deleteCashierId() async => values.remove('cashierId');

  @override
  Future<void> writeCenterId(String value) async => values['centerId'] = value;
  @override
  String? readCenterId() => values['centerId'];
  @override
  int? readCenterIdAsInt() => int.tryParse(values['centerId'] ?? '');
  @override
  Future<void> deleteCenterId() async => values.remove('centerId');
}

class _FakeSecureStorage extends Fake implements SecureStorageService {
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

class _MockRemote extends Mock implements AuthRemoteDataSource {}

void main() {
  late _FakeHive hive;
  late _FakeSecureStorage storage;
  late _MockRemote remote;
  late AuthSessionNotifier session;
  late AuthRepositoryImpl repo;

  setUp(() {
    hive = _FakeHive();
    storage = _FakeSecureStorage();
    remote = _MockRemote();
    session = AuthSessionNotifier(storage, hive);
    repo = AuthRepositoryImpl(remote, storage, hive, session);
  });

  void respond(LoginResponseModel model) {
    when(() => remote.login(
          username: any(named: 'username'),
          password: any(named: 'password'),
        )).thenAnswer((_) async => model);
  }

  void fail() {
    when(() => remote.login(
          username: any(named: 'username'),
          password: any(named: 'password'),
        )).thenThrow(ServerException(message: 'invalid', statusCode: 400));
  }

  Future<bool> login() async =>
      (await repo.login(username: 'u', password: 'p')).isRight();

  const cashierA = LoginResponseModel(
    token: 'jwt-A',
    center: [CenterData(id: 99)],
    cashier: [CashierData(id: 329)],
  );

  Future<void> loginAsA() async {
    respond(cashierA);
    expect(await login(), isTrue);
  }

  test('cashier A logs in: token and both ids are stored', () async {
    await loginAsA();
    expect(storage.token, 'jwt-A');
    expect(hive.readCashierIdAsInt(), 329);
    expect(hive.readCenterIdAsInt(), 99);
  });

  test('cashier A logs out: token and both ids are cleared', () async {
    await loginAsA();
    await session.signOut();
    expect(storage.token, isNull);
    expect(hive.readCashierId(), isNull);
    expect(hive.readCenterId(), isNull);
  });

  test('cashier B logs in without ids after A logged out: none of A\'s ids '
      'are reused', () async {
    await loginAsA();
    await session.signOut();

    respond(const LoginResponseModel(token: 'jwt-B'));
    expect(await login(), isTrue);

    expect(storage.token, 'jwt-B');
    expect(hive.readCashierIdAsInt(), isNull);
    expect(hive.readCenterIdAsInt(), isNull);
  });

  test('cashier B logs in without ids and A never logged out: A\'s ids are '
      'still not reused', () async {
    await loginAsA();

    respond(const LoginResponseModel(token: 'jwt-B'));
    expect(await login(), isTrue);

    expect(hive.readCashierId(), isNull);
    expect(hive.readCenterId(), isNull);
  });

  test('cashier B with only a center keeps B\'s center, not A\'s cashier',
      () async {
    await loginAsA();

    respond(const LoginResponseModel(
      token: 'jwt-B',
      center: [CenterData(id: 7)],
    ));
    expect(await login(), isTrue);

    expect(hive.readCenterIdAsInt(), 7);
    expect(hive.readCashierId(), isNull);
  });

  test('a rejected login leaves the previous session exactly as it was',
      () async {
    await loginAsA();
    final token = storage.token;
    final ids = (hive.readCashierId(), hive.readCenterId());
    fail();

    expect(await login(), isFalse);
    expect(storage.token, token);
    expect((hive.readCashierId(), hive.readCenterId()), ids);
  });

  test('a login response without a token writes none of its ids',
      () async {
    await loginAsA();
    final token = storage.token;
    final ids = (hive.readCashierId(), hive.readCenterId());
    respond(const LoginResponseModel(
      token: null,
      center: [CenterData(id: 7)],
      cashier: [CashierData(id: 3)],
    ));

    expect(await login(), isFalse);
    expect(storage.token, token);
    expect((hive.readCashierId(), hive.readCenterId()), ids);
  });
}
