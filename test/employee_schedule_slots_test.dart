// Shift assignment and slot availability, from the data the backend sends.
//
// get_all_employees (center 278), as logged:
//   group 383 -> shift 385 (09:01-21:02) with employee 853
//   group 384 -> shift 386 (23:50-11:50) with no employees
// Backend (CashierAPIController::getEmployeeSchedule) resolves an
// employee's shift as employee.center_shift_id -> center_shifts.shift_id.
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/features/home/data/models/home_data_model.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/employee_schedule_response_model/employee_schedule_response_model.dart';
import 'package:spatime_cashier/features/home/features/employees/data/models/employee_shifts_response_model/employee_shifts_response_model.dart';
import 'package:spatime_cashier/features/home/features/employees/domain/schedule_slots.dart';

final homeData = HomeDataModel.fromJson({
  'employees': {
    'employees': [
      {
        'id': 383,
        'shift_id': 385,
        'employees': [
          {'id': 853, 'center_shift_id': 383, 'photo': '', 'photo_url': null},
        ],
        'shifts': {'id': 385, 'start_hour': '09:01:00', 'end_hour': '21:02:00'},
      },
      {
        'id': 384,
        'shift_id': 386,
        'employees': [],
        'shifts': {'id': 386, 'start_hour': '23:50:00', 'end_hour': '11:50:00'},
      },
    ],
  },
  'code': 803,
});

const centerShifts = [
  Shift(id: 385, startHour: '09:01:00', endHour: '21:02:00'),
  Shift(id: 386, startHour: '23:50:00', endHour: '11:50:00'),
];

EmployeeScheduleElement booking(String from, String to, {String? date}) =>
    EmployeeScheduleElement(
      scheduleStartTime: from,
      scheduleEndTime: to,
      appointmentDate: date,
    );

final day = DateTime(2026, 11, 4);

