part of 'employees_controller.dart';

@freezed
abstract class EmployeesState with _$EmployeesState {
  const EmployeesState._();

  const factory EmployeesState({
    @Default(NetworkState.idle) NetworkState status,
    @Default(NetworkState.idle) NetworkState employeeShiftsStatus,
    @Default(NetworkState.idle) NetworkState bookTimeStatus,
    @Default(NetworkState.idle) NetworkState employeeScheduleStatus,
    @Default([]) List<TimeScheduleModel> slots,
  @Default([]) List<EmployeeScheduleElement?> employeeSchedule,
    @Default(0) int employeeStatus,
    List<CustomEmployeeShiftsModel?>? employeeShifts,
    CustomEmployeeShiftsModel? selectedShift,
    TimeScheduleModel? selectedTime,
    String? errorMessage,
  }) = _EmployeesState;
}
