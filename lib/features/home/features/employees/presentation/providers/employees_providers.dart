import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:spatime_cashier/features/home/features/employees/domain/usecases/get_employee_shifts_usecase.dart';
import 'package:spatime_cashier/features/home/features/employees/domain/usecases/set_employee_schedule_usecase.dart';

import '../../../../../../core/di/di.dart';
import '../../domain/usecases/get_employee_schedule_usecase.dart';
import '../../domain/usecases/set_online_offline_employee_usecase.dart';

part 'employees_providers.g.dart';

@Riverpod(keepAlive: true)
SetOnlineOfflineEmployeeUseCase setOnlineOfflineEmployeeUseCase(Ref ref) =>
    getIt<SetOnlineOfflineEmployeeUseCase>();

@Riverpod(keepAlive: true)
GetEmployeeShiftsUseCase getEmployeeShiftsUseCase(Ref ref) =>
    getIt<GetEmployeeShiftsUseCase>();

@Riverpod(keepAlive: true)
SetEmployeeScheduleUseCase setEmployeeScheduleUseCase(Ref ref) =>
    getIt<SetEmployeeScheduleUseCase>();


@Riverpod(keepAlive: true)
  GetEmployeeScheduleUseCase getEmployeeScheduleUseCase(Ref ref) =>
    getIt<GetEmployeeScheduleUseCase>();

