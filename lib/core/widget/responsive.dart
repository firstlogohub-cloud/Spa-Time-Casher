import 'package:flutter/material.dart';

class Responsive extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? ipad;
  final Widget? desktop;

  const Responsive({
    super.key,
    required this.mobile,
    this.tablet,
    this.ipad,
    this.desktop,
  });

  // Screen size check helper methods
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1024;

  static bool isIpad(BuildContext context) =>
      MediaQuery.of(context).size.width >= 768 &&
      MediaQuery.of(context).size.width < 1024;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1024;

  // Generic responsive value picker
  static T value<T>(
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

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width >= 1024 && desktop != null) {
          return desktop!;
        }
        if (width >= 768 && ipad != null) {
          return ipad!;
        }
        if (width >= 600 && tablet != null) {
          return tablet!;
        }
        return mobile;
      },
    );
  }
}
