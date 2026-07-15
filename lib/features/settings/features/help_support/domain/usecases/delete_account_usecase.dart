import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../../../core/network/error/failure.dart';
import '../../../../../../core/models/success_message_model/success_message_model.dart';
import '../repositories/help_support_repository.dart';

@lazySingleton
class DeleteAccountUseCase {
  final HelpSupportRepository _repository;

  DeleteAccountUseCase(this._repository);

  Future<Either<Failure, SuccessMessageModel>> call(int cashierId) {
    return _repository.deleteAccount(cashierId);
  }
}
