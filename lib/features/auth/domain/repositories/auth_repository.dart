import 'package:dartz/dartz.dart';
import '../../../../core/network/error/failure.dart';
import '../../data/model/login_response_model.dart';

abstract class AuthRepository {
  Future<Either<Failure, LoginResponseModel>> login({
    required String username,
    required String password,
  });
}
