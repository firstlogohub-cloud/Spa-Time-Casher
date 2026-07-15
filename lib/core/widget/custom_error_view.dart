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

class CustomErrorView extends StatelessWidget {
  final String? message;
  final VoidCallback onRetry;

  const CustomErrorView({
    super.key,
    this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(SizeManager.s24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: SizeManager.s56, color: AppColors.redColor),
            SizedBox(height: Sizes.size12.h),
            CustomText(
              message ?? LocaleKeys.error.tr(),
              textAlign: TextAlign.center,
              style: StylesManager.regular(
                fontSize: FontManager.f14,
                color: AppColors.gray70,
              ),
            ),
            SizedBox(height: Sizes.size16.h),
            TextButton(
              onPressed: onRetry,
              child: Text(LocaleKeys.try_again.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
