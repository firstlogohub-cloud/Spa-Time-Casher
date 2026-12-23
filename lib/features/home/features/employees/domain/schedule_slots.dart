import 'dart:convert';

import '../../../data/models/home_data_model.dart';
import '../data/models/employee_schedule_response_model/employee_schedule_response_model.dart';
import '../data/models/employee_shifts_response_model/employee_shifts_response_model.dart';

/// Length of one bookable cell in the employee schedule grid.
const Duration scheduleSlotLength = Duration(minutes: 15);

/// A shift placed on real dates. [end] is after [start]; a shift whose end
/// hour is earlier than its start hour (23:50 -> 11:50) ends the next day.
class ShiftWindow {
  final DateTime start;
  final DateTime end;
  const ShiftWindow(this.start, this.end);

  bool get isOvernight =>
      end.year != start.year || end.month != start.month || end.day != start.day;

  @override
  String toString() => 'ShiftWindow($start -> $end)';
}

/// A period in which the employee is not free (booking, block or break).
class BusyRange {
  final DateTime start;
  final DateTime end;
  const BusyRange(this.start, this.end);

  bool overlaps(DateTime from, DateTime to) =>
      from.isBefore(end) && to.isAfter(start);

  @override
  String toString() => 'BusyRange($start -> $end)';
}

class ScheduleSlot {
  final DateTime start;
  final DateTime end;

  /// The service fits before the shift ends and overlaps no busy range.
  final bool isAvailable;
  const ScheduleSlot(this.start, this.end, {required this.isAvailable});

  @override
  String toString() =>
      'ScheduleSlot(${apiTime(start)}-${apiTime(end)}, available: $isAvailable)';
}

/// Parses `HH:mm`, `HH:mm:ss`, or `hh:mm[:ss] am/pm` into minutes after
/// midnight. `24:00[:00]` is accepted as 1440 (end of day). Null if invalid.
int? minutesOfDay(String? raw) {
  final match = RegExp(
    r'^\s*(\d{1,2}):(\d{2})(?::(\d{2}))?\s*([aApP][mM])?\s*$',
  ).firstMatch(raw ?? '');
  if (match == null) return null;
  var hour = int.parse(match.group(1)!);
  final minute = int.parse(match.group(2)!);
  final period = match.group(4)?.toLowerCase();
  if (minute > 59) return null;
  if (period != null) {
    if (hour < 1 || hour > 12) return null;
    hour = hour % 12 + (period == 'pm' ? 12 : 0);
  } else if (hour > 24 || (hour == 24 && minute != 0)) {
    return null;
  }
  return hour * 60 + minute;
}

DateTime _at(DateTime day, int minutes) =>
    DateTime(day.year, day.month, day.day).add(Duration(minutes: minutes));

/// The shift [startHour]-[endHour] as it runs from [day].
///
/// Returns null when either hour is invalid, or when start == end: the
/// backend has sent `00:00 -> 00:00` and it is not confirmed whether that
/// means "no shift" or "24 hours", so it is not guessed. A 24-hour shift is
/// supported when sent explicitly as `00:00:00 -> 24:00:00`.
ShiftWindow? shiftWindowOn(DateTime day, String? startHour, String? endHour) {
  final startMinutes = minutesOfDay(startHour);
  final endMinutes = minutesOfDay(endHour);
  if (startMinutes == null || endMinutes == null) return null;
  if (startMinutes % 1440 == endMinutes % 1440 && endMinutes - startMinutes != 1440) {
    return null;
  }
  final start = _at(day, startMinutes);
  var end = _at(day, endMinutes);
  if (!end.isAfter(start)) end = end.add(const Duration(days: 1));
  return ShiftWindow(start, end);
}

/// The occurrence of the shift that is running at [now], or today's if none
/// is. For an overnight shift (23:50 -> 11:50) at 02:00, that is the one
/// that started yesterday.
ShiftWindow? currentShiftWindow(
  String? startHour,
  String? endHour,
  DateTime now,
) {
  final yesterday = shiftWindowOn(
    now.subtract(const Duration(days: 1)),
    startHour,
    endHour,
  );
  if (yesterday != null && now.isBefore(yesterday.end)) return yesterday;
  return shiftWindowOn(now, startHour, endHour);
}

DateTime? _parseDate(String? raw) {
  final match = RegExp(r'^\s*(\d{4})-(\d{2})-(\d{2})').firstMatch(raw ?? '');
  if (match == null) return null;
  return DateTime(
    int.parse(match.group(1)!),
    int.parse(match.group(2)!),
    int.parse(match.group(3)!),
  );
}

/// Places the backend's bookings and blocks on the dates of [window].
///
/// Every entry of `get_employee_schedule` counts, whatever its `shift_id`:
/// an employee cannot be in two places at once. Entries without valid times
/// are ignored. An entry with an `appointment_date` is placed on that date;
/// one without is placed on the shift's own dates. Times that fall before the
/// shift start hour of an overnight shift belong to its second day.
List<BusyRange> busyRanges(
  Iterable<EmployeeScheduleElement?> schedule,
  ShiftWindow window,
) {
  final shiftStartMinutes = window.start.hour * 60 + window.start.minute;
  final shiftDay = DateTime(window.start.year, window.start.month, window.start.day);
  final ranges = <BusyRange>[];
  for (final entry in schedule) {
    if (entry == null) continue;
    final from = minutesOfDay(entry.scheduleStartTime);
    final to = minutesOfDay(entry.scheduleEndTime);
    if (from == null || to == null) continue;

    final date = _parseDate(entry.appointmentDate) ?? shiftDay;
    var start = _at(date, from);
    if (window.isOvernight && date == shiftDay && from < shiftStartMinutes) {
      start = start.add(const Duration(days: 1));
    }
    var end = start.add(Duration(minutes: (to - from) % 1440));
    if (!end.isAfter(start)) end = start.add(scheduleSlotLength);
    ranges.add(BusyRange(start, end));
  }
  return ranges;
}

