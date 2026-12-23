import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spatime_cashier/app/router/app_route_navigator.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../bookings/presentation/utills/order_utils.dart';
import '../../data/models/previous_bookings_response_model/previous_bookings_response_model.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';


class PreviousBookingsOrderCard extends StatelessWidget {
  final PreviousBookingsOrder order;

  const PreviousBookingsOrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final orderTypeName = OrderUtils.orderTypeName(order.orderType);
    final statusLabel = OrderUtils.statusLabel(order.status);
    final statusColor = OrderUtils.labelColor(order.status);
    // final statusColor = order.status == 1 ? AppColors.lightBlueColor :order.status==3?AppColors.lightBlueColor: AppColors.redColor;

    return Padding(
      padding:  EdgeInsets.symmetric(vertical: Sizes.size12.h),
      child: InkWell(onTap: ()=>AppRouterNavigator.pushTo(context, AppRoutes.previousBookingDetails, extra: order.number),
        child: Row(children: [

          Expanded(flex: 2,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: Sizes.size12.w, vertical: Sizes.size6.h),

            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors:
                    [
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
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,children: [CustomText(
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
                ),],)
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
              ),  Sizes.size8.h.verticalSpace,
              CustomText(
                statusLabel,
                style: StylesManager.medium(
                  fontSize: FontManager.f13,
                  color: statusColor,
                ),
              ),
            ],
          ),
        ),],),
      ),
    );
  }


}
