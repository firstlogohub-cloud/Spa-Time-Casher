import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';
import '../theme/styles_manager.dart';
import 'custom_text.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

/// App bar مخصص قابل لإعادة الاستخدام على مستوى التطبيق.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final Widget? leading;
  final List<Widget>? actions;
  final Widget? bottom;
  final Color backgroundColor;
  final bool centerTitle;
  final double toolbarHeight;

  CustomAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.leading,
    this.actions,
    this.bottom,
    Color? backgroundColor,
    this.centerTitle = true,
    this.toolbarHeight = 56,
  }) : backgroundColor = backgroundColor ?? AppColors.whiteColor;

  @override
  Size get preferredSize {
    final bottomHeight = bottom != null ? Sizes.size72.h : 0.0;
    return Size.fromHeight(toolbarHeight.h + bottomHeight);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      elevation: 0,
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: toolbarHeight.h,
              child: NavigationToolbar(
                leading: leading,
                middle: titleWidget ??
                    (title != null
                        ? CustomText(
                            title!,
                            maxLines: 1,
                            style: StylesManager.medium(
                              fontSize: FontManager.f20,
                              color: AppColors.primaryColor,
                            ),
                            textAlign: TextAlign.center,
                          )
                        : null),
                trailing: actions != null
                    ? Row(mainAxisSize: MainAxisSize.min, children: actions!)
                    : null,
                centerMiddle: centerTitle,
              ),
            ),
            if (bottom != null)
              Padding(
                padding: EdgeInsets.fromLTRB(Sizes.size16.w, 0, Sizes.size16.w, Sizes.size12.h),
                child: bottom,
              ),
          ],
        ),
      ),
    );
  }
}
