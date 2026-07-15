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
//         errorMessage: 'Center ID not found',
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
//   //       errorMessage: 'Center ID not found',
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
import '../../data/models/employee_schedule_response_model/employee_schedule_response_model.dart';
import '../providers/employees_providers.dart';

part 'employees_state.dart';
part 'employees_controller.freezed.dart';
part 'employees_controller.g.dart';

@riverpod
class EmployeesController extends _$EmployeesController {
  @override
  EmployeesState build() {
    return const EmployeesState();
  }

  Future<void> loadEmployeeData(String locale, int employeeId) async {
    await getEmployeeShifts(locale);
    await getEmployeeSchedule(employeeId);
  }

  Future<void> getEmployeeShifts(String locale) async {
    state = state.copyWith(
        employeeShiftsStatus: NetworkState.loading, errorMessage: null);

    final centerId = ref.read(hiveServiceProvider).readCenterIdAsInt();
    if (centerId == null) {
      state = state.copyWith(
        status: NetworkState.error,
        errorMessage: 'Center ID not found',
      );
      return;
    }

    final result = await ref.read(getEmployeeShiftsUseCaseProvider)(centerId);

    result.fold(
          (failure) => state = state.copyWith(
        employeeShiftsStatus: NetworkState.error,
        errorMessage: failure.message,
      ),
          (data) {
        final List<CustomEmployeeShiftsModel> shifts = [];
        for (int i = 0; i < (data.centerShift?.shifts?.length ?? 0); i++) {
          final shift = data.centerShift!.shifts![i]!;
          shifts.add(CustomEmployeeShiftsModel(
            shift: shift,
            name: LocaleKeys.shift_number
                .tr(namedArgs: {'num': (i + 1).toString()}),
          ));
        }

        if (shifts.isNotEmpty) {
          _generateTimeSlots(
            startHour: shifts.first.shift.startHour!,
            endHour: shifts.first.shift.endHour!,
            locale: locale,
          );
        }

        state = state.copyWith(
          employeeShiftsStatus: NetworkState.success,
          selectedShift: shifts.isNotEmpty ? shifts.first : null,
          employeeShifts: shifts,
        );

      },
    );
  }

  Future<void> getEmployeeSchedule(int employeeId) async {
    state = state.copyWith(employeeScheduleStatus: NetworkState.loading);

    final result =
    await ref.read(getEmployeeScheduleUseCaseProvider)(employeeId);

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

        _applyBookedSlots();
      },
    );
  }

  void changeShift(CustomEmployeeShiftsModel? value, BuildContext context) {
    if (value == null) return;
    state = state.copyWith(selectedShift: value);

    _generateTimeSlots(
      startHour: value.shift.startHour!,
      endHour: value.shift.endHour!,
      locale: context.locale.languageCode,
    );

    _applyBookedSlots();
  }

  void _generateTimeSlots({
    required String startHour,
    required String endHour,
    required String locale,
  }) {
    const slotDurationMinutes = 15;
    final format24 = DateFormat('HH:mm:ss', locale);
    final format12 = DateFormat('hh:mm a', locale);

    final start = format24.parse(startHour);
    final end = format24.parse(endHour);

    final List<TimeScheduleModel> slots = [];
    DateTime current = start;

    while (current.isBefore(end)) {
      final next = current.add(const Duration(minutes: slotDurationMinutes));
      if (next.isAfter(end)) break;

      slots.add(TimeScheduleModel(
        timeStart: format12.format(current),
        timeEnd: format12.format(next),
        isActive: true,
      ));

      current = next;
    }

    state = state.copyWith(slots: slots);
  }

  void _applyBookedSlots() {
    final booked = state.employeeSchedule;
    if (booked.isEmpty || state.slots.isEmpty) return;

    final currentShiftId = state.selectedShift?.shift.id;

    final bookedStartTimes = booked
        .whereType<EmployeeScheduleElement>()
        .where((s) => s.shiftId == currentShiftId)
        .map((s) => _convertTo12Hour(s.scheduleStartTime!))
        .toSet();

    if (bookedStartTimes.isEmpty) return;

    final updatedSlots = state.slots.map((slot) {
      final isBooked = bookedStartTimes.contains(slot.timeStart);
      return isBooked
          ? TimeScheduleModel(
        timeStart: slot.timeStart,
        timeEnd: slot.timeEnd,
        isActive: false,
      )
          : slot;
    }).toList();

    state = state.copyWith(slots: updatedSlots);
  }

  String _convertTo12Hour(String time24) {
    final parsed = DateFormat('HH:mm:ss').parse(time24);
    return DateFormat('hh:mm a').format(parsed);
  }

  String _convertTo24Hour(String time12) {
    final parsed = DateFormat('hh:mm a').parse(time12);
    return DateFormat('HH:mm:ss').format(parsed);
  }

  void bookTime(int? employeeId) async {
    final centerId = ref.read(hiveServiceProvider).readCenterIdAsInt();
    final selectedShiftId = state.selectedShift?.shift.id;
    final selectedTime = state.selectedTime;

    if (centerId == null ||
        employeeId == null ||
        selectedShiftId == null ||
        selectedTime == null) {
      state = state.copyWith(
          errorMessage: 'Please select a valid time slot and shift');
      return;
    }

    state = state.copyWith(
        bookTimeStatus: NetworkState.loading, errorMessage: null);

    try {
      // ✅ بنبعت 24h format عشان الـ API يحفظ AM/PM صح
      final start24 = _convertTo24Hour(selectedTime.timeStart!);
      final end24 = _convertTo24Hour(selectedTime.timeEnd!);
      final scheduleJson =
          '[{"start_time":"$start24","end_time":"$end24"}]';

      final result = await ref.read(setEmployeeScheduleUseCaseProvider)(
        centerId: centerId,
        employeeId: employeeId,
        shiftId: selectedShiftId,
        schedule: scheduleJson,
      );

      result.fold(
            (failure) => state = state.copyWith(
          bookTimeStatus: NetworkState.error,
          errorMessage: failure.message,
        ),
            (data) {
          state = state.copyWith(
            bookTimeStatus: NetworkState.success,
          );
        },
      );
    } catch (e) {
      state = state.copyWith(
        bookTimeStatus: NetworkState.error,
        errorMessage: e.toString(),
      );
    }
  }

  void selectTime(TimeScheduleModel slot) {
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