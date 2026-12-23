// EmployeesController against fake repositories: which shifts are offered,
// and that set_employee_schedule is sent once per Save.
//
// Live log: the same set_employee_schedule body was sent twice and the
// backend created rows 5489 and 5490. The backend handler deletes the
// employee's rows and then inserts the list sent, so two rows with the same
// time can only come from two requests running at the same time, i.e. a
// second Save before the first finished.
import 'dart:async';
import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/core/di/providers/core_providers.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/core/service/hive_service.dart';
import 'package:spatime_cashier/features/home/data/models/home_data_model.dart';
import 'package:spatime_cashier/features/home/domain/repositories/home_repository.dart';
import 'package:spatime_cashier/features/home/domain/usecases/get_home_data_usecase.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/employee_schedule_response_model/employee_schedule_response_model.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/employee_shifts_response_model/employee_shifts_response_model.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/set_employee_schedule_response_model/set_employee_schedule_response_model.dart';
import 'package:spatime_cashier/features/home/features/employees/domain/repositories/employees_repository.dart';
import 'package:spatime_cashier/features/home/features/employees/domain/usecases/get_employee_schedule_usecase.dart';
import 'package:spatime_cashier/features/home/features/employees/domain/usecases/get_employee_shifts_usecase.dart';
import 'package:spatime_cashier/features/home/features/employees/domain/usecases/set_employee_schedule_usecase.dart';
import 'package:spatime_cashier/features/home/features/employees/presentation/controllers/employees_controller.dart';
import 'package:spatime_cashier/features/home/features/employees/presentation/providers/employees_providers.dart';
import 'package:spatime_cashier/features/home/presentation/providers/home_providers.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

class _Hive extends Fake implements HiveService {
  @override
  int? readCenterIdAsInt() => 278;
}

class _SetCall {
  final int centerId, employeeId, shiftId;
  final String schedule;
  _SetCall(this.centerId, this.employeeId, this.shiftId, this.schedule);
}

class _EmployeesRepo implements EmployeesRepository {
  /// Rows get_employee_schedule returns (today's).
  List<Map<String, dynamic>> rows = [
    {
      'id': 5400,
      'emp_id': 853,
      'center_id': 278,
      'schedule_start_time': '10:01:00',
      'schedule_end_time': '10:31:00',
      'shift_id': 385,
      'appointment_date': '2026-11-04',
    },
  ];
  bool failScheduleFetch = false;
  int scheduleFetches = 0;
  final setCalls = <_SetCall>[];
  Completer<void>? holdSet;

  @override
  Future<Either<Failure, EmployeeShiftsResponseModel>> getEmployeesShifts(
          int centerId) async =>
      Right(EmployeeShiftsResponseModel.fromJson({
        'center_shift': {
          'shifts': [
            {'id': 385, 'start_hour': '09:01:00', 'end_hour': '21:02:00'},
            {'id': 386, 'start_hour': '23:50:00', 'end_hour': '11:50:00'},
          ],
        },
        'code': 803,
      }));

  @override
  Future<Either<Failure, EmployeeScheduleResponseModel>> getEmployeeSchedule(
      int employeeId) async {
    scheduleFetches++;
    if (failScheduleFetch) {
      return const Left(ServerFailure(message: 'boom', statusCode: 500));
    }
    return Right(EmployeeScheduleResponseModel.fromJson({
      'employee_schedule': {'employee_schedule': rows},
      'code': 809,
    }));
  }

  @override
  Future<Either<Failure, SetEmployeeScheduleResponseModel>> setEmployeeSchedule({
    required int centerId,
    required int employeeId,
    required int shiftId,
    required String schedule,
  }) async {
    setCalls.add(_SetCall(centerId, employeeId, shiftId, schedule));
    await holdSet?.future;
    // Like the backend: replace the employee's rows with the list sent.
    rows = [
      for (final e in (jsonDecode(schedule) as List))
        {
          'emp_id': employeeId,
          'center_id': centerId,
          'schedule_start_time': e['start_time'],
          'schedule_end_time': e['end_time'],
          'shift_id': shiftId,
          'appointment_date': '2026-11-04',
        },
    ];
    return Right(SetEmployeeScheduleResponseModel.fromJson({'code': 808}));
  }

