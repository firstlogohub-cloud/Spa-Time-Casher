import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/constants/app_colors.dart';
import '../../../../../../../core/theme/styles_manager.dart';
import '../../../../../../../core/widget/custom_text.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';


class HelpSupportItemWidget extends StatelessWidget {
  final String title;
  final Function() onTap;
  final Widget? trailing;
  final String? subTitle;

  const HelpSupportItemWidget({
    super.key,
    required this.title,
    required this.onTap,
    this.trailing,
    this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: Sizes.size0.w, vertical: Sizes.size16.h),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    title,
                    style: StylesManager.medium(
                      fontSize: FontManager.f14,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  if (subTitle != null) ...[
                    Sizes.size1.verticalSpace,
                    CustomText(
                      subTitle!,
                      style: StylesManager.regular(
                        fontSize: FontManager.f14,
                        color: AppColors.gray70,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            trailing ?? const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