void main() {
  group('shift assignment', () {
    test('employee 853 gets only shift 385, not every center shift', () {
      final shifts = assignedShifts(
        employeeId: 853,
        centerShiftId: 383,
        homeData: homeData,
        centerShifts: centerShifts,
      );
      expect(shifts.map((s) => s.id), [385]);
    });

    test('an employee in no group gets no shift (never all center shifts)',
        () {
      expect(
        assignedShifts(
          employeeId: 999,
          homeData: homeData,
          centerShifts: centerShifts,
        ),
        isEmpty,
      );
    });

    test('without get_all_employees data no shift is assumed', () {
      expect(
        assignedShifts(
          employeeId: 853,
          centerShiftId: 383,
          homeData: null,
          centerShifts: centerShifts,
        ),
        isEmpty,
      );
    });

    test('center_shift_id alone is enough to find the group', () {
      final shifts = assignedShifts(
        employeeId: 900,
        centerShiftId: 384,
        homeData: homeData,
        centerShifts: centerShifts,
      );
      expect(shifts.map((s) => s.id), [386]);
    });

    test('a group shift missing from get_shifts is taken from the group', () {
      final shifts = assignedShifts(
        employeeId: 853,
        homeData: homeData,
        centerShifts: const [],
      );
      expect(shifts.single.id, 385);
      expect(shifts.single.startHour, '09:01:00');
      expect(shifts.single.endHour, '21:02:00');
    });
  });

  group('shift window', () {
    test('09:01 -> 21:02 stays on one day', () {
      final w = shiftWindowOn(day, '09:01:00', '21:02:00')!;
      expect(w.start, DateTime(2026, 11, 4, 9, 1));
      expect(w.end, DateTime(2026, 11, 4, 21, 2));
      expect(w.isOvernight, isFalse);
    });

    test('23:50 -> 11:50 is a 12-hour shift ending the next day', () {
      final w = shiftWindowOn(day, '23:50:00', '11:50:00')!;
      expect(w.start, DateTime(2026, 11, 4, 23, 50));
      expect(w.end, DateTime(2026, 11, 5, 11, 50));
      expect(w.end.difference(w.start), const Duration(hours: 12));
      expect(w.isOvernight, isTrue);
    });

    test('a shift ending at midnight ends at 00:00 of the next day', () {
      final w = shiftWindowOn(day, '18:00:00', '00:00:00')!;
      expect(w.end, DateTime(2026, 11, 5));
    });

    test('an explicit 24-hour shift (00:00 -> 24:00) has 96 slots', () {
      final w = shiftWindowOn(day, '00:00:00', '24:00:00')!;
      expect(w.end.difference(w.start), const Duration(hours: 24));
      expect(buildScheduleSlots(window: w), hasLength(96));
    });

    test('start == end is not guessed as 24h (unconfirmed with backend)', () {
      expect(shiftWindowOn(day, '00:00:00', '00:00:00'), isNull);
    });

    test('invalid hours give no window', () {
      expect(shiftWindowOn(day, null, '10:00:00'), isNull);
      expect(shiftWindowOn(day, '25:00:00', '10:00:00'), isNull);
    });

    test('at 02:00 the running overnight shift is the one from yesterday', () {
      final w = currentShiftWindow(
        '23:50:00',
        '11:50:00',
        DateTime(2026, 11, 5, 2),
      )!;
      expect(w.start, DateTime(2026, 11, 4, 23, 50));
      expect(w.end, DateTime(2026, 11, 5, 11, 50));
    });

    test('at 13:00 the next overnight shift (tonight) is shown', () {
      final w = currentShiftWindow(
        '23:50:00',
        '11:50:00',
        DateTime(2026, 11, 5, 13),
      )!;
      expect(w.start, DateTime(2026, 11, 5, 23, 50));
    });
  });

  group('slots', () {
    final window = shiftWindowOn(day, '09:01:00', '21:02:00')!;

    ScheduleSlot at(List<ScheduleSlot> slots, int h, int m) =>
        slots.firstWhere((s) => s.start == DateTime(2026, 11, 4, h, m));

    test('15-minute grid from the shift start; no slot runs past the end', () {
      final slots = buildScheduleSlots(window: window);
      expect(slots.first.start, DateTime(2026, 11, 4, 9, 1));
      expect(slots.last.start, DateTime(2026, 11, 4, 20, 46));
      expect(slots.last.end, DateTime(2026, 11, 4, 21, 1));
      expect(slots.every((s) => !s.end.isAfter(window.end)), isTrue);
    });

    test('a 30-minute booking blocks every slot it overlaps, not just the '
        'one with the same start', () {
      final slots = buildScheduleSlots(
        window: window,
        busy: busyRanges([booking('10:01:00', '10:31:00')], window),
      );
      expect(at(slots, 9, 46).isAvailable, isTrue);
      expect(at(slots, 10, 1).isAvailable, isFalse);
      expect(at(slots, 10, 16).isAvailable, isFalse);
      expect(at(slots, 10, 31).isAvailable, isTrue);
    });

    test('a booking that does not start on the grid still blocks', () {
      final slots = buildScheduleSlots(
        window: window,
        busy: busyRanges([booking('18:05:00', '18:20:00')], window),
      );
      expect(at(slots, 18, 1).isAvailable, isFalse);
      expect(at(slots, 18, 16).isAvailable, isFalse);
      expect(at(slots, 18, 31).isAvailable, isTrue);
    });

    test('the service duration counts: a 60-minute service cannot start in '
        'the last hour or run into a booking', () {
      final slots = buildScheduleSlots(
        window: window,
        busy: busyRanges([booking('12:01:00', '12:16:00')], window),
        serviceDuration: const Duration(minutes: 60),
      );
      expect(at(slots, 11, 1).isAvailable, isTrue); // ends 12:01
      expect(at(slots, 11, 16).isAvailable, isFalse); // runs into 12:01
      expect(at(slots, 19, 46).isAvailable, isTrue); // ends 20:46
      expect(at(slots, 20, 16).isAvailable, isFalse); // would end 21:16
    });

    test('blocks and breaks from any shift count as busy', () {
      final slots = buildScheduleSlots(
        window: window,
        busy: busyRanges([
          const EmployeeScheduleElement(
            scheduleStartTime: '13:01:00',
            scheduleEndTime: '14:01:00',
            isBlock: 1,
            shiftId: 999,
          ),
        ], window),
      );
      expect(at(slots, 13, 31).isAvailable, isFalse);
      expect(at(slots, 14, 1).isAvailable, isTrue);
    });

    test('the "no bookings" placeholder row (null times) blocks nothing', () {
      final parsed = EmployeeScheduleResponseModel.fromJson({
        'employee_schedule': {
          'employee_schedule': [
            {
              'center_id': 278,
              'emp_id': 853,
              'schedule_start_time': null,
              'schedule_end_time': null,
              'shift_start_time': '09:01:00',
              'shift_end_time': '21:02:00',
            },
          ],
        },
        'code': 601,
      });
      final busy =
          busyRanges(parsed.employeeSchedule!.employeeSchedule!, window);
      expect(busy, isEmpty);
    });

    test('bookings on another date do not block today', () {
      final slots = buildScheduleSlots(
        window: window,
        busy: busyRanges(
          [booking('10:01:00', '10:16:00', date: '2026-11-03')],
          window,
        ),
      );
      expect(at(slots, 10, 1).isAvailable, isTrue);
    });

    test('overnight: a booking after midnight blocks the second day only', () {
      final night = shiftWindowOn(day, '23:50:00', '11:50:00')!;
      final slots = buildScheduleSlots(
        window: night,
        busy: busyRanges(
          [booking('01:05:00', '01:20:00', date: '2026-11-04')],
          night,
        ),
      );
      final blocked = slots.where((s) => !s.isAvailable).map((s) => s.start);
      expect(blocked, [DateTime(2026, 11, 5, 1, 5)]);
      expect(slots.first.start, DateTime(2026, 11, 4, 23, 50));
      expect(slots.last.end, DateTime(2026, 11, 5, 11, 50));
    });

    test('a booking that crosses midnight is handled', () {
      final night = shiftWindowOn(day, '23:50:00', '11:50:00')!;
      final busy = busyRanges([booking('23:50:00', '00:20:00')], night);
      expect(busy.single.start, DateTime(2026, 11, 4, 23, 50));
      expect(busy.single.end, DateTime(2026, 11, 5, 0, 20));
    });
  });

  group('set_employee_schedule body', () {
    test('keeps the backend format exactly', () {
      expect(
        scheduleRequestJson(
          DateTime(2026, 11, 4, 18, 1),
          DateTime(2026, 11, 4, 18, 16),
        ),
        '[{"start_time":"18:01:00","end_time":"18:16:00"}]',
      );
    });

    test('carries today\'s existing entries (the call replaces the whole '
        'schedule), skipping the placeholder row and repeats', () {
      final body = jsonDecode(scheduleRequestJson(
        DateTime(2026, 11, 4, 18, 1),
        DateTime(2026, 11, 4, 18, 16),
        existing: [
          booking('10:01:00', '10:31:00'),
          booking('10:01:00', '10:31:00'),
          const EmployeeScheduleElement(),
          booking('18:01:00', '18:16:00'),
        ],
      ));
      expect(body, [
        {'start_time': '10:01:00', 'end_time': '10:31:00'},
        {'start_time': '18:01:00', 'end_time': '18:16:00'},
      ]);
    });
  });
}
