import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/core/widget/custom_app_bar.dart';
import 'package:spatime_cashier/core/widget/custom_empty_view.dart';
import 'package:spatime_cashier/core/widget/custom_error_view.dart';
import 'package:spatime_cashier/features/settings/features/previous_bookings/presentation/screens/previous_booking_details_body.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../bookings/presentation/controllers/bookings_controller.dart';

class PreviousBookingDetailsScreen extends ConsumerStatefulWidget {
  final int orderId;
  const PreviousBookingDetailsScreen({super.key, required this.orderId});

  @override
  ConsumerState<PreviousBookingDetailsScreen> createState() =>
      _PreviousBookingDetailsScreenState();
}

class _PreviousBookingDetailsScreenState
    extends ConsumerState<PreviousBookingDetailsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref
        .read(bookingsControllerProvider.notifier)
        .loadOrderDetails(widget.orderId, forceRefresh: true));
  }

  @override
  Widget build(BuildContext context) {
    final bookingsState = ref.watch(bookingsControllerProvider);
    final status = bookingsState.detailsStatus;

    Widget body;
    if (status == NetworkState.error) {
      body = CustomErrorView(
        message: bookingsState.errorMessage,
        onRetry: () => ref
            .read(bookingsControllerProvider.notifier)
            .loadOrderDetails(widget.orderId, forceRefresh: true),
      );
    } else if (status == NetworkState.loading || status == NetworkState.idle) {
      body = Center(
        child: CircularProgressIndicator(color: AppColors.primaryColor),
      );
    } else if (bookingsState.orderDetails.isEmpty) {
      body = const CustomEmptyView();
    } else {
      body = const PreviousBookingDetailsBody();
    }

    return Scaffold(
        backgroundColor: AppColors.edGrayColor,
        appBar: CustomAppBar(
            title: LocaleKeys.booking.tr(), leading: const BackButton()),
        body: body);
  }
}

