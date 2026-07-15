import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouterNavigator {
  static void navigateTo(BuildContext context, String route, {Object? extra}) {
    context.go(route, extra: extra);
  }

  static Future<T?> pushTo<T>(BuildContext context, String route, {Object? extra}) {
    return context.push<T>(route, extra: extra);
  }
  static void pushReplacement(BuildContext context, String route, {Object? extra}) {
    context.pushReplacement(route, extra: extra);
  }

  static void pop<T>(BuildContext context, [T? result]) {
    context.pop(result);
  }
}
