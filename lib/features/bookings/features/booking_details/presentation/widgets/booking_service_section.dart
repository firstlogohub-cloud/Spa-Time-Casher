
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/core/widget/custom_avatar.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/theme/styles_manager.dart';
import '../../../../../../core/utils/extension/num_extension.dart';
import '../../../../../../core/widget/custom_text.dart';
import '../../../../../home/presentation/utils/time_formater.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';
//
// class BookingServiceSection extends ConsumerWidget {
//   const BookingServiceSection({super.key});
//
//   @override
//   Widget build(BuildContext context, ref) {
//     // var orderDetails =
//     //     ref.read(bookingsControllerProvider).orderDetails[1];
//     var orderDetails2 =
//     ref.read(bookingsControllerProvider).orderDetails;
//     // var services = orderDetails ?.services;
//     // var employee = orderDetails;
//     var languageCode = context.locale.languageCode;
//     // final shift = ShiftTimeFormatter.formatRange(
//     //   startTime: employee?.startTime ?? '',
//     //   endTime: employee?.endTime ?? '',
//     //   locale: languageCode,
//     // );
//     for(var i=1;i<orderDetails2.length;i++){
//       var services = orderDetails2[i] ?.services;
//
//       var employee = orderDetails2[i];
//       final shift = ShiftTimeFormatter.formatRange(
//         startTime: employee?.startTime ?? '',
//         endTime: employee?.endTime ?? '',
//         locale: languageCode,
//       );
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Row(
//           children: [
//             CustomText("${LocaleKeys.services.tr()}: ",
//                 style: StylesManager.medium(
//                     fontSize: FontManager.f13, color: AppColors.black)),
//             CustomText(
//                 languageCode == 'ar'
//                     ? services?.name?.ar ?? ''
//                     : services?.name?.en ?? '',
//                 style: StylesManager.medium(
//                     fontSize: FontManager.f13, color: AppColors.primaryColor)),
//           ],
//         ),
//         SizedBox(
//           height: Sizes.size8.h,
//         ),
//         Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CustomAvatar(
//               imageUrl: employee?.employees?.photoUrl,
//               width: 50,
//               height: 50,
//               radius: 10,
//             ),
//             SizedBox(width: Sizes.size12.w),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       CustomText(
//                         "${LocaleKeys.specialist.tr()}: ",
//                         style: StylesManager.regular(
//                             fontSize: FontManager.f13, color: AppColors.black),
//                       ),
//                       // SizedBox(width: 8),
//                       CustomText(
//                           languageCode == 'ar'
//                               ? employee?.employees?.name?.ar ?? ''
//                               : employee?.employees?.name?.en ?? '',
//                           style: StylesManager.regular(
//                               fontSize: FontManager.f13, color: AppColors.primaryColor)),
//                     ],
//                   ),
//                   SizedBox(height: Sizes.size10.h),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       CustomText(LocaleKeys.time.tr(),
//                           style: StylesManager.medium(
//                               fontSize: FontManager.f13, color: AppColors.black)),
//                       //SizedBox(width: Sizes.size20.w),
//                       CustomText(shift.start,
//                           style: StylesManager.medium(
//                               fontSize: FontManager.f13, color: AppColors.primaryColor)),
//
//                       //SizedBox(width: 12),
//                       CustomText(LocaleKeys.until.tr(),
//                           style: StylesManager.medium(
//                               fontSize: FontManager.f13, color: AppColors.black)),
//                       //SizedBox(width: 12),
//                       CustomText(shift.end,
//                           style: StylesManager.medium(
//                               fontSize: FontManager.f13, color: AppColors.primaryColor)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         )
//       ],
//     );}
//   }
// }
class BookingServiceSection extends ConsumerWidget {
  const BookingServiceSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderDetails =
        ref.watch(bookingsControllerProvider).orderDetails;

    final languageCode = context.locale.languageCode;

    if (orderDetails.length <= 1) {
      return const SizedBox.shrink();
    }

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
}

class ServiceEmployeeCard extends StatelessWidget {
  const ServiceEmployeeCard({
    required this.item,
    required this.languageCode,
  });

  final dynamic item; // Replace with your actual model type
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final service = item?.services;

    final shift = ShiftTimeFormatter.formatRange(
      startTime: item?.startTime ?? '',
      endTime: item?.endTime ?? '',
      locale: languageCode,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomText(
              '${LocaleKeys.services.tr()}: ',
              style: StylesManager.medium(
                fontSize: FontManager.f13,
                color: AppColors.black,
              ),
            ),
            Expanded(
              child: CustomText(
                languageCode == 'ar'
                    ? service?.name?.ar ?? ''
                    : service?.name?.en ?? '',
                style: StylesManager.medium(
                  fontSize: FontManager.f13,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: Sizes.size8.h),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAvatar(
              imageUrl: item?.employees?.photoUrl,
              width: 50,
              height: 50,
              radius: 10,
            ),
            SizedBox(width: Sizes.size12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomText(
                        '${LocaleKeys.specialist.tr()}: ',
                        style: StylesManager.regular(
                          fontSize: FontManager.f13,
                          color: AppColors.black,
                        ),
                      ),
                      Expanded(
                        child: CustomText(
                          languageCode == 'ar'
                              ? item?.employees?.name?.ar ?? ''
                              : item?.employees?.name?.en ?? '',
                          style: StylesManager.regular(
                            fontSize: FontManager.f13,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Sizes.size10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        LocaleKeys.time.tr(),
                        style: StylesManager.medium(
                          fontSize: FontManager.f13,
                          color: AppColors.black,
                        ),
                      ),
                      CustomText(
                        shift.start,
                        style: StylesManager.medium(
                          fontSize: FontManager.f13,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      CustomText(
                        LocaleKeys.until.tr(),
                        style: StylesManager.medium(
                          fontSize: FontManager.f13,
                          color: AppColors.black,
                        ),
                      ),
                      CustomText(
                        shift.end,
                        style: StylesManager.medium(
                          fontSize: FontManager.f13,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: Sizes.size16.h),
        Divider(color:   AppColors.black,height:0,thickness: .5,),
      ],
    );
  }
}