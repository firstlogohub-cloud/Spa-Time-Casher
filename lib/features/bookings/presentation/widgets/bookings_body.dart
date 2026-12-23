import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/widget/custom_empty_view.dart';
import 'package:spatime_cashier/core/widget/custom_error_view.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/widgets/order_card.dart';

import '../../../../core/constants/enums.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class BookingsBody extends ConsumerWidget {
  const BookingsBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only what the list shows: details traffic must not rebuild it.
    final state = ref.watch(
      bookingsControllerProvider.select(
        (s) => (
          isOrdersLoading: s.isOrdersLoading,
          ordersStatus: s.ordersStatus,
          errorMessage: s.errorMessage,
          orders: s.orders,
        ),
      ),
    );

    // Loading / initial idle
    if (state.isOrdersLoading || state.ordersStatus == NetworkState.idle) {
      return Center(
        child: CircularProgressIndicator(color: AppColors.primaryColor),
      );
    }

    // Error
    if (state.ordersStatus == NetworkState.error) {
      return CustomErrorView(
        message: state.errorMessage,
        onRetry: () => ref
            .read(bookingsControllerProvider.notifier)
            .loadTodayOrders(forceRefresh: true),
      );
    }

    // Empty
    if (state.orders.isEmpty) {
      return RefreshIndicator(
        color: AppColors.primaryColor,
        onRefresh: () => ref
            .read(bookingsControllerProvider.notifier)
            .loadTodayOrders(forceRefresh: true),
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: SizedBox(
              height: constraints.maxHeight,
              child: const CustomEmptyView(),
            ),
          ),
        ),
      );
    }

    // Data
    return RefreshIndicator(
      color: AppColors.primaryColor,
      onRefresh: () => ref
          .read(bookingsControllerProvider.notifier)
          .loadTodayOrders(forceRefresh: true),
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w),
        itemCount: state.orders.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) =>
            OrderCard(order: state.orders[index]),
      ),
    );
  }
}
