import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/utils/extension/num_extension.dart';
import '../../../../../../core/widget/ticket_widget.dart';
import '../../../../presentation/controllers/bookings_controller.dart';
import '../../../../presentation/utills/order_utils.dart';
import '../../../booking_details/presentation/widgets/booking_service_section.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class BookingCancelBody extends ConsumerWidget {
  const BookingCancelBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final order = ref.watch(bookingsControllerProvider).orderDetails;
    final firstItem = order.firstOrNull;
    final orderTypeName = OrderUtils.orderTypeName(firstItem?.orderType);
    final orderStatusLabel = OrderUtils.statusLabel(firstItem?.status);

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Sizes.size16.w,
                vertical: Sizes.size20.h,
              ),
              child: Column(
                spacing: Sizes.size10.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText.label(
                        title:
                            '${LocaleKeys.booking.tr()}: ($orderTypeName)',
                        textStyle: StylesManager.semiBold(
                          fontSize: FontManager.f12,
                          color: AppColors.black,
                        ),
                      ),
                      CustomText.label(
                        title: "#${firstItem?.number ?? ''}",
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.black,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      CustomText.label(
                        title: "${LocaleKeys.date.tr()}: ",
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.gray89,
                        ),
                      ),
                      CustomText.label(
                        title: displayDate(firstItem?.date),
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.gray89,
                        ),
                      ),
                      const Spacer(),
                      CustomText.label(
                        title: orderStatusLabel,
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.redColor,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      CustomText.label(
                        title: "${LocaleKeys.customer.tr()}: ",
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.black,
                        ),
                      ),
                      CustomText.label(
                        title: firstItem?.client ?? '',
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                   Divider(
                    color: AppColors.black,
                    height: 0,
                    thickness: .5,
                  ),
                  Row(
                    children: [
                      CustomText.label(
                        title: '${LocaleKeys.mobile_number.tr()}: ',
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.black,
                        ),
                      ),
                      CustomText.label(
                        title: ltrText(firstItem?.mobileNo ?? ''),
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                   Divider(
                    color: AppColors.black,
                    height: 0,
                    thickness: .5,
                  ),
                  SizedBox(
                    height: Sizes.size6.h,
                  ),
                  CustomText.label(
                    title: LocaleKeys.services.tr(),
                    textStyle: StylesManager.regular(
                      fontSize: FontManager.f14,
                      color: AppColors.black,
                    ),
                  ),
                  SizedBox(
                    height: Sizes.size20.h,
                  ),
                  const BookingServiceSection(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            CustomText(
                              '${LocaleKeys.payment_method.tr()}: ',
                              style: StylesManager.regular(
                                fontSize: FontManager.f14,
                                color: AppColors.black,
                              ),
                            ),
                            CustomText(
                              OrderUtils.paymentMethodLabel(firstItem?.paymentMethod),
                              style: StylesManager.semiBold(
                                fontSize: FontManager.f12,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          CustomText(
                            '${LocaleKeys.total.tr()}: ',
                            style: StylesManager.regular(
                              fontSize: FontManager.f14,
                              color: AppColors.black,
                            ),
                          ),
                          CustomText(
                            formatMoney(firstItem?.total),
                            style: StylesManager.semiBold(
                              fontSize: FontManager.f12,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        TicketWidget(
          orderStatus: firstItem?.status ?? 0,
          ticketId: firstItem?.ticketId,
          orderId: firstItem?.number,
        ),
      ],
    );
  }
}
