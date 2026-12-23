import 'package:easy_localization/easy_localization.dart';

// class ShiftTimeFormatter {
//   ShiftTimeFormatter._();
//
//   static ({String start, String end}) formatRange({
//     required String startTime,
//     required String endTime,
//     required String locale,
//     bool showAmPm = true,
//   }) {
//     final inputFormat = DateFormat('HH:mm:ss', locale);
//     final outputFormat = showAmPm
//         ? DateFormat('hh:mm a', locale)
//         : DateFormat('hh:mm', locale);
//
//     final start = inputFormat.parse(startTime);
//     final end = inputFormat.parse(endTime);
//     return (
//       start: outputFormat.format(start),
//       end: outputFormat.format(end),
//     );
//   }
// }
//

class ShiftTimeFormatter {
  ShiftTimeFormatter._();

  static ({String start, String end}) formatRange({
    required String startTime,
    required String endTime,
    required String locale,
    bool showAmPm = true,
  }) {
    final start = _parseTime(startTime);
    final end = _parseTime(endTime);

    final outputFormat = showAmPm
        ? DateFormat('hh:mm a', locale)
        : DateFormat('hh:mm', locale);

    return (
    start: outputFormat.format(start),
    end: outputFormat.format(end),
    );
  }

  static DateTime _parseTime(String value) {
    final parts = value.split(':');

    if (parts.length != 3) {
      throw FormatException(
        'Invalid time format: "$value". Expected HH:mm:ss',
      );
    }

    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    final second = int.tryParse(parts[2]);

    if (hour == null || minute == null || second == null) {
      throw FormatException(
        'Invalid time value: "$value". Expected HH:mm:ss',
      );
    }

    if (hour < 0 || hour > 23) {
      throw FormatException('Invalid hour: $hour');
    }

    if (minute < 0 || minute > 59) {
      throw FormatException('Invalid minute: $minute');
    }

    if (second < 0 || second > 59) {
      throw FormatException('Invalid second: $second');
    }

    return DateTime(
      2000,
      1,
      1,
      hour,
      minute,
      second,
    );
  }
}
