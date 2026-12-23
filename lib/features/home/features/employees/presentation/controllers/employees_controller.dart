// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:freezed_annotation/freezed_annotation.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';
// import 'package:spatime_cashier/features/home/features/employees/data/models/employee_shifts_response_model/custom_employee_shifts_model/custom_employee_shifts_model.dart';
// import 'package:spatime_cashier/features/home/features/employees/data/models/time_schedule_model.dart';
// import 'package:spatime_cashier/features/home/presentation/controllers/home_controller.dart';
// import 'package:spatime_cashier/generated/locale_keys.g.dart';
// import '../../../../../../core/di/providers/core_providers.dart';
// import '../../../../../../core/constants/enums.dart';
// import '../../data/models/employee_schedule_response_model/employee_schedule_response_model.dart';
// import '../providers/employees_providers.dart';
//
// part 'employees_state.dart';
// part 'employees_controller.freezed.dart';
// part 'employees_controller.g.dart';
//
// @riverpod
// class EmployeesController extends _$EmployeesController {
//   @override
//   EmployeesState build() {
//     return const EmployeesState();
//   }
//
//   Future<void> loadEmployeeData(String locale, int employeeId) async {
//     await getEmployeeShifts(locale);
//     await getEmployeeSchedule(employeeId);
//   }
//
//   Future<void> getEmployeeShifts(String locale) async {
//     state = state.copyWith(
//         employeeShiftsStatus: NetworkState.loading, errorMessage: null);
//
//     final centerId = ref.read(hiveServiceProvider).readCenterIdAsInt();
//     if (centerId == null) {
//       state = state.copyWith(
//         status: NetworkState.error,
//         errorMessage: L10n.centerSessionMissing,
//       );
//       return;
//     }
//
//     final result = await ref.read(getEmployeeShiftsUseCaseProvider)(centerId);
//
//     result.fold(
//       (failure) => state = state.copyWith(
//         employeeShiftsStatus: NetworkState.error,
//         errorMessage: failure.message,
//       ),
//       (data) {
//         final List<CustomEmployeeShiftsModel> shifts = [];
//         for (int i = 0; i < (data.centerShift?.shifts?.length ?? 0); i++) {
//           final shift = data.centerShift!.shifts![i]!;
//           shifts.add(CustomEmployeeShiftsModel(
//             shift: shift,
//             name: LocaleKeys.shift_number
//                 .tr(namedArgs: {'num': (i + 1).toString()}),
//           ));
//         }
//
//         if (shifts.isNotEmpty) {
//           _generateTimeSlots(
//             startHour: shifts.first.shift.startHour!,
//             endHour: shifts.first.shift.endHour!,
//             locale: locale,
//           );
//         }
//
//         state = state.copyWith(
//           employeeShiftsStatus: NetworkState.success,
//           selectedShift: shifts.isNotEmpty ? shifts.first : null,
//           employeeShifts: shifts,
//         );
//
//         // ❌ مش بنكلم _applyBookedSlots هنا — schedule لسه فاضي
//       },
//     );
//   }
//
//   Future<void> getEmployeeSchedule(int employeeId) async {
//     state = state.copyWith(employeeScheduleStatus: NetworkState.loading);
//
//     final result =
//         await ref.read(getEmployeeScheduleUseCaseProvider)(employeeId);
//
//     result.fold(
//       (failure) => state = state.copyWith(
//         employeeScheduleStatus: NetworkState.error,
//         errorMessage: failure.message,
//       ),
//       (data) {
//         state = state.copyWith(
//           employeeScheduleStatus: NetworkState.success,
//           employeeSchedule: data.employeeSchedule?.employeeSchedule ?? [],
//         );
//         print('ffghfghgv${data.employeeSchedule?.employeeSchedule }');
//         _applyBookedSlots();
//       },
//     );
//   }
//
//   void changeShift(CustomEmployeeShiftsModel? value, BuildContext context) {
//     if (value == null) return;
//     state = state.copyWith(selectedShift: value);
//
//     _generateTimeSlots(
//       startHour: value.shift.startHour!,
//       endHour: value.shift.endHour!,
//       locale: context.locale.languageCode,
//     );
//
//     _applyBookedSlots();
//   }
//
//   void _applyBookedSlots()
//   {
//     final booked = state.employeeSchedule;
//
//     //final booked = state.employeeSchedule;
//     if (booked.isEmpty || state.slots.isEmpty) return;
//
//     final currentShiftId = state.selectedShift?.shift.id;
//
//     print('currentShiftId: $currentShiftId');
//     print('bookedShiftIds: ${booked.whereType<EmployeeScheduleElement>().map((s) => s.shiftId).toList()}');
//     print('slots: ${state.slots.map((s) => s.timeStart).toList()}');
//     if (booked.isEmpty || state.slots.isEmpty) return;
//
//     final bookedStartTimes = booked
//         .whereType<EmployeeScheduleElement>()
//         .map((s) => _convertTo12Hour(s.scheduleStartTime!))
//         .toSet();
//
//     final updatedSlots = state.slots.map((slot) {
//       final isBooked = bookedStartTimes.contains(slot.timeStart);
//       return isBooked
//           ? TimeScheduleModel(
//               timeStart: slot.timeStart,
//               timeEnd: slot.timeEnd,
//               isActive: false,
//             )
//           : slot;
//     }).toList();
//
//     state = state.copyWith(slots: updatedSlots);
//   }
//
//   String _convertTo12Hour(String time24) {
//     final parsed = DateFormat('HH:mm:ss').parse(time24);
//     return DateFormat('hh:mm a').format(parsed);
//   }
//
//   Future<bool> setOnlineOfflineEmployee(int employeeId, int status) async {
//     state = state.copyWith(
//       employeeStatus: status,
//       status: NetworkState.loading,
//     );
//
//     final result = await ref.read(setOnlineOfflineEmployeeUseCaseProvider)(
//         employeeId, status);
//
//     return result.fold(
//       (failure) {
//         state = state.copyWith(
//           status: NetworkState.error,
//           employeeStatus: 2,
//           errorMessage: failure.message,
//         );
//         return false;
//       },
//       (data) {
//         state = state.copyWith(
//             status: NetworkState.success,
//             employeeStatus: data.message == 'employee_went_online' ? 1 : 2);
//         ref.read(homeControllerProvider.notifier).loadHomeData();
//         return true;
//       },
//     );
//   }
//
//   void initializeEmployeeStatus(int status) {
//     state = state.copyWith(employeeStatus: status);
//   }
//
//   // Future<void> getEmployeeShifts(String locale) async {
//   //   state = state.copyWith(
//   //       employeeShiftsStatus: NetworkState.loading, errorMessage: null);
//   //
//   //   final centerId = ref.read(hiveServiceProvider).readCenterIdAsInt();
//   //   if (centerId == null) {
//   //     state = state.copyWith(
//   //       status: NetworkState.error,
//   //       errorMessage: L10n.centerSessionMissing,
//   //     );
//   //     return;
//   //   }
//   //
//   //   final result = await ref.read(getEmployeeShiftsUseCaseProvider)(centerId);
//   //
//   //   result.fold(
//   //     (failure) => state = state.copyWith(
//   //       employeeShiftsStatus: NetworkState.error,
//   //       errorMessage: failure.message,
//   //     ),
//   //     (data) {
//   //       final List<CustomEmployeeShiftsModel> shifts = [];
//   //       for (int i = 0; i < (data.centerShift?.shifts?.length ?? 0); i++) {
//   //         final shift = data.centerShift!.shifts![i]!;
//   //         shifts.add(CustomEmployeeShiftsModel(
//   //           shift: shift,
//   //           name: LocaleKeys.shift_number
//   //               .tr(namedArgs: {'num': (i + 1).toString()}),
//   //         ));
//   //       }
//   //
//   //       if (shifts.isNotEmpty) {
//   //         _generateTimeSlots(
//   //           startHour: shifts.first.shift.startHour!,
//   //           endHour: shifts.first.shift.endHour!,
//   //           locale: locale,
//   //         );
//   //       }
//   //
//   //       state = state.copyWith(
//   //         employeeShiftsStatus: NetworkState.success,
//   //         selectedShift: shifts.isNotEmpty ? shifts.first : null,
//   //         employeeShifts: shifts,
//   //       );
//   //
//   //       _applyBookedSlots();
//   //     },
//   //   );
//   // }
//   //
//   // Future<void> getEmployeeSchedule(int employeeId) async {
//   //   state = state.copyWith(employeeScheduleStatus: NetworkState.loading);
//   //
//   //   final result =
//   //       await ref.read(getEmployeeScheduleUseCaseProvider)(employeeId);
//   //
//   //   result.fold(
//   //     (failure) => state = state.copyWith(
//   //       employeeScheduleStatus: NetworkState.error,
//   //       errorMessage: failure.message,
//   //     ),
//   //     (data) {
//   //       state = state.copyWith(
//   //         employeeScheduleStatus: NetworkState.success,
//   //         employeeSchedule: data.employeeSchedule?.employeeSchedule ?? [],
//   //       );
//   //       print('eeeeeschadule${ data.employeeSchedule?.employeeSchedule}');
//   //       _applyBookedSlots();
//   //     },
//   //   );
//   // }
//   //
//   void _generateTimeSlots({
//     required String startHour,
//     required String endHour,
//     required String locale,
//   }) {
//     const slotDurationMinutes = 15;
//     final format24 = DateFormat('HH:mm:ss', locale);
//     final format12 = DateFormat('hh:mm a', locale);
//
//     final start = format24.parse(startHour);
//     final end = format24.parse(endHour);
//
//     final List<TimeScheduleModel> slots = [];
//     DateTime current = start;
//
//     while (current.isBefore(end)) {
//       final next = current.add(const Duration(minutes: slotDurationMinutes));
//       if (next.isAfter(end)) break;
//
//       slots.add(TimeScheduleModel(
//         timeStart: format12.format(current),
//         timeEnd: format12.format(next),
//         isActive: true,
//       ));
//
//       current = next;
//     }
//
//     state = state.copyWith(slots: slots);
//   }
//   //
//   // void changeShift(CustomEmployeeShiftsModel? value, BuildContext context) {
//   //   state = state.copyWith(selectedShift: value);
//   //   if (value != null) {
//   //     _generateTimeSlots(
//   //       startHour: value.shift.startHour!,
//   //       endHour: value.shift.endHour!,
//   //       locale: context.locale.languageCode,
//   //     );
//   //
//   //     _applyBookedSlots();
//   //   }
//   // }
//   //
//   void bookTime(int? employeeId) async {
//     final centerId = ref.read(hiveServiceProvider).readCenterIdAsInt();
//     final selectedShiftId = state.selectedShift?.shift.id;
//     final selectedTime = state.selectedTime;
//
//     if (centerId == null ||
//         employeeId == null ||
//         selectedShiftId == null ||
//         selectedTime == null) {
//       state = state.copyWith(
//           errorMessage: 'Please select a valid time slot and shift');
//       return;
//     }
//
//     state = state.copyWith(
//         bookTimeStatus: NetworkState.loading, errorMessage: null);
//
//     try {
//       final scheduleJson =
//           '[{"start_time":"${selectedTime.timeStart}pm","end_time":"${selectedTime.timeEnd}"}]';
//
//       final result = await ref.read(setEmployeeScheduleUseCaseProvider)(
//         centerId: centerId,
//         employeeId: employeeId,
//         shiftId: selectedShiftId,
//         schedule: scheduleJson,
//       );
//
//       result.fold(
//         (failure) => state = state.copyWith(
//           bookTimeStatus: NetworkState.error,
//           errorMessage: failure.message,
//         ),
//         (data) {
//           state = state.copyWith(
//             bookTimeStatus: NetworkState.success,
//           );
//         },
//       );
//     } catch (e) {
//       state = state.copyWith(
//         bookTimeStatus: NetworkState.error,
//         errorMessage: e.toString(),
//       );
//     }
//   }
//
//   void selectTime(TimeScheduleModel slot) {
//     state = state.copyWith(selectedTime: slot);
//   }
//
//   // void _applyBookedSlots() {
//   //   final booked = state.employeeSchedule;
//   //   if (booked.isEmpty || state.slots.isEmpty) return;
//   //
//   //   final bookedStartTimes = booked
//   //       .whereType<EmployeeScheduleElement>()
//   //       .map((s) => _convertTo12Hour(s.scheduleStartTime!))
//   //       .toSet();
//   //
//   //   final updatedSlots = state.slots.map((slot) {
//   //     final isBooked = bookedStartTimes.contains(slot.timeStart);
//   //     return isBooked
//   //         ? TimeScheduleModel(
//   //             timeStart: slot.timeStart,
//   //             timeEnd: slot.timeEnd,
//   //             isActive: false,
//   //           )
//   //         : slot;
//   //   }).toList();
//   //
//   //   state = state.copyWith(slots: updatedSlots);
//   // }
//   // String _convertTo12Hour(String time24) {
//   //
//   //
//   //     print('time24 raw: $time24');
//   //     final parsed = DateFormat('HH:mm:ss').parse(time24);
//   //     print('converted: ${DateFormat('hh:mm a').format(parsed)}');
//   //     return DateFormat('hh:mm a').format(parsed);
//   //
//   // }
//   // String _convertTo12Hour(String time24) {
//   //   final parts = time24.split(':');
//   //   int hour = int.parse(parts[0]);
//   //   final int minute = int.parse(parts[1]);
//   //   final String period = hour >= 12 ? 'AM' : 'PM';
//   //
//   //   if (hour == 0) {
//   //     hour = 12;
//   //   } else if (hour > 12) {
//   //     hour -= 12;
//   //   }
//   //   return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
//   // }
// }
import 'package:spatime_cashier/core/localization/l10n.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/employee_shifts_response_model/custom_employee_shifts_model/custom_employee_shifts_model.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/time_schedule_model.dart';
import 'package:spatime_cashier/features/home/presentation/controllers/home_controller.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';
import '../../../../../../core/di/providers/core_providers.dart';
import '../../../../../../core/constants/enums.dart';
import '../../../../data/models/home_data_model.dart';
import '../../../../presentation/providers/home_providers.dart';
import '../../data/models/employee_schedule_response_model/employee_schedule_response_model.dart';
import '../../data/models/employee_shifts_response_model/employee_shifts_response_model.dart';
import '../../domain/schedule_slots.dart';
import '../providers/employees_providers.dart';

