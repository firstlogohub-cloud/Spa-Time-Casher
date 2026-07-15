import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/models/success_message_model/success_message_model.dart';
import '../../../../core/network/error/failure.dart';
import '../repositories/home_repository.dart';

@lazySingleton
class SetOfflineCenterUseCase {
  final HomeRepository _repository;

  SetOfflineCenterUseCase(this._repository);

  Future<Either<Failure, SuccessMessageModel>> call(int centerId) => _repository.setOfflineCenter(centerId);
}
