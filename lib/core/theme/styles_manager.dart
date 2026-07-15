import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/font_manager.dart';

class StylesManager {
  static TextStyle regular({
    required double fontSize,
    Color? color,
    TextDecoration? decoration,
    Color? decorationColor,
  }) {
    return TextStyle(
      fontFamily: FontManager.fontFamily,
      fontSize: fontSize,
      fontWeight: FontWeightManager.regular,
      color: color ?? AppColors.black,
      decoration: decoration,
      decorationColor: decorationColor,
    );
  }

  static TextStyle medium({
    required double fontSize,
    Color? color,
    TextDecoration? decoration,
    Color? decorationColor,
  }) {
    return TextStyle(
      fontFamily: FontManager.fontFamily,
      fontSize: fontSize,
      fontWeight: FontWeightManager.medium,
      color: color ?? AppColors.black,
      decoration: decoration,
      decorationColor: decorationColor,
    );
  }

  static TextStyle semiBold({
    required double fontSize,
    Color? color,
    TextDecoration? decoration,
    Color? decorationColor,
  }) {
    return TextStyle(
      fontFamily: FontManager.fontFamily,
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      color: color ?? AppColors.black,
      decoration: decoration,
      decorationColor: decorationColor,
    );
  }

  static TextStyle bold({
    required double fontSize,
    Color? color,
    TextDecoration? decoration,
    Color? decorationColor,
  }) {
    return TextStyle(
      fontFamily: FontManager.fontFamily,
      fontSize: fontSize,
      fontWeight: FontWeightManager.bold,
      color: color ?? AppColors.black,
      decoration: decoration,
      decorationColor: decorationColor,
    );
  }
}