part 'employees_state.dart';
part 'employees_controller.freezed.dart';
part 'employees_controller.g.dart';

@riverpod
class EmployeesController extends _$EmployeesController {
  @override
  EmployeesState build() {
    _alive = true;
    ref.onDispose(() => _alive = false);
    return const EmployeesState();
  }

  /// False once the screen is gone; late responses are then dropped.
  bool _alive = true;

  /// Clock used for the shift that is running now. Tests replace it.
  @visibleForTesting
  static DateTime Function() clock = DateTime.now;

  String _locale = 'en';
  int? _employeeId;
  int? _centerShiftId;

  /// Set while `set_employee_schedule` is in flight. Checked synchronously,
  /// so a double tap in one frame cannot send the request twice.
  bool _booking = false;

  Future<void> loadEmployeeData(
    String locale,
    int employeeId, {
    int? centerShiftId,
  }) async {
    _locale = locale;
    _employeeId = employeeId;
    _centerShiftId = centerShiftId;
    await getEmployeeShifts(locale);
    await getEmployeeSchedule(employeeId);
  }

  Future<void> getEmployeeShifts(String locale) async {
    _locale = locale;
    state = state.copyWith(
        employeeShiftsStatus: NetworkState.loading, errorMessage: null);

    final centerId = ref.read(hiveServiceProvider).readCenterIdAsInt();
    if (centerId == null) {
      state = state.copyWith(
        status: NetworkState.error,
        errorMessage: L10n.centerSessionMissing,
      );
      return;
    }

    final result = await ref.read(getEmployeeShiftsUseCaseProvider)(centerId);
    if (!_alive) return;

    final failure = result.fold((f) => f, (_) => null);
    if (failure != null) {
      state = state.copyWith(
        employeeShiftsStatus: NetworkState.error,
        errorMessage: failure.message,
      );
      return;
    }
    final data = result.getOrElse(() => throw StateError('unreachable'));

    final employeeId = _employeeId;
    final homeData = await _homeData(centerId);
    if (!_alive) return;

    // get_shifts returns every shift of the center. Only the ones this
    // employee is assigned to (per get_all_employees) may be offered.
    final assigned = employeeId == null
        ? <Shift>[]
        : assignedShifts(
            employeeId: employeeId,
            centerShiftId: _centerShiftId,
            homeData: homeData,
            centerShifts: data.centerShift?.shifts ?? const [],
          );

    final shifts = [
      for (var i = 0; i < assigned.length; i++)
        CustomEmployeeShiftsModel(
          shift: assigned[i],
          name: LocaleKeys.shift_number
              .tr(namedArgs: {'num': (i + 1).toString()}),
        ),
    ];

    state = state.copyWith(
      employeeShiftsStatus: NetworkState.success,
      selectedShift: shifts.isNotEmpty ? shifts.first : null,
      selectedTime: null,
      employeeShifts: shifts,
      errorMessage:
          shifts.isEmpty ? LocaleKeys.employee_no_assigned_shift.tr() : null,
    );
    _rebuildSlots();
  }

