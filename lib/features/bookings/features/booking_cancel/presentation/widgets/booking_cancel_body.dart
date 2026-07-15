import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';
import 'package:spatime_cashier/core/widget/custom_elevated_button.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/core/widget/custom_text_field.dart';
import 'package:spatime_cashier/features/bookings/data/models/book_details_response_model/booking_details_response_model.dart';
import 'package:spatime_cashier/features/bookings/features/booking_confirm/presentation/widgets/booking_confirm_body.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/utils/extension/num_extension.dart';
import '../../../../../../core/widget/custom_avatar.dart';
import '../../../../../../core/widget/ticket_widget.dart';
import '../../../../../home/presentation/utils/time_formater.dart';
import '../../../../presentation/controllers/bookings_controller.dart';
import '../../../../presentation/utills/order_utils.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class BookingCancelBody extends ConsumerWidget {
  const BookingCancelBody({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    var order = ref.read(bookingsControllerProvider).orderDetails;
    var languageCode = context.locale.languageCode;
    var firstItem = order.first;
    //var secondItem = order[1];
    final orderTypeName = OrderUtils.orderTypeName(firstItem?.orderType);
    final orderStatusLabel = OrderUtils.statusLabel(firstItem?.status);
    // final shift = ShiftTimeFormatter.formatRange(
    //   startTime: secondItem?.startTime ?? '',
    //   endTime: secondItem?.endTime ?? '',
    //   locale: languageCode,
    // );
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size20.h),
              child: Column(
                  spacing: Sizes.size10.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText.label(
                          title:
                              '${LocaleKeys.bookings_tab.tr()}: ($orderTypeName)',
                          textStyle: StylesManager.semiBold(
                            fontSize: FontManager.f12,
                            color: AppColors.black,
                          ),
                        ),
                        CustomText.label(
                            title: "#${firstItem?.number}",
                            textStyle: StylesManager.regular(
                              fontSize: FontManager.f14,
                              color: AppColors.black,
                            )),
                      ],
                    ),
                    Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText.label(
                          title: "${LocaleKeys.date_label.tr()}: ",
                          textStyle: StylesManager.regular(
                            fontSize: FontManager.f14,
                            color: AppColors.gray89,
                          ),
                        ),
                        CustomText.label(
                            title: firstItem?.date ?? '',
                            textStyle: StylesManager.regular(
                              fontSize: FontManager.f14,
                              color: AppColors.gray89,
                            )),
                        Spacer(),
                        CustomText.label(
                            title: orderStatusLabel,
                            textStyle: StylesManager.regular(
                              fontSize: FontManager.f14,
                              color: AppColors.redColor,
                            )),
                      ],
                    ),
                    Row(
                      //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText.label(
                          title: "${LocaleKeys.client.tr()}: ",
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
                            )),
                      ],
                    ),
                    Divider(
                      color: AppColors.black,
                      height: 0,
                      thickness: .5,
                    ),
                    Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText.label(
                          title: LocaleKeys.mobile_number.tr(),
                          textStyle: StylesManager.regular(
                            fontSize: FontManager.f14,
                            color: AppColors.black,
                          ),
                        ),
                        CustomText.label(
                            title: firstItem?.mobileNo ?? '',
                            textStyle: StylesManager.regular(
                              fontSize: FontManager.f14,
                              color: AppColors.primaryColor,
                            )),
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
          servicesWidget(order, languageCode)


                    // Row(
                    //   //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     CustomText.label(
                    //       title: '${LocaleKeys.services.tr()}: ',
                    //       textStyle: StylesManager.regular(
                    //         fontSize: FontManager.f14,
                    //         color: AppColors.black,
                    //       ),
                    //     ),
                    //     CustomText.label(
                    //         title: languageCode == 'ar'
                    //             ? secondItem?.services?.name?.ar ?? ''
                    //             : secondItem?.services?.name?.en ?? '',
                    //         textStyle: StylesManager.regular(
                    //           fontSize: FontManager.f14,
                    //           color: AppColors.primaryColor,
                    //         )),
                    //   ],
                    // ),
                    // SizedBox(
                    //   height: Sizes.size10.h,
                    // ),
                    // Row(
                    //   crossAxisAlignment: CrossAxisAlignment.start,
                    //   children: [
                    //     CustomAvatar(
                    //       imageUrl: secondItem?.employees?.photoUrl,
                    //       width: 50,
                    //       height: 50,
                    //       radius: 10,
                    //     ),
                    //     SizedBox(width: Sizes.size12.w),
                    //     Expanded(
                    //       child: Column(
                    //         crossAxisAlignment: CrossAxisAlignment.start,
                    //         children: [
                    //           Row(
                    //             children: [
                    //               CustomText(
                    //                 "${LocaleKeys.specialist.tr()}: ",
                    //                 style: StylesManager.regular(
                    //                     fontSize: FontManager.f13, color: AppColors.black),
                    //               ),
                    //               // SizedBox(width: 8),
                    //               CustomText(
                    //                   languageCode == 'ar'
                    //                       ? secondItem?.employees?.name?.ar ?? ''
                    //                       : secondItem?.employees?.name?.en ?? '',
                    //                   style: StylesManager.regular(
                    //                       fontSize: FontManager.f13,
                    //                       color: AppColors.primaryColor)),
                    //             ],
                    //           ),
                    //           SizedBox(height: Sizes.size10.h),
                    //           Row(
                    //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //             children: [
                    //               CustomText(LocaleKeys.time.tr(),
                    //                   style: StylesManager.medium(
                    //                       fontSize: FontManager.f13,
                    //                       color: AppColors.black)),
                    //               //SizedBox(width: Sizes.size20.w),
                    //               CustomText(shift.start,
                    //                   style: StylesManager.medium(
                    //                       fontSize: FontManager.f13,
                    //                       color: AppColors.primaryColor)),
                    //
                    //               //SizedBox(width: 12),
                    //               CustomText(LocaleKeys.until.tr(),
                    //                   style: StylesManager.medium(
                    //                       fontSize: FontManager.f13,
                    //                       color: AppColors.black)),
                    //               //SizedBox(width: 12),
                    //               CustomText(shift.end,
                    //                   style: StylesManager.medium(
                    //                       fontSize: FontManager.f13,
                    //                       color: AppColors.primaryColor)),
                    //             ],
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    // Divider(
                    //   color: AppColors.black,
                    //   height: 0,
                    //   thickness: .5,
                    // ),
                    // SizedBox(
                    //   height: Sizes.size5.h,
                    // ),
                    ,Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              CustomText(
                                LocaleKeys.payment_method.tr(),
                                style: StylesManager.regular(
                                    fontSize: FontManager.f14, color: AppColors.black),
                              ),
                              CustomText(
                                firstItem?.paymentMethod == 'c'
                                    ? LocaleKeys.cash.tr()
                                    : "",
                                style: StylesManager.semiBold(
                                    fontSize: FontManager.f12,
                                    color: AppColors.primaryColor),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            CustomText(
                              LocaleKeys.total.tr(),
                              style: StylesManager.regular(
                                  fontSize: FontManager.f14, color: AppColors.black),
                            ),
                            CustomText(
                              "${firstItem?.total} SR" ?? '',
                              style: StylesManager.semiBold(
                                  fontSize: FontManager.f12, color: AppColors.primaryColor),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ]),
            ),
          ),
        ),
        TicketWidget(orderStatus: firstItem?.status ?? 0,)
      ],
    );
  }
}
