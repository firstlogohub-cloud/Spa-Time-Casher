import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';
import '../../../../core/network/error/failure.dart';

import '../repositories/home_repository.dart';

@lazySingleton
class SetOnlineCenterUseCase {
  final HomeRepository _repository;

  SetOnlineCenterUseCase(this._repository);

  Future<Either<Failure, SuccessMessageModel>> call(int centerId) => _repository.setOnlineCenter(centerId);
}
