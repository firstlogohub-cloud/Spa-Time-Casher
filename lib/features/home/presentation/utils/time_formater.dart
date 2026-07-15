import 'package:easy_localization/easy_localization.dart';

class ShiftTimeFormatter {
  ShiftTimeFormatter._();

  static ({String start, String end}) formatRange({
    required String startTime,
    required String endTime,
    required String locale,
    bool showAmPm = true,
  }) {
    final inputFormat = DateFormat('HH:mm:ss', locale);
    final outputFormat = showAmPm
        ? DateFormat('hh:mm a', locale)
        : DateFormat('hh:mm', locale);

    final start = inputFormat.parse(startTime);
    final end = inputFormat.parse(endTime);
    return (
      start: outputFormat.format(start),
      end: outputFormat.format(end),
    );
  }
}
