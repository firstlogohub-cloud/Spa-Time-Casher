import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../generated/locale_keys.g.dart';

/// Backend `Ticket::$STATUS`: 1 new, 2 solved, 3 closed. Ticket statuses are
/// not order statuses: the same numbers mean different things there.
String ticketStatusLabel(int? status) {
  switch (status) {
    case 1:
      return LocaleKeys.ticket_status_new.tr();
    case 2:
      return LocaleKeys.ticket_status_solved.tr();
    case 3:
      return LocaleKeys.ticket_status_closed.tr();
    default:
      return LocaleKeys.status_unknown.tr();
  }
}

Color ticketStatusColor(int? status) {
  switch (status) {
    case 2:
      return AppColors.green;
    case 3:
      return AppColors.redColor;
    default:
      return AppColors.lightBlueColor;
  }
}
