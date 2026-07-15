import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/set_employee_schedule_response_model/set_employee_schedule_response_model.dart';

import '../../../../../../core/network/error/failure.dart';
import '../repositories/employees_repository.dart';

@lazySingleton
class SetEmployeeScheduleUseCase {
  final EmployeesRepository _employeesRepository;

  SetEmployeeScheduleUseCase(this._employeesRepository);

  Future<Either<Failure, SetEmployeeScheduleResponseModel>> call({
    required int centerId,
    required int employeeId,
    required int shiftId,
    required String schedule,
  }) {
    return _employeesRepository.setEmployeeSchedule(
      centerId: centerId,
      employeeId: employeeId,
      shiftId: shiftId,
      schedule: schedule,
    );
  }
}