/// Splits [window] into [slotLength] cells.
///
/// A cell is available only when a service of [serviceDuration] (defaults
/// to one cell) starting there ends by the end of the shift and overlaps
/// none of [busy]. Overlap is checked on whole ranges, not only on equal
/// start times, so a 30-minute booking at 10:00 also blocks 10:15.
List<ScheduleSlot> buildScheduleSlots({
  required ShiftWindow window,
  Iterable<BusyRange> busy = const [],
  Duration slotLength = scheduleSlotLength,
  Duration? serviceDuration,
}) {
  final service = serviceDuration ?? slotLength;
  final slots = <ScheduleSlot>[];
  for (var start = window.start;
      !start.add(slotLength).isAfter(window.end);
      start = start.add(slotLength)) {
    final serviceEnd = start.add(service);
    final fits = !serviceEnd.isAfter(window.end);
    final free = !busy.any((b) => b.overlaps(start, serviceEnd));
    slots.add(ScheduleSlot(start, start.add(slotLength), isAvailable: fits && free));
  }
  return slots;
}

String _two(int v) => v.toString().padLeft(2, '0');

/// `HH:mm:ss`, the format `set_employee_schedule` and
/// `get_employee_schedule` use for `start_time` / `schedule_start_time`.
String apiTime(DateTime time) =>
    '${_two(time.hour)}:${_two(time.minute)}:${_two(time.second)}';

String _apiTimeOfMinutes(int minutes) =>
    '${_two(minutes ~/ 60 % 24)}:${_two(minutes % 60)}:00';

/// The `schedule` field of `set_employee_schedule`:
/// `[{"start_time":"18:01:00","end_time":"18:16:00"}, ...]`.
///
/// Backend contract (CashierAPIController::setEmployeeSchedule): the call
/// first DELETES every EmployeeSchedule row of the employee (customer
/// bookings included) and then inserts exactly the entries sent. So the
/// request must carry today's existing entries ([existing], from
/// get_employee_schedule, which returns only today's rows) plus the new
/// one, or those are lost. Entries without valid times (the placeholder row
/// sent when there are no bookings) are skipped; repeats are sent once.
String scheduleRequestJson(
  DateTime start,
  DateTime end, {
  Iterable<EmployeeScheduleElement?> existing = const [],
}) {
  final entries = <String, Map<String, String>>{};
  for (final entry in existing) {
    final from = minutesOfDay(entry?.scheduleStartTime);
    final to = minutesOfDay(entry?.scheduleEndTime);
    if (from == null || to == null) continue;
    final item = {
      'start_time': _apiTimeOfMinutes(from),
      'end_time': _apiTimeOfMinutes(to),
    };
    entries['${item['start_time']}-${item['end_time']}'] = item;
  }
  final item = {'start_time': apiTime(start), 'end_time': apiTime(end)};
  entries['${item['start_time']}-${item['end_time']}'] = item;
  return jsonEncode(entries.values.toList());
}

/// The shifts of `get_shifts` that [employeeId] is actually assigned to.
///
/// `get_shifts` lists every shift of the center; `get_all_employees` groups
/// employees by center shift (`{id: 383, shift_id: 385, employees: [...]}`),
/// with `employees[].center_shift_id` pointing at the group. Only the shifts
/// of the groups the employee is in are returned. If a group's shift is
/// missing from `get_shifts`, the group's own `shifts` object is used.
/// Returns an empty list when the assignment cannot be established: a
/// center shift is never assumed to apply to every employee.
List<Shift> assignedShifts({
  required int employeeId,
  int? centerShiftId,
  required HomeDataModel? homeData,
  required Iterable<Shift?> centerShifts,
}) {
  final groups = homeData?.employees?.employees ?? const <EmployeesData?>[];
  final byId = {
    for (final shift in centerShifts)
      if (shift?.id != null) shift!.id!: shift,
  };
  final result = <Shift>[];
  final seen = <int>{};
  for (final group in groups) {
    if (group == null) continue;
    final inGroup = (group.employee ?? const []).any((e) => e?.id == employeeId);
    final pointsHere =
        centerShiftId != null && group.id != null && group.id == centerShiftId;
    if (!inGroup && !pointsHere) continue;
    final shiftId = group.shiftId ?? group.shifts?.id;
    if (shiftId == null || !seen.add(shiftId)) continue;
    final shift = byId[shiftId] ??
        (group.shifts == null
            ? null
            : Shift(
                id: shiftId,
                startHour: group.shifts!.startHour,
                endHour: group.shifts!.endHour,
              ));
    if (shift != null) result.add(shift);
  }
  return result;
}
