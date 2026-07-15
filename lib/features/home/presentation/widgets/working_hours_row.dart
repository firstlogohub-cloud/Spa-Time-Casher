import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/styles_manager.dart';
import '../../../../core/widget/custom_text.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../data/models/home_data_model.dart';
import '../utils/time_formater.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class WorkingHoursRow extends StatelessWidget {
  final Shifts shifts;

  const WorkingHoursRow({
    super.key,
    required this.shifts,
  });

  @override
  Widget build(BuildContext context) {
    final shift = ShiftTimeFormatter.formatRange(
      startTime: shifts.startHour ?? '',
      endTime: shifts.endHour ?? '',
      locale: context.locale.languageCode,
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Sizes.size10.w),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: Sizes.size10.h),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.d6gray, width: 1.5),
            bottom: BorderSide(color: AppColors.d6gray, width: 1.5),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText.label(
              title: LocaleKeys.working_hours.tr(),
              textStyle: StylesManager.medium(
                fontSize: FontManager.f14,
                color: AppColors.primaryColor,
              ),
            ),
            CustomText.label(
              title: LocaleKeys.working_hours_range.tr(
                namedArgs: {
                  'from': shift.start,
                  'to': shift.end,
                },
              ),
              textStyle: StylesManager.regular(
                fontSize: FontManager.f13,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
