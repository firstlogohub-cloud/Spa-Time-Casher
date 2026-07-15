import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/error/failure.dart';
import '../../data/models/home_data_model.dart';
import '../repositories/home_repository.dart';

@lazySingleton
class GetHomeDataUseCase {
  final HomeRepository _repository;

  GetHomeDataUseCase(this._repository);

  Future<Either<Failure, HomeDataModel>> call(int centerId) => _repository.getHomeData(centerId);
}
