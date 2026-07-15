import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/employee_shifts_response_model/employee_shifts_response_model.dart';

import '../../../../../../core/network/error/failure.dart';

import '../repositories/employees_repository.dart';

@lazySingleton
class GetEmployeeShiftsUseCase {
  final EmployeesRepository _employeesRepository;

  GetEmployeeShiftsUseCase(this._employeesRepository);

  Future<Either<Failure, EmployeeShiftsResponseModel>> call(int centerId) => _employeesRepository.getEmployeesShifts(centerId);
}
