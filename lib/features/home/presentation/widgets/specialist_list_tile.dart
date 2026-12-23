import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spatime_cashier/features/home/presentation/widgets/working_hours_row.dart';

import '../../../../app/router/app_route_navigator.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/styles_manager.dart';
import '../../../../core/widget/custom_avatar.dart';
import '../../../../core/widget/custom_gradient_button_widget.dart';
import '../../../../core/widget/custom_text.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../data/models/home_data_model.dart';
import '../utils/time_formater.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class SpecialistListTile extends StatelessWidget {
  final EmployeesData specialistData;
  const SpecialistListTile({super.key, required this.specialistData});

  @override
  Widget build(BuildContext context) {
    final shift = ShiftTimeFormatter.formatRange(
      startTime: specialistData.shifts?.startHour ?? '',
      endTime: specialistData.shifts?.endHour ?? '',
      locale: context.locale.languageCode,
    );
    // final time = ShiftTimeFormatter.formatRange(
    //     startTime: specialist.startTime,
    //     endTime: specialist.endTime,
    //     locale: context.locale.languageCo
    return Column(
      children: [
       specialistData.employee?.isNotEmpty==true? WorkingHoursRow(shifts: specialistData.shifts!):SizedBox.shrink(),
        ...specialistData.employee!.map((specialist) {
          final statusColor =
              specialist!.status == 1 ? AppColors.green : AppColors.redColor;

          return ColoredBox(
            color: AppColors.edGrayColor,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: Sizes.size12.w, vertical: Sizes.size12.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: Sizes.size15.w,
                    height: Sizes.size15.w,
                    decoration: BoxDecoration(
                        color: statusColor, shape: BoxShape.circle),
                  ),
                  SizedBox(width: Sizes.size5.w),
                  CustomAvatar(
                    imageUrl: specialist.photoUrl,
                    fallbackUrls: [specialist.photo],
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: Sizes.size5.w),
                                    child: CustomText(
                                      context.locale.languageCode == 'ar'
                                          ? specialist.name?.ar ?? ''
                                          : specialist.name?.en ?? '',
                                      maxLines: 1,
                                      style: StylesManager.medium(
                                        fontSize: FontManager.f14,
                                        color: AppColors.black,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: Sizes.size6.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: Sizes.size5.w),
                                    child: CustomText(
                                      LocaleKeys.working_hours_range.tr(
                                        namedArgs: {
                                          'from': shift.start,
                                          'to': shift.end,
                                        },
                                      ),
                                      style: StylesManager.regular(
                                        fontSize: FontManager.f10,
                                        color: AppColors.black,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: Sizes.size8.w),
                            CustomGradientButtonWidget(
                              titleColor: AppColors.whiteColor,
                              height: Sizes.size34.h,
                              onPress: () {
                                AppRouterNavigator.pushTo(
                                    context, AppRoutes.employeeSchedule,
                                    extra: specialist);
                              },
                              borderSideColor: AppColors.borderColor,
                              child: Padding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: Sizes.size8.w),
                                child: Center(
                                  child: CustomText(
                                    LocaleKeys.schedule.tr(),
                                    maxLines: 1,
                                    style: StylesManager.regular(
                                      fontSize: FontManager.f12,
                                      color: AppColors.whiteColor,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: Sizes.size17_5.h),
                        Divider(
                          color: AppColors.gray89,
                          height: 1,
                          thickness: .5,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
        Sizes.size16.h.verticalSpace,
      ],
    );
  }
}