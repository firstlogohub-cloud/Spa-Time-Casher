import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/font_manager.dart';


class AppStyles {
  static TextStyle getRegularStyle({double? fontSize, Color? color}) {
    return TextStyle(
      fontFamily: FontManager.fontFamily,
      fontSize: fontSize ?? FontManager.f14,
      fontWeight: FontWeightManager.regular,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle getMediumStyle({double? fontSize, Color? color}) {
    return TextStyle(
      fontFamily: FontManager.fontFamily,
      fontSize: fontSize ?? FontManager.f16,
      fontWeight: FontWeightManager.medium,
      color: color ?? AppColors.black,
    );
  }

  static TextStyle getBoldStyle({double? fontSize, Color? color}) {
    return TextStyle(
      fontFamily: FontManager.fontFamily,
      fontSize: fontSize ?? FontManager.f20,
      fontWeight: FontWeightManager.bold,
      color: color ?? AppColors.black,
    );
  }
}