  /// The get_all_employees data the home screen already holds, or a fresh
  /// copy if the home screen is gone.
  Future<HomeDataModel?> _homeData(int centerId) async {
    if (ref.exists(homeControllerProvider)) {
      final cached = ref.read(homeControllerProvider).homeData;
      if (cached != null) return cached;
    }
    final result = await ref.read(getHomeDataUseCaseProvider)(centerId);
    return result.fold((_) => null, (data) => data);
  }

  Future<void> getEmployeeSchedule(int employeeId) async {
    state = state.copyWith(employeeScheduleStatus: NetworkState.loading);

    final result =
        await ref.read(getEmployeeScheduleUseCaseProvider)(employeeId);
    if (!_alive || employeeId != (_employeeId ?? employeeId)) return;

    result.fold(
      (failure) => state = state.copyWith(
        employeeScheduleStatus: NetworkState.error,
        errorMessage: failure.message,
      ),
      (data) {
        state = state.copyWith(
          employeeScheduleStatus: NetworkState.success,
          employeeSchedule: data.employeeSchedule?.employeeSchedule ?? [],
        );
        _rebuildSlots();
      },
    );
  }

  void changeShift(CustomEmployeeShiftsModel? value, BuildContext context) {
    if (value == null) return;
    _locale = context.locale.languageCode;
    state = state.copyWith(selectedShift: value, selectedTime: null);
    _rebuildSlots();
  }

