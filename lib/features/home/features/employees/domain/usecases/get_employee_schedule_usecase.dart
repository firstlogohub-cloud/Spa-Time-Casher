import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/employee_shifts_response_model/employee_shifts_response_model.dart';

import '../../../../../../core/network/error/failure.dart';

import '../../data/models/employee_schedule_response_model/employee_schedule_response_model.dart';
import '../repositories/employees_repository.dart';

@lazySingleton
class GetEmployeeScheduleUseCase {
  final EmployeesRepository _employeesRepository;

  GetEmployeeScheduleUseCase(this._employeesRepository);

  Future<Either<Failure, EmployeeScheduleResponseModel>> call(int employeeId) => _employeesRepository.getEmployeeSchedule(employeeId);
}
