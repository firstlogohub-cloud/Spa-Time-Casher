import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/models/localization_model.dart';
import '../../../../../../generated/locale_keys.g.dart';
import '../../../../presentation/utills/order_utils.dart';
import '../../data/models/quick_requests_response_model/quick_requests_response_model.dart';

class QuickRequestFormatter {
  QuickRequestFormatter._();

  /// `request.status` once the customer has paid — awaiting booking confirmation.
  static const String _awaitingConfirmation = 'awaiting_confirmation';

  static final DateFormat _apiFormat = DateFormat('yyyy-MM-dd HH:mm', 'en');

  static DateTime? parse(String? value) {
    if (value == null || value.isEmpty) return null;
    try {
      return _apiFormat.parse(value);
    } catch (_) {
      return null;
    }
  }

  static String dateTime(BuildContext context, String? value) {
    final parsed = parse(value);
    if (parsed == null) return value ?? '-';
    final now = DateTime.now();
    final isToday = parsed.year == now.year &&
        parsed.month == now.month &&
        parsed.day == now.day;
    final time = _formatTime(context, parsed);
    if (isToday) return time;
    final day = DateFormat('EEE d MMM', context.locale.languageCode).format(parsed);
    return '$day · $time';
  }

  static String time(BuildContext context, String? value) {
    final parsed = parse(value);
    if (parsed == null) return value ?? '-';
    return _formatTime(context, parsed);
  }

  static String _formatTime(BuildContext context, DateTime value) {
    final digits = DateFormat('hh:mm', 'en').format(value);
    final marker = DateFormat('a', context.locale.toString()).format(value);
    return '$digits $marker';
  }

  static String window(BuildContext context, QuickRequestModel request) {
    return LocaleKeys.working_hours_range.tr(namedArgs: {
      'from': dateTime(context, request.windowStart?.datetime),
      'to': time(context, request.windowEnd?.datetime),
    });
  }

  static String serviceTitle(BuildContext context, QuickRequestModel request) {
    final name = localizedName(context, request.category?.name);
    final duration = request.duration;
    if (duration == null) return name;
    return '$name · ${minutesText(duration)}';
  }

  static String? currency(String? serverCurrency) {
    final value = serverCurrency?.trim();
    if (value == null || value.isEmpty) return null;
    if (value.toUpperCase() == 'SAR') return LocaleKeys.sar.tr();
    return value;
  }

  static String amount(double value) =>
      value % 1 == 0 ? value.toInt().toString() : value.toStringAsFixed(2);

  static String money(double? value, String? currencyLabel) {
    if (value == null) return '-';
    final text = formatAmount(value);
    return currencyLabel == null ? text : '$text $currencyLabel';
  }

  static String distance(double? km) {
    if (km == null) return '-';
    return LocaleKeys.quick_km_from_center.tr(args: [km.toStringAsFixed(1)]);
  }

  static String localizedName(BuildContext context, LocalizationModel? name) {
    final isArabic = context.locale.languageCode == 'ar';
    final value = isArabic ? (name?.ar ?? name?.en) : (name?.en ?? name?.ar);
    return (value == null || value.isEmpty) ? '-' : value;
  }

  static bool isAwaitingConfirmation(QuickRequestModel request) =>
      request.status?.toLowerCase() == _awaitingConfirmation;

  static bool canConfirm(QuickRequestModel request) {
    if (!isAwaitingConfirmation(request)) return false;
    final selected = request.selectedOffer?.id;
    final mine = request.myOffer?.id;
    return selected == null || mine == null || selected == mine;
  }

  static const _inactiveOfferMarkers = [
    'withdraw',
    'reject',
    'cancel',
    'expire',
    'declin',
  ];

  static bool _isActiveOffer(QuickRequestOfferModel? offer) {
    if (offer == null) return false;
    final status = offer.status?.toLowerCase().trim() ?? '';
    return !_inactiveOfferMarkers.any(status.contains);
  }

  static bool isOfferSent(QuickRequestModel request) {
    if (isAwaitingConfirmation(request)) return false;
    return _isActiveOffer(request.myOffer) ||
        request.status == 'offered' ||
        request.status == 'sent';
  }

  static bool canWithdraw(QuickRequestModel request) {
    if (isAwaitingConfirmation(request)) return false;
    if (!_isActiveOffer(request.myOffer)) return false;
    final secondsLeft = request.secondsLeft;
    return secondsLeft == null || secondsLeft > 0;
  }

  static bool canIgnore(QuickRequestModel request) => canPrice(request);

  static bool canPrice(QuickRequestModel request) {
    if (isAwaitingConfirmation(request)) return false;
    if (isOfferSent(request)) return false;
    final secondsLeft = request.secondsLeft;
    if (secondsLeft != null && secondsLeft <= 0) return false;
    if (request.canPrice != null) return request.canPrice!;
    final status = request.status?.toLowerCase();
    return status == 'collecting_offers' ||
        status == 'pending' ||
        status == 'new' ||
        status == 'waiting_price' ||
        status == 'waiting' ||
        status == 'active';
  }

  static ({String label, Color color, Color background}) chip(
      QuickRequestModel request) {
    if (isAwaitingConfirmation(request)) {
      return (
        label: LocaleKeys.quick_awaiting_confirmation.tr(),
        color: AppColors.thirdPrimaryColor,
        background: AppColors.thirdPrimaryColor.withValues(alpha: 0.10),
      );
    }
    if (isOfferSent(request)) {
      return (
        label: LocaleKeys.quick_offer_sent.tr(),
        color: AppColors.primaryColor,
        background: AppColors.primaryColor.withValues(alpha: 0.08),
      );
    }
    if (canPrice(request)) {
      return (
        label: LocaleKeys.quick_awaiting_price.tr(),
        color: AppColors.darkYellow,
        background: AppColors.yellow.withValues(alpha: 0.18),
      );
    }
    return (
      label: LocaleKeys.quick_closed.tr(),
      color: AppColors.gray70,
      background: AppColors.edGrayColor,
    );
  }
}