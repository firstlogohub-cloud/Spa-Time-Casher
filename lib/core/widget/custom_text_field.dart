import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_colors.dart';
import '../constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final Color? borderColor;
  final Color ?textColor;
  final Color ?errorBorder;
  final double fontSize;
  final double borderRadius;
  final double borderWidth;
  final String? prefixIcon;
  final bool isPassword;
  final TextInputAction textInputAction;
  final VoidCallback? onFieldSubmitted;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextField({
    super.key,
    required this.controller,
    this.inputFormatters,
    this.validator,
    this.borderColor,
    this.prefixIcon,
    this.isPassword = false,
    this.textInputAction = TextInputAction.next,this.textColor,this.errorBorder,
    this.onFieldSubmitted,this.fontSize=15,this.borderRadius=28,this.borderWidth=2,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = widget.borderColor ?? AppColors.whiteColor;
    final inRtl = Directionality.of(context) == TextDirection.rtl;

    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      obscureText: _obscureText,
      inputFormatters: widget.inputFormatters,
      // A password reads left to right in both languages.
      textDirection: widget.isPassword ? TextDirection.ltr : null,
      textAlign: widget.isPassword && inRtl ? TextAlign.end : TextAlign.start,
      textInputAction: widget.textInputAction,
      onFieldSubmitted: (_) => widget.onFieldSubmitted?.call(),

      style: TextStyle(
        fontFamily: FontManager.fontFamily,
        fontSize: widget.fontSize.sp,
        color: widget.textColor??AppColors.whiteColor,
      ),
      decoration: InputDecoration(
        filled: true,
         fillColor: Colors.transparent,errorStyle: TextStyle(color:widget.errorBorder?? AppColors.whiteColor,fontSize: FontManager.f14),
        contentPadding: EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size14.h),
        prefixIcon: widget.prefixIcon != null
            ? Padding(
                padding: EdgeInsets.symmetric(horizontal: Sizes.size14.w),
                child: SvgPicture.asset(
                  widget.prefixIcon!,
                  width: Sizes.size20.w,
                  height: Sizes.size20.h,
                  // colorFilter: ColorFilter.mode(
                  //   AppColors.primaryColor,
                  //   BlendMode.srcIn,
                  // ),
                ),
              )
            : null,
        prefixIconConstraints: BoxConstraints(minWidth: Sizes.size48.w, minHeight: Sizes.size24.h),
        // suffixIcon: widget.isPassword
        //     ? IconButton(
        //         onPressed: () => setState(() => _obscureText = !_obscureText),
        //         icon: Icon(
        //           _obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        //           color: AppColors.gray70,
        //         ),
        //       )
        //     : null,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius.r),
          borderSide: BorderSide(color: borderColor, width: widget.borderWidth),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius.r),
          borderSide: BorderSide(color: borderColor, width: widget.borderWidth),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius.r),
          borderSide: BorderSide(color:widget.errorBorder?? AppColors.redColor, width: widget.borderWidth),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius.r),
          borderSide: BorderSide(color:widget.errorBorder?? AppColors.redColor, width: widget.borderWidth),
        ),
      ),
    );
  }
}