  @override
  Future<Either<Failure, SuccessMessageModel>> setOnlineOfflineCenter(
          int employeeId, int status) =>
      throw UnimplementedError();
}

class _HomeRepo implements HomeRepository {
  @override
  Future<Either<Failure, HomeDataModel>> getHomeData(int centerId) async =>
      Right(HomeDataModel.fromJson({
        'employees': {
          'employees': [
            {
              'id': 383,
              'shift_id': 385,
              'employees': [
                {'id': 853, 'center_shift_id': 383},
              ],
              'shifts': {
                'id': 385,
                'start_hour': '09:01:00',
                'end_hour': '21:02:00',
              },
            },
            {
              'id': 384,
              'shift_id': 386,
              'employees': [],
              'shifts': {
                'id': 386,
                'start_hour': '23:50:00',
                'end_hour': '11:50:00',
              },
            },
          ],
        },
        'code': 803,
      }));

  @override
  Future<Either<Failure, SuccessMessageModel>> setOnlineCenter(int centerId) =>
      throw UnimplementedError();
  @override
  Future<Either<Failure, SuccessMessageModel>> setOfflineCenter(int centerId) =>
      throw UnimplementedError();
}

void main() {
  late _EmployeesRepo repo;
  late ProviderContainer container;

  EmployeesController ctrl() =>
      container.read(employeesControllerProvider.notifier);
  EmployeesState st() => container.read(employeesControllerProvider);

  setUpAll(() => initializeDateFormatting('en'));

  setUp(() {
    EmployeesController.clock = () => DateTime(2026, 11, 4, 8);
    repo = _EmployeesRepo();
    container = ProviderContainer(overrides: [
      hiveServiceProvider.overrideWithValue(_Hive()),
      getEmployeeShiftsUseCaseProvider
          .overrideWithValue(GetEmployeeShiftsUseCase(repo)),
      getEmployeeScheduleUseCaseProvider
          .overrideWithValue(GetEmployeeScheduleUseCase(repo)),
      setEmployeeScheduleUseCaseProvider
          .overrideWithValue(SetEmployeeScheduleUseCase(repo)),
      getHomeDataUseCaseProvider
          .overrideWithValue(GetHomeDataUseCase(_HomeRepo())),
    ]);
    container.listen(employeesControllerProvider, (_, __) {});
  });

  tearDown(() {
    container.dispose();
    EmployeesController.clock = DateTime.now;
  });

  Future<void> load({int employeeId = 853, int? centerShiftId = 383}) =>
      ctrl().loadEmployeeData('en', employeeId, centerShiftId: centerShiftId);

  void select(int h, int m) {
    final slot = st().slots.firstWhere(
          (s) => s.startAt == DateTime(2026, 11, 4, h, m),
        );
    ctrl().selectTime(slot);
  }

  bool active(int h, int m) => st()
      .slots
      .firstWhere((s) => s.startAt == DateTime(2026, 11, 4, h, m))
      .isActive;

  test('employee 853 is offered only its own shift (385)', () async {
    await load();

    expect(st().employeeShifts!.map((s) => s!.shift.id), [385]);
    expect(st().selectedShift!.shift.id, 385);
    expect(st().slots.first.startAt, DateTime(2026, 11, 4, 9, 1));
  });

  test('an employee without a shift is offered none', () async {
    await load(employeeId: 999, centerShiftId: null);

    expect(st().employeeShifts, isEmpty);
    expect(st().slots, isEmpty);
    expect(st().errorMessage, LocaleKeys.employee_no_assigned_shift);
  });

  test('existing bookings make overlapping slots inactive', () async {
    await load();

    expect(active(9, 46), isTrue);
    expect(active(10, 1), isFalse);
    expect(active(10, 16), isFalse);
    expect(active(10, 31), isTrue);
  });

  test('a double tap on Save sends set_employee_schedule once', () async {
    await load();
    select(18, 1);
    repo.holdSet = Completer<void>();

    final first = ctrl().bookTime(853);
    final second = ctrl().bookTime(853);
    await pumpEventQueue();
    expect(st().bookTimeStatus, NetworkState.loading);
    final third = ctrl().bookTime(853);
    repo.holdSet!.complete();
    await Future.wait([first, second, third]);

    expect(repo.setCalls, hasLength(1));
    final call = repo.setCalls.single;
    expect(call.centerId, 278);
    expect(call.employeeId, 853);
    expect(call.shiftId, 385);
  });

  test('the request keeps today\'s bookings and adds the new time in the '
      'backend format', () async {
    await load();
    select(18, 1);

    await ctrl().bookTime(853);

    expect(jsonDecode(repo.setCalls.single.schedule), [
      {'start_time': '10:01:00', 'end_time': '10:31:00'},
      {'start_time': '18:01:00', 'end_time': '18:16:00'},
    ]);
  });

  test('after success the selection is cleared, the slot is taken, and Save '
      'again sends nothing', () async {
    await load();
    select(18, 1);

    await ctrl().bookTime(853);
    expect(st().bookTimeStatus, NetworkState.success);
    expect(st().selectedTime, isNull);
    expect(active(18, 1), isFalse);
    expect(active(10, 1), isFalse, reason: 'earlier booking kept');

    await ctrl().bookTime(853);
    expect(repo.setCalls, hasLength(1));
  });

  test('a second distinct time on the same day is allowed', () async {
    await load();
    select(18, 1);
    await ctrl().bookTime(853);
    select(19, 1);
    await ctrl().bookTime(853);

    expect(repo.setCalls, hasLength(2));
    expect(jsonDecode(repo.setCalls.last.schedule), [
      {'start_time': '10:01:00', 'end_time': '10:31:00'},
      {'start_time': '18:01:00', 'end_time': '18:16:00'},
      {'start_time': '19:01:00', 'end_time': '19:16:00'},
    ]);
  });

  test('a time booked by someone else meanwhile is refused, not sent',
      () async {
    await load();
    select(18, 1);
    repo.rows = [
      ...repo.rows,
      {
        'schedule_start_time': '18:01:00',
        'schedule_end_time': '18:31:00',
        'appointment_date': '2026-11-04',
      },
    ];

    await ctrl().bookTime(853);

    expect(repo.setCalls, isEmpty);
    expect(st().bookTimeStatus, NetworkState.error);
    expect(st().errorMessage, LocaleKeys.selected_time_unavailable);
    expect(st().selectedTime, isNull);
  });

  test('if the latest bookings cannot be loaded nothing is sent', () async {
    await load();
    select(18, 1);
    repo.failScheduleFetch = true;

    await ctrl().bookTime(853);

    expect(repo.setCalls, isEmpty);
    expect(st().bookTimeStatus, NetworkState.error);
    expect(st().errorMessage, 'boom');
  });

  test('Save with no time selected sends nothing and says why', () async {
    await load();

    await ctrl().bookTime(853);

    expect(repo.setCalls, isEmpty);
    expect(st().bookTimeStatus, NetworkState.error);
    expect(st().errorMessage, LocaleKeys.select_valid_time_slot);
  });

  test('an inactive (booked) slot cannot be selected', () async {
    await load();
    final booked = st()
        .slots
        .firstWhere((s) => s.startAt == DateTime(2026, 11, 4, 10, 1));

    ctrl().selectTime(booked);

    expect(st().selectedTime, isNull);
  });
}
