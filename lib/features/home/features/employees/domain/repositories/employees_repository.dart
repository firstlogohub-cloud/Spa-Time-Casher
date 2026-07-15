import 'package:dartz/dartz.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/employee_shifts_response_model/employee_shifts_response_model.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/set_employee_schedule_response_model/set_employee_schedule_response_model.dart';
import '../../../../../../core/models/success_message_model/success_message_model.dart';
import '../../../../../../core/network/error/failure.dart';
import '../../data/models/employee_schedule_response_model/employee_schedule_response_model.dart';

abstract class EmployeesRepository {
   Future<Either<Failure,SuccessMessageModel>> setOnlineOfflineCenter(int employeeId,int status);
   Future<Either<Failure,EmployeeShiftsResponseModel>> getEmployeesShifts(int centerId);
   Future<Either<Failure,SetEmployeeScheduleResponseModel>> setEmployeeSchedule({
      required int centerId,
      required int employeeId,
      required int shiftId,
      required String schedule,
   });
   Future<Either<Failure,EmployeeScheduleResponseModel>> getEmployeeSchedule(int employeeId);
}
