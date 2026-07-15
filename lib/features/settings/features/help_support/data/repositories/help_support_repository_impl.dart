import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../../../core/network/error/failure.dart';
import '../../../../../../core/models/success_message_model/success_message_model.dart';
import '../../domain/repositories/help_support_repository.dart';
import '../datasources/help_support_remote_datasource.dart';

@LazySingleton(as: HelpSupportRepository)
class HelpSupportRepositoryImpl implements HelpSupportRepository {
  final HelpSupportRemoteDatasource _remoteDatasource;

  HelpSupportRepositoryImpl(this._remoteDatasource);

  @override
  Future<Either<Failure, SuccessMessageModel>> deleteAccount(int cashierId) async {
    try {
      final response = await _remoteDatasource.deleteAccount(cashierId);
      return Right(response);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }
}
