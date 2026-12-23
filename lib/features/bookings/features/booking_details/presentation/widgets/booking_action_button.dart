
import 'package:easy_localization/easy_localization.dart';
import 'package:spatime_cashier/core/auth/session_rejection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/app/router/app_route_navigator.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/widget/custom_elevated_button.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../app/router/app_routes.dart';
import '../../../../../../core/constants/enums.dart';
import '../../../../../../core/utils/extension/num_extension.dart';
import '../../../../presentation/utills/order_utils.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class BookingActionButton extends ConsumerWidget {
  const BookingActionButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      bookingsControllerProvider.select((s) => s.updateStatus),
      (previous, next) {
        if (next == NetworkState.success) {
          final orderDetails = ref.read(bookingsControllerProvider);
          final order = orderDetails.orderDetails;
          final status = orderDetails.updatingStatus;

          ref.read(bookingsControllerProvider.notifier).resetUpdateStatus();

          // Cancel sends the rejection status 2.
          if (status == 2) {
            AppRouterNavigator.pushTo(
              context,
              AppRoutes.bookingCancel,
              extra: order.first?.number,
            );
          } else {
            AppRouterNavigator.pushTo(
              context,
              AppRoutes.bookingConfirm,
              extra: order.first?.number,
            );
          }
        } else if (next == NetworkState.error) {
          final errorMsg =
              ref.read(bookingsControllerProvider).updateErrorMessage;
          // The backend rejected the session: the cashier is taken to login.
          if (sessionRejected) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(errorMsg ?? LocaleKeys.error.tr()),
              backgroundColor: AppColors.redColor,
            ),
          );
        }
      },
    );

    final updatingStatus = ref.watch(
      bookingsControllerProvider.select((s) => s.updatingStatus),
    );

    final status = ref.watch(
      bookingsControllerProvider.select(
        (s) => s.orderDetails.firstOrNull?.status,
      ),
    );
    if (!OrderUtils.canRespond(status)) return const SizedBox.shrink();

    final isAnyUpdating = updatingStatus != null;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Sizes.size40.w),
      child: Row(
        spacing: Sizes.size16.w,
        children: [
          Expanded(
            child: CustomElevatedButton(
              height: Sizes.size33.h,
              fontSize: FontManager.f14,
              fontWeight: FontWeight.w400,
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              title: LocaleKeys.accept.tr(),
              backgroundColor: AppColors.green,
              isLoading: updatingStatus == 3,
              onPress: isAnyUpdating
                  ? null
                  : () => _updateStatus(context, ref, 3),
            ),
          ),
          Expanded(
            child: CustomElevatedButton(
              height: Sizes.size33.h,
              fontSize: FontManager.f14,
              fontWeight: FontWeight.w400,
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              backgroundColor: AppColors.redColor,
              title: LocaleKeys.cancel.tr(),
              isLoading: updatingStatus == 2,
              onPress: isAnyUpdating
                  ? null
                  : () => _updateStatus(context, ref, 2),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _updateStatus(
    BuildContext context,
    WidgetRef ref,
    int status,
  ) async {
    final orderId = ref
        .read(bookingsControllerProvider)
        .orderDetails
        .firstOrNull
        ?.number;

    if (orderId == null) return;

    await ref
        .read(bookingsControllerProvider.notifier)
        .updateOrderStatus(orderId, status);
  }
}