  /// Rebuilds the grid of the selected shift from the backend's bookings.
  ///
  /// A slot is inactive when it overlaps any booking or block of the
  /// employee (whole time ranges, any shift), or when the service would run
  /// past the end of the shift. Overnight shifts keep their real dates.
  void _rebuildSlots() {
    final shift = state.selectedShift?.shift;
    final window = shift == null
        ? null
        : currentShiftWindow(shift.startHour, shift.endHour, clock());
    if (window == null) {
      state = state.copyWith(slots: const [], selectedTime: null);
      return;
    }

    final slots = buildScheduleSlots(
      window: window,
      busy: busyRanges(state.employeeSchedule, window),
    );

    final format12 = DateFormat('hh:mm a', _locale);
    final models = [
      for (final slot in slots)
        TimeScheduleModel(
          timeStart: format12.format(slot.start),
          timeEnd: format12.format(slot.end),
          isActive: slot.isAvailable,
          startAt: slot.start,
          endAt: slot.end,
        ),
    ];

    final selected = state.selectedTime;
    final stillFree = selected != null &&
        models.any((m) => m.isActive && m.isSameSlot(selected));

    state = state.copyWith(
      slots: models,
      selectedTime: stillFree ? selected : null,
    );
  }

  Future<void> bookTime(int? employeeId) async {
    if (_booking || state.bookTimeStatus == NetworkState.loading) return;

    final centerId = ref.read(hiveServiceProvider).readCenterIdAsInt();
    final selectedShiftId = state.selectedShift?.shift.id;
    final selectedTime = state.selectedTime;
    final slot = selectedTime == null
        ? null
        : state.slots.where((s) => s.isSameSlot(selectedTime)).firstOrNull;

    if (centerId == null ||
        employeeId == null ||
        selectedShiftId == null ||
        slot?.startAt == null ||
        slot?.endAt == null) {
      // Reset first so the screen sees a fresh transition to error even when
      // the previous attempt also failed.
      state = state.copyWith(bookTimeStatus: NetworkState.idle);
      state = state.copyWith(
        bookTimeStatus: NetworkState.error,
        errorMessage: LocaleKeys.select_valid_time_slot.tr(),
      );
      return;
    }
    if (!slot!.isActive) {
      state = state.copyWith(bookTimeStatus: NetworkState.idle);
      state = state.copyWith(
        bookTimeStatus: NetworkState.error,
        selectedTime: null,
        errorMessage: LocaleKeys.selected_time_unavailable.tr(),
      );
      return;
    }

    _booking = true;
    state = state.copyWith(
        bookTimeStatus: NetworkState.loading, errorMessage: null);
    try {
      // set_employee_schedule replaces the employee's whole schedule, so
      // work from the latest bookings, not from what the screen loaded
      // earlier. Without them nothing is sent: a stale list would erase
      // bookings made in the meantime.
      final latest =
          await ref.read(getEmployeeScheduleUseCaseProvider)(employeeId);
      if (!_alive) return;
      final latestFailure = latest.fold((f) => f, (_) => null);
      if (latestFailure != null) {
        state = state.copyWith(
          bookTimeStatus: NetworkState.error,
          errorMessage: latestFailure.message,
        );
        return;
      }
      final existing = latest.fold(
        (_) => const <EmployeeScheduleElement?>[],
        (data) =>
            data.employeeSchedule?.employeeSchedule ??
            const <EmployeeScheduleElement?>[],
      );
      state = state.copyWith(employeeSchedule: existing);
      _rebuildSlots();
      final stillFree = state.slots
          .any((s) => s.isActive && s.isSameSlot(slot));
      if (!stillFree) {
        state = state.copyWith(
          bookTimeStatus: NetworkState.error,
          selectedTime: null,
          errorMessage: LocaleKeys.selected_time_unavailable.tr(),
        );
        return;
      }

      // 24h HH:mm:ss, as the backend stores schedule_start_time.
      final schedule = scheduleRequestJson(
        slot.startAt!,
        slot.endAt!,
        existing: existing,
      );
      final result = await ref.read(setEmployeeScheduleUseCaseProvider)(
        centerId: centerId,
        employeeId: employeeId,
        shiftId: selectedShiftId,
        schedule: schedule,
      );
      if (!_alive) return;

      final failure = result.fold((f) => f, (_) => null);
      if (failure != null) {
        state = state.copyWith(
          bookTimeStatus: NetworkState.error,
          errorMessage: failure.message,
        );
        return;
      }

      // Mark the slot taken right away and clear the selection, so pressing
      // Save again cannot resend the same time; then reload the real data.
      state = state.copyWith(
        bookTimeStatus: NetworkState.success,
        selectedTime: null,
        employeeSchedule: [
          ...state.employeeSchedule,
          EmployeeScheduleElement(
            empId: employeeId,
            centerId: centerId,
            shiftId: selectedShiftId,
            scheduleStartTime: apiTime(slot.startAt!),
            scheduleEndTime: apiTime(slot.endAt!),
            appointmentDate: DateFormat('yyyy-MM-dd', 'en_US')
                .format(slot.startAt!),
          ),
        ],
      );
      _rebuildSlots();
    } catch (e) {
      if (!_alive) return;
      state = state.copyWith(
        bookTimeStatus: NetworkState.error,
        errorMessage: LocaleKeys.error_unexpected.tr(),
      );
    } finally {
      _booking = false;
    }
    if (_alive && state.bookTimeStatus == NetworkState.success) {
      await getEmployeeSchedule(employeeId);
    }
  }

  void selectTime(TimeScheduleModel slot) {
    if (!slot.isActive) return;
    state = state.copyWith(selectedTime: slot);
  }

  Future<bool> setOnlineOfflineEmployee(int employeeId, int status) async {
    state = state.copyWith(
      employeeStatus: status,
      status: NetworkState.loading,
    );

    final result = await ref.read(setOnlineOfflineEmployeeUseCaseProvider)(
        employeeId, status);

    return result.fold(
          (failure) {
        state = state.copyWith(
          status: NetworkState.error,
          employeeStatus: 2,
          errorMessage: failure.message,
        );
        return false;
      },
          (data) {
        state = state.copyWith(
            status: NetworkState.success,
            employeeStatus: data.message == 'employee_went_online' ? 1 : 2);
        ref.read(homeControllerProvider.notifier).loadHomeData();
        return true;
      },
    );
  }

  void initializeEmployeeStatus(int status) {
    state = state.copyWith(employeeStatus: status);
  }
}