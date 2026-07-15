import 'package:dartz/dartz.dart';

import '../../../../core/models/success_message_model/success_message_model.dart';
import '../../../../core/network/error/failure.dart';
import '../../data/models/home_data_model.dart';

abstract class HomeRepository {
  Future<Either<Failure, HomeDataModel>> getHomeData(int centerId);
  Future<Either<Failure,SuccessMessageModel>> setOnlineCenter(int centerId);
  Future<Either<Failure,SuccessMessageModel>> setOfflineCenter(int centerId);
}
