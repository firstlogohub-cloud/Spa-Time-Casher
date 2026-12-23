import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/core/widget/custom_app_bar.dart';
import 'package:spatime_cashier/core/widget/custom_empty_view.dart';
import 'package:spatime_cashier/core/widget/custom_error_view.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../core/utils/extension/num_extension.dart';
import '../widgets/booking_details_body.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class BookingDetailsScreen extends ConsumerStatefulWidget {
  final int orderId;
  const BookingDetailsScreen({super.key, required this.orderId});

  @override
  ConsumerState<BookingDetailsScreen> createState() =>
      _BookingDetailsScreenState();
}

class _BookingDetailsScreenState extends ConsumerState<BookingDetailsScreen> {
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
      body = const BookingDetailsBody();
    }

    return Scaffold(
      backgroundColor: AppColors.edGrayColor,
      appBar: CustomAppBar(
        title: LocaleKeys.new_booking.tr(),
        leading: BackButton(),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w),
        child: Center(child: body),
      ),
    );
  }
}
