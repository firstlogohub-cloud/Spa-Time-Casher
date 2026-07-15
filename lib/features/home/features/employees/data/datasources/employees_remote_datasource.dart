import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/network/base_response.dart';

import '../../../../../../core/constants/api_endpoints.dart';
import '../../../../../../core/models/success_message_model/success_message_model.dart';
import '../../../../../../core/network/api_client.dart';
import '../models/employee_schedule_response_model/employee_schedule_response_model.dart';
import '../models/employee_shifts_response_model/employee_shifts_response_model.dart';
import '../models/set_employee_schedule_response_model/set_employee_schedule_response_model.dart';

abstract class EmployeesRemoteDatasource {
  Future<SuccessMessageModel> setOnlineOfflineEmployee(
      int employeeId, int status);

  Future<EmployeeShiftsResponseModel> fetchEmployeesShifts(int centerId);

  Future<SetEmployeeScheduleResponseModel> setEmployeeSchedule({
    required int centerId,
    required int employeeId,
    required int shiftId,
    required String schedule,
  });
   Future<EmployeeScheduleResponseModel> fetchEmployeeSchedule(int employeeId);
}

@LazySingleton(as: EmployeesRemoteDatasource)
class EmployeesRemoteDatasourceImpl implements EmployeesRemoteDatasource {
  final ApiClient _apiClient;

  EmployeesRemoteDatasourceImpl(this._apiClient);

  @override
  Future<SuccessMessageModel> setOnlineOfflineEmployee(
      int employeeId, int status) async {
    final response = await _apiClient.request<SuccessMessageModel>(
      url: ApiEndpoints.setOnlineOfflineCenter,
      method: 'POST',
      data: {'employee_id': employeeId, 'status': status},
      fromJsonT: SuccessMessageModel.fromJson,
    );

    return response.dataOrThrow;
  }

  @override
  Future<EmployeeShiftsResponseModel> fetchEmployeesShifts(int centerId) async {
    final response = await _apiClient.request<EmployeeShiftsResponseModel>(
      url: ApiEndpoints.fetchEmployeesShifts,
      method: 'GET',
      queryParameters: {'center_id': centerId},
      fromJsonT: EmployeeShiftsResponseModel.fromJson,
    );

    return response.dataOrThrow;
  }

  @override
  Future<SetEmployeeScheduleResponseModel> setEmployeeSchedule({
    required int centerId,
    required int employeeId,
    required int shiftId,
    required String schedule,
  }) async {
    final response = await _apiClient.request<SetEmployeeScheduleResponseModel>(
      url: ApiEndpoints.setEmployeeSchedule,
      method: 'POST',
      data: {
        'center_id': centerId.toString(),
        'employee_id': employeeId.toString(),
        'shift_id': shiftId.toString(),
        'schedule': schedule,
      },
      fromJsonT: SetEmployeeScheduleResponseModel.fromJson,
    );

    return response.dataOrThrow;
  }

  @override
  Future<EmployeeScheduleResponseModel> fetchEmployeeSchedule(int employeeId)async {
    final response = await _apiClient.request<EmployeeScheduleResponseModel>(
      url: ApiEndpoints.getEmployeeSchedule,
      method: 'GET',
      queryParameters: {'employee_id': employeeId},
      fromJsonT: EmployeeScheduleResponseModel.fromJson,
    );



    return response.dataOrThrow;
  }

}
