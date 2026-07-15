import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/employee_schedule_response_model/employee_schedule_response_model.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/employee_shifts_response_model/employee_shifts_response_model.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/set_employee_schedule_response_model/set_employee_schedule_response_model.dart';

import '../../domain/repositories/employees_repository.dart';
import '../datasources/employees_remote_datasource.dart';

@LazySingleton(as: EmployeesRepository)
class EmployeesRepositoryImpl implements EmployeesRepository {
  final EmployeesRemoteDatasource _employeesRemoteDatasource;
  EmployeesRepositoryImpl(this._employeesRemoteDatasource);

  @override
  Future<Either<Failure, SuccessMessageModel>> setOnlineOfflineCenter(int employeeId, int status) async{

    try {
      final data = await _employeesRemoteDatasource.setOnlineOfflineEmployee(employeeId,status);
      return Right(data);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, EmployeeShiftsResponseModel>> getEmployeesShifts(int centerId) async{
    try {
      final data = await _employeesRemoteDatasource.fetchEmployeesShifts(centerId);
      return Right(data);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, SetEmployeeScheduleResponseModel>> setEmployeeSchedule({
    required int centerId,
    required int employeeId,
    required int shiftId,
    required String schedule,
  }) async {
    try {
      final data = await _employeesRemoteDatasource.setEmployeeSchedule(
        centerId: centerId,
        employeeId: employeeId,
        shiftId: shiftId,
        schedule: schedule,
      );
      return Right(data);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, EmployeeScheduleResponseModel>> getEmployeeSchedule(int employeeId) async{
    try {
      final data = await _employeesRemoteDatasource.fetchEmployeeSchedule(employeeId);
      return Right(data);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }

  }
}
