import 'package:flutter/material.dart';

mixin ResponsiveMixin {
  bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1024;

  bool isIpad(BuildContext context) =>
      MediaQuery.of(context).size.width >= 768 &&
      MediaQuery.of(context).size.width < 1024;

  bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1024;

  T responsiveValue<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? ipad,
    T? desktop,
  }) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1024 && desktop != null) return desktop;
    if (width >= 768 && ipad != null) return ipad;
    if (width >= 600 && tablet != null) return tablet;
    return mobile;
  }
}