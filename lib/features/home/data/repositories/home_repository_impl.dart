import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';

import '../../../../core/network/error/failure.dart';
import '../../../../core/service/hive_service.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_datasource.dart';
import '../models/home_data_model.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource _remoteDataSource;
  final HiveService _hiveService;
  HomeRepositoryImpl(this._remoteDataSource, this._hiveService);

  @override
  Future<Either<Failure, HomeDataModel>> getHomeData(int centerId) async {
    try {
      final data = await _remoteDataSource.getHomeData(centerId);
      return Right(data);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, SuccessMessageModel>> setOfflineCenter(int centerId) async {
    try {
      final data = await _remoteDataSource.setOfflineCenter(centerId);
      if (data.code != null) {
        await _hiveService.writeCenterStatus(data.code.toString());
      }
      return Right(data);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, SuccessMessageModel>> setOnlineCenter(int centerId) async {
    try {
      final data = await _remoteDataSource.setOnlineCenter(centerId);
      if (data.code != null) {
        await _hiveService.writeCenterStatus(data.code.toString());
      }
      return Right(data);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }
}
