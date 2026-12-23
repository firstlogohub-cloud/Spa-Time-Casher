import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/font_manager.dart';
import '../../../../../../core/constants/size_manager.dart';
import '../../../../../../core/constants/spacing.dart';
import '../../../../../../core/theme/styles_manager.dart';
import '../../../../../../core/widget/custom_text.dart';

class QuickCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? borderColor;

  const QuickCard({super.key, required this.child, this.padding, this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ??
          EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size6.h),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(SizeManager.s16),
        border: Border.all(
          color: borderColor ?? AppColors.d6gray,
          width: borderColor != null ? Sizes.size1_5 : Sizes.size1,
        ),
      ),
      child: child,
    );
  }
}

class QuickInfoRows extends StatelessWidget {
  final List<(String label, String value, Color? valueColor)> rows;

  const QuickInfoRows({super.key, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < rows.length; i++) ...[
          Padding(
            padding: EdgeInsets.symmetric(vertical: Sizes.size10.h),
            child: Row(
              children: [
                CustomText(
                  rows[i].$1,
                  style: StylesManager.regular(
                      fontSize: FontManager.f13, color: AppColors.gray70),
                ),
                Sizes.size12.w.horizontalSpace,
                Expanded(
                  child: CustomText(
                    rows[i].$2,
                    textAlign: TextAlign.end,
                    style: StylesManager.bold(
                      fontSize: FontManager.f13,
                      color: rows[i].$3 ?? AppColors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (i != rows.length - 1)
            Divider(height: Sizes.size1, color: AppColors.edGrayColor),
        ],
      ],
    );
  }
}

class QuickChip extends StatelessWidget {
  final String label;
  final Color color;
  final Color background;

  const QuickChip({
    super.key,
    required this.label,
    required this.color,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Sizes.size10.w, vertical: Sizes.size4.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(SizeManager.s20),
      ),
      child: CustomText(
        label,
        maxLines: 1,
        style: StylesManager.bold(fontSize: FontManager.f11, color: color),
      ),
    );
  }
}

class QuickBottomActions extends StatelessWidget {
  final List<Widget> children;

  const QuickBottomActions({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        border: Border(top: BorderSide(color: AppColors.d6gray)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
              Sizes.size16.w, Sizes.size12.h, Sizes.size16.w, Sizes.size8.h),
          child: Column(mainAxisSize: MainAxisSize.min, children: children),
        ),
      ),
    );
  }
}