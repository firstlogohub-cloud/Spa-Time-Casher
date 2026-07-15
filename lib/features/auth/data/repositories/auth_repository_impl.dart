import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/auth/auth_session_notifier.dart';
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
    try {
      final userModel = await _remoteDataSource.login(
        username: username,
        password: password,
      );

      // Persist token securely upon successful login
      if (userModel.token != null) {
        await _secureStorage.writeToken(userModel.token!);
      }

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
      return Left(mapExceptionToFailure(e));
    }
  }
}
