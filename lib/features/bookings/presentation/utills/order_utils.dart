import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../generated/locale_keys.g.dart';
  class OrderUtils {
static String orderTypeName(String? type) {
  switch (type) {
    case 'h':
      return LocaleKeys.order_type_home.tr();
    case 'c':
      return LocaleKeys.order_type_salon.tr();
    default:
      return type ?? '-';
  }
}

static Color labelColor(int? status) {
  switch (status) {
    case 1:
      return AppColors.lightBlueColor;
    // case 2:
    //   return LocaleKeys.status_cancelled.tr();
    case 3:
      return AppColors.lightBlueColor;
    case 5:
      return AppColors.green;
    case 6:
      return AppColors.redColor;
    default:
      return Colors.black;
  }
}

static String statusLabel(int? status) {
  switch (status) {
    case 1:
      return LocaleKeys.status_pending.tr();
    case 2:
      return LocaleKeys.status_cancelled.tr();
    case 3:
      return LocaleKeys.status_pending.tr();
    case 5:
      return "Completed";
    case 6:
      return LocaleKeys.status_cancelled.tr();
    default:
      return '-';
  }
}
  }