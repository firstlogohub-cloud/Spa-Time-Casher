import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/widget/custom_empty_view.dart';
import 'package:spatime_cashier/core/widget/custom_error_view.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/widgets/order_card.dart';
import 'package:spatime_cashier/features/settings/features/previous_bookings/presentation/controllers/previous_bookings_controller.dart';
import 'package:spatime_cashier/features/settings/features/previous_bookings/presentation/widgets/previous_bookings_order_card.dart';

import '../../../../../../core/constants/enums.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class PreviousBookingsBody extends ConsumerWidget {
  const PreviousBookingsBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(previousBookingsControllerProvider);

    // Loading
    if (state.isPreviousOrdersLoading) {
      return Center(
        child: CircularProgressIndicator(color: AppColors.primaryColor),
      );
    }

    // Error
    if (state.previousOrdersStatus == NetworkState.error) {
      return CustomErrorView(
        message: state.errorMessage,
        onRetry: () =>
            ref.read(bookingsControllerProvider.notifier).loadTodayOrders(),
      );
    }

    // Empty
    if (state.previousOrders.isEmpty) {
      return const CustomEmptyView();
    }

    // Data
    return RefreshIndicator(
      color: AppColors.primaryColor,
      onRefresh: () =>
          ref.read(previousBookingsControllerProvider.notifier).previousBookings(),
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w),
        itemCount: state.previousOrders.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) =>
            PreviousBookingsOrderCard(order: state.previousOrders[index]!),
      ),
    );
  }
}
