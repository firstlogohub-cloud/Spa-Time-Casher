import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../theme/styles_manager.dart';
import '../widget/custom_text.dart';
import '../../generated/locale_keys.g.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/size_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class CustomEmptyView extends StatelessWidget {
  final IconData icon;
  final String? message;

  const CustomEmptyView({
    super.key,
    this.icon = Icons.calendar_today_outlined,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: SizeManager.s56,
            color: AppColors.c1Color,
          ),
          SizedBox(height: Sizes.size12.h),
          CustomText(
            message ?? LocaleKeys.no_data.tr(),
            style: StylesManager.medium(
              fontSize: FontManager.f15,
              color: AppColors.gray70,
            ),
          ),
        ],
      ),
    );
  }
}
