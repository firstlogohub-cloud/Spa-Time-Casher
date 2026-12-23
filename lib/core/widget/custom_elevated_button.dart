import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/size_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class CustomElevatedButton extends StatelessWidget {
  final String title;
  final Color? titleColor;
  final Color? backgroundColor;
  final VoidCallback? onPress;
  final Color? borderSideColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? height;
  final double? radius;
  final double? width;
  final bool isLoading;
  final EdgeInsetsGeometry? padding;
  final Size? minimumSize;
  final MaterialTapTargetSize? tapTargetSize;

  const CustomElevatedButton({
    super.key,
    required this.title,
    this.titleColor,
    this.backgroundColor,
    this.onPress,
    this.borderSideColor,
    this.fontSize,
    this.fontWeight,
    this.height,
    this.radius,
    this.width,
    this.isLoading = false,
    this.padding,
    this.minimumSize,
    this.tapTargetSize,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveTitleColor = titleColor ?? Colors.white;
    final effectiveBackgroundColor = backgroundColor ?? Colors.transparent;
    final effectiveBorderColor = borderSideColor ?? effectiveTitleColor;

    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? Sizes.size50.h,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPress,
        style: ElevatedButton.styleFrom(
          backgroundColor: effectiveBackgroundColor,
          foregroundColor: effectiveTitleColor,
          disabledBackgroundColor: effectiveBackgroundColor.withValues(alpha: 0.7),
          elevation: 0,
          padding: padding,
          minimumSize: minimumSize,
          tapTargetSize: tapTargetSize,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius ?? SizeManager.s28),
            side: BorderSide(color: effectiveBorderColor, width: 1.2),
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: Sizes.size22.w,
                height: Sizes.size22.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: effectiveTitleColor,
                ),
              )
            // The height is fixed: a long label shrinks to fit instead of clipping.
            : FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  title,
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: FontManager.fontFamily,
                    fontSize: fontSize ?? FontManager.f16,
                    fontWeight: fontWeight ?? FontWeight.w700,
                    color: effectiveTitleColor,
                  ),
                ),
              ),
      ),
    );
  }
}
