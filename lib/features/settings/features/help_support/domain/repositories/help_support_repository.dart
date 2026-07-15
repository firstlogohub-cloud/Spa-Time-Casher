import 'package:dartz/dartz.dart';
import '../../../../../../core/network/error/failure.dart';
import '../../../../../../core/models/success_message_model/success_message_model.dart';

abstract class HelpSupportRepository {
  Future<Either<Failure, SuccessMessageModel>> deleteAccount(int cashierId);
}
