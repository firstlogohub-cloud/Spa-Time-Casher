import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';
import '../constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/size_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class CustomSearchField extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSubmitted;

  const CustomSearchField({
    super.key,
    this.controller,
    required this.hint,
    this.onChanged,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      onSubmitted: (_) => onSubmitted?.call(),
      textInputAction: TextInputAction.search,
      style: TextStyle(
        fontFamily: FontManager.fontFamily,
        fontSize: FontManager.f14,
        color: AppColors.black,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontFamily: FontManager.fontFamily,
          fontSize: FontManager.f14,
          color: AppColors.gray89,
        ),
        filled: true,
        fillColor: AppColors.whiteColor,
        contentPadding: EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size12.h),
        suffixIcon: Icon(Icons.search, color: AppColors.gray70, size: FontManager.f22),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SizeManager.s28),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SizeManager.s28),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SizeManager.s28),
          borderSide: BorderSide(color: AppColors.primaryColor.withValues(alpha: 0.4)),
        ),
      ),
    );
  }
}
