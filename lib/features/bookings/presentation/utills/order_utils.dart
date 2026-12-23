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
      return LocaleKeys.order_type_center.tr();
    default:
      return type ?? '-';
  }
}

/// Accept and Cancel apply only to a booking still waiting for an answer.
/// The backend counts status 4 as already approved, and 2, 6, 7 and 5 as closed.
static bool canRespond(int? status) => status == 1;

/// The cashier code completes an accepted booking.
static bool canComplete(int? status) => status == 3;

static Color labelColor(int? status) {
  switch (status) {
    case 1:
      return AppColors.lightBlueColor;
    // case 2:
    //   return LocaleKeys.booking_status_cancelled.tr();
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
      return LocaleKeys.booking_status_pending.tr();
    case 2:
      return LocaleKeys.booking_status_rejected.tr();
    case 3:
      return LocaleKeys.booking_status_accepted.tr();
    case 4:
      return LocaleKeys.booking_status_paid.tr();
    case 5:
      return LocaleKeys.booking_status_completed.tr();
    case 6:
      return LocaleKeys.booking_status_cancelled.tr();
    case 7:
      return LocaleKeys.booking_status_refunded.tr();
    default:
      return LocaleKeys.status_unknown.tr();
  }
}

/// Backend codes: c cash, r credit, w wallet, m mada.
static String paymentMethodLabel(String? code) {
  switch (code) {
    case 'c':
      return LocaleKeys.cash.tr();
    case 'r':
      return LocaleKeys.credit_card.tr();
    case 'w':
      return LocaleKeys.wallet.tr();
    case 'm':
      return LocaleKeys.mada.tr();
    default:
      return LocaleKeys.payment_method_unavailable.tr();
  }
}
  }