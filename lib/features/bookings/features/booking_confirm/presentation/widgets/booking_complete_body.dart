import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';
import 'package:spatime_cashier/core/widget/custom_elevated_button.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/core/widget/custom_text_field.dart';
import 'package:spatime_cashier/features/bookings/data/models/book_details_response_model/booking_details_response_model.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../app/router/app_route_navigator.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/utils/extension/num_extension.dart';

import '../../../../../../core/widget/ticket_widget.dart';
import '../../../../presentation/controllers/bookings_controller.dart';
import '../../../../presentation/utills/order_utils.dart';
import '../../../booking_details/presentation/widgets/booking_service_section.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class BookingCompleteBody extends ConsumerWidget {
  const BookingCompleteBody({super.key});

//   @override
//   ConsumerState<BookingConfirmBody> createState() => _BookingConfirmBodyState();
// }
//
// class _BookingConfirmBodyState extends ConsumerState<BookingConfirmBody> {
//   TextEditingController cashierCode = TextEditingController();
//   final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context,ref) {
    var order = ref.read(bookingsControllerProvider).orderDetails;
// var networkState = ref.watch(bookingsControllerProvider).status;
    var languageCode = context.locale.languageCode;
    var firstItem = order.first;
    // var secondItem = order[1];
    final orderTypeName = OrderUtils.orderTypeName(firstItem?.orderType);
    final statusLabel = OrderUtils.statusLabel(firstItem?.status);
    final labelColor = OrderUtils.labelColor(firstItem?.status);
    // final shift = ShiftTimeFormatter.formatRange(
    //   startTime: secondItem?.startTime ?? '',
    //   endTime: secondItem?.endTime ?? '',
    //   locale: languageCode,
    // );
    //
    // ref.listen(
    //   bookingsControllerProvider.select((s) => s.cashierStatus),
    //   (previous, next) {
    //     if (next == NetworkState.success) {
    //       final successMessage =
    //           ref.read(bookingsControllerProvider).successMessage;
    //       ScaffoldMessenger.of(context).showSnackBar(
    //         SnackBar(
    //           content: CustomText.label(
    //             title: successMessage ?? LocaleKeys.success.tr(),
    //             textStyle: StylesManager.medium(
    //                 fontSize: FontManager.f14, color: AppColors.whiteColor),
    //           ),
    //           backgroundColor: AppColors.primaryColor,
    //         ),
    //       );
    //       // final orderDetails = ref.read(bookingsControllerProvider).orderDetails;
    //       // AppRouterNavigator.pushTo(
    //       //   context,
    //       //   AppRoutes.bookingConfirm,
    //       //   extra: orderDetails,
    //       // );
    //       AppRouterNavigator.navigateTo(
    //         context,AppRoutes.home
    //       );
    //     ref.read(bookingsControllerProvider).orderDetails;
    //
    //     } else if (next == NetworkState.error) {
    //       final errorMsg =
    //           ref.read(bookingsControllerProvider).updateErrorMessage;
    //       ScaffoldMessenger.of(context).showSnackBar(
    //         SnackBar(
    //           content: CustomText.label(
    //             title: errorMsg ?? LocaleKeys.error.tr(),
    //             textStyle: StylesManager.medium(
    //                 fontSize: FontManager.f14, color: AppColors.whiteColor),
    //           ),
    //           backgroundColor: AppColors.redColor,
    //         ),
    //       );
    //     }
    //   },
    // );
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 8),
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
                              )),Spacer(),
                          CustomText.label(
                              title: statusLabel,
                              textStyle: StylesManager.regular(
                                fontSize: FontManager.f14,
                                color: labelColor,
                              )),
                        ],
                      ),
                      Row(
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

                      ,
                      Row(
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
                                      fontSize: FontManager.f12, color: AppColors.primaryColor),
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
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     CustomText(
                      //       LocaleKeys.client_code.tr(),
                      //       style: StylesManager.regular(
                      //           fontSize: FontManager.f14, color: AppColors.black),
                      //     ),
                      //     SizedBox(
                      //       height: Sizes.size35.h,
                      //       width: Sizes.size80.w,
                      //       child: Form(
                      //         key: _formKey,
                      //         child: CustomTextField(
                      //           borderColor: AppColors.borderColor,
                      //           textColor: AppColors.black,
                      //           fontSize: FontManager.f12,
                      //           borderRadius: 10,
                      //           borderWidth: 1,
                      //           controller: cashierCode
                      //           //,validator: (v){return 'enter cashier code';},
                      //         ),
                      //       ),
                      //     ),
                      //     CustomElevatedButton(
                      //       title: LocaleKeys.save.tr(),
                      //       onPress: () {
                      //         // _formKey.currentState!.validate()
                      //         ref
                      //                 .read(bookingsControllerProvider.notifier)
                      //                 .updateOrderCheckCashierCode(firstItem!.number!,
                      //                     cashierCode.value.text, firstItem.status!);
                      //             // : null;
                      //       },
                      //       height: Sizes.size35.h,
                      //       width: Sizes.size80.w,
                      //       fontSize: FontManager.f12,
                      //       isLoading: ref.watch(bookingsControllerProvider).isCashierLoading,
                      //       fontWeight: FontWeight.w700,
                      //       backgroundColor: AppColors.primaryColor,
                      //     ),
                      //     // CustomText(
                      //     //   firstItem?.paymentMethod=='c'?"Cash":"",
                      //     //   style: StylesManager.semiBold(
                      //     //       fontSize: FontManager.f12, color: AppColors.primaryColor),
                      //     // ),
                      //   ],
                      // ),



                    ]),
              )

              ),
        ),
        SafeArea(
          child: CustomText.label(
              title: "Order Completed",
              textStyle: StylesManager.medium(
                  fontSize: FontManager.f16, color: AppColors.gray70)),
        ),
         // TicketWidget(orderStatus: 0,)
      ],
    );
  }
}

servicesWidget(List<TodayOrder?> orderDetails, String languageCode) {
  return Column(
    children: [
      for (final item in orderDetails.skip(1))
        Padding(
          padding: EdgeInsets.only(bottom: Sizes.size16.h),
          child: ServiceEmployeeCard(
            item: item,
            languageCode: languageCode,
          ),
        ),
    ],
  );
}

