import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  String toReadableString() {
    return DateFormat('yyyy-MM-dd').format(this);
  }
}