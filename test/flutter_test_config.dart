import 'package:flutter/widgets.dart';
import 'package:spatime_cashier/core/utils/display_format.dart';
import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;


/// Every test measures text with the real font, so a layout that does not fit
/// fails here instead of on a device. Roboto is what a bare MaterialApp asks for.
Future<void> _loadCairo() async {
  const files = ['Light', 'Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold'];
  for (final family in const ['Cairo', 'Roboto']) {
    for (final name in files) {
      final bytes = File('assets/fonts/Cairo-$name.ttf').readAsBytesSync();
      // dart:ui, not FontLoader: FontLoader would start the test binding, whose
      // HTTP mock would then break the tests that use a real local server.
      await ui.loadFontFromList(bytes, fontFamily: family);
    }
  }
}

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  await _loadCairo();
  // Screenshots only: the icon font is not loaded by default in tests.
  const icons = String.fromEnvironment('L10N_ICONS');
  if (icons.isNotEmpty) {
    WidgetsApp.debugAllowBannerOverride = false;
    await ui.loadFontFromList(
      File(icons).readAsBytesSync(),
      fontFamily: 'MaterialIcons',
    );
  }
  useWesternDigits();
  await testMain();
}
