import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/auth/auth_session_notifier.dart';
import '../../../../core/auth/bearer_token.dart';
import '../../../../core/localization/l10n.dart';
import '../../../../core/network/error/app_exception.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/service/secure_storage_service.dart';
import '../../../../core/service/hive_service.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../model/login_response_model.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final SecureStorageService _secureStorage;
  final HiveService _hiveService;
  final AuthSessionNotifier _authSession;

  AuthRepositoryImpl(
    this._remoteDataSource,
    this._secureStorage,
    this._hiveService,
    this._authSession,
  );

  @override
  Future<Either<Failure, LoginResponseModel>> login({
    required String username,
    required String password,
  }) async {
    // The stored session is replaced only once a new token has arrived. A
    // failed attempt (wrong password, no network) leaves it as it was.
    var replacing = false;
    try {
      final userModel = await _remoteDataSource.login(
        username: username,
        password: password,
      );

      final token = normalizeBearerToken(userModel.token);
      if (token == null || token.isEmpty) {
        return Left(
          mapExceptionToFailure(ServerException(message: L10n.loginError)),
        );
      }
      replacing = true;
      await _authSession.clearSessionIds();
      await _secureStorage.writeToken(token);

      final centerId = userModel.center?.whereType<CenterData>().firstOrNull?.id;
      if (centerId != null) {
        await _hiveService.writeCenterId(centerId.toString());
      }

      final cashierId = userModel.cashier?.whereType<CashierData>().firstOrNull?.id;
      if (cashierId != null) {
        await _hiveService.writeCashierId(cashierId.toString());
      }

      await _authSession.onLoginSuccess();

      return Right(userModel);
    } catch (e) {
      if (replacing) await _dropStoredSession();
      return Left(mapExceptionToFailure(e));
    }
  }

  Future<void> _dropStoredSession() async {
    try {
      await _secureStorage.deleteToken();
    } catch (_) {
    }
    await _authSession.clearSessionIds();
  }
}
