import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spatime_cashier/app/router/app_route_navigator.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../data/models/today_order_response_model/today_bookings_response_model.dart';
import '../utills/order_utils.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;

  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final orderTypeName = OrderUtils.orderTypeName(order.orderType);
    final statusLabel = OrderUtils.statusLabel(order.status);
    final statusColor = OrderUtils.labelColor(order.status);
    // final statusColor = order.status == 1
    //     ? AppColors.lightBlueColor
    //     : order.status == 3
    //         ? AppColors.lightBlueColor
    //         : AppColors.redColor;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: Sizes.size12.h),
      child: Consumer(builder: (context, ref, child) {
        return InkWell(
          onTap: () {
            if (order.number == null) return;
            // A list reload can replace this card while the booking is open,
            // so the notifier is read now and not after coming back.
            final notifier = ref.read(bookingsControllerProvider.notifier);
            notifier.selectOrderId(order.number!);

            final pushFuture = order.status == 6
                ? AppRouterNavigator.pushTo(context, AppRoutes.bookingCancel,
                    extra: order.number)
                : order.status == 3
                    ? AppRouterNavigator.pushTo(
                        context, AppRoutes.bookingConfirm, extra: order.number)
                    : order.status == 5
                        ? AppRouterNavigator.pushTo(
                            context, AppRoutes.bookingComplete,
                            extra: order.number)
                        : AppRouterNavigator.pushTo(
                            context, AppRoutes.bookingDetails,
                            extra: order.number);

            pushFuture.then((_) {
              notifier.loadTodayOrders(forceRefresh: true);
            });
          },
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding:
                          EdgeInsets.symmetric(horizontal: Sizes.size12.w, vertical: Sizes.size6.h),
                      decoration: BoxDecoration(
                          gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          AppColors.thirdPrimaryColor,
                          AppColors.secondPrimaryColor,
                          AppColors.primaryColor,
                        ],
                      )),
                      child: CustomText(
                        '${LocaleKeys.customer.tr()}: ${order.client ?? '-'}',
                        style: StylesManager.medium(
                          fontSize: FontManager.f14,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ),
                    Sizes.size8.h.verticalSpace,
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      spacing: Sizes.size8.w,
                      children: [
                        CustomText(
                          '${LocaleKeys.booking.tr()}: ($orderTypeName)',
                          style: StylesManager.regular(
                            fontSize: FontManager.f13,
                            color: AppColors.black,
                          ),
                        ),
                        // SizedBox(width: Sizes.size12.w),
                        CustomText(
                          '${LocaleKeys.date.tr()}: ${displayDate(order.date)}',
                          style: StylesManager.regular(
                            fontSize: FontManager.f13,
                            color: AppColors.black,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    CustomText(
                      '#${order.number ?? ''}',
                      style: StylesManager.medium(
                        fontSize: FontManager.f14,
                        color: AppColors.black,
                      ),
                    ),
                    Sizes.size8.h.verticalSpace,
                    CustomText(
                      statusLabel,
                      style: StylesManager.medium(
                        fontSize: FontManager.f13,
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
