import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/widget/custom_text.dart';
import '../../../../../../generated/locale_keys.g.dart';

import '../../../../presentation/controllers/bookings_controller.dart';
import '../../../../presentation/utills/order_utils.dart';
import '../../../../presentation/widgets/home_visit_location_section.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';


class BookingInfoSection extends ConsumerWidget{
  const BookingInfoSection();

  @override
  Widget build(BuildContext context,ref) {
    final order = ref.watch(bookingsControllerProvider).orderDetails.firstOrNull;
    if (order == null) return const SizedBox.shrink();
    final orderTypeName = OrderUtils.orderTypeName(order.orderType);
    final statusLabel = OrderUtils.statusLabel(order.status);
    final statusColor =
        order.status == 1 ? AppColors.lightBlueColor : AppColors.green;
    return Column(
      children: [
        Row(
          children: [
             Expanded(
              child: CustomText(
                '${LocaleKeys.booking.tr()}: ($orderTypeName)',
                style: StylesManager.medium(
                  fontSize: FontManager.f14,
                  color: AppColors.black,
                ),
              ),
            ),
            CustomText(
              '#${order.number ?? ''}',   style: StylesManager.medium(
              fontSize: FontManager.f14,
              color: AppColors.black,
            )
            ),
          ],
        ),
         SizedBox(height: Sizes.size10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
                '${LocaleKeys.date.tr()}: ${displayDate(order.date)}',
    style: StylesManager.medium(
    fontSize: FontManager.f14,
    color: AppColors.black,
    )
            ),
            CustomText(
              statusLabel,
                style: StylesManager.medium(
                  fontSize: FontManager.f14,
                  color: statusColor,
                )
            ),
          ],
        ),SizedBox(height: Sizes.size10.h),
        Row(
          children: [
            CustomText(
             "${ LocaleKeys.customer.tr()}: ",
              style: StylesManager.medium(
                fontSize: FontManager.f14,
                color: AppColors.black,
              ),
            ),
            CustomText(
              '${order.client ?? '-'}',
              style: StylesManager.medium(
                fontSize: FontManager.f14,
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        HomeVisitLocationSection(order: order),
      ],
    );
  }
}