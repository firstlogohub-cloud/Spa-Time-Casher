import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';

import '../../../../../../core/network/error/failure.dart';

import '../repositories/employees_repository.dart';

@lazySingleton
class SetOnlineOfflineEmployeeUseCase {
  final EmployeesRepository _employeesRepository;

  SetOnlineOfflineEmployeeUseCase(this._employeesRepository);

  Future<Either<Failure, SuccessMessageModel>> call(int employeeId,int status) => _employeesRepository.setOnlineOfflineCenter(employeeId,status);
}
