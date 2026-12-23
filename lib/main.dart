import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:spatime_cashier/core/constants/font_license.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/auth/auth_session_notifier.dart';
import 'core/di/di.dart' as di;
import 'core/service/hive_service.dart';
import 'core/service/push/cashier_push_service.dart';
import 'generated/codegen_loader.g.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerCairoLicense();
  useWesternDigits();

  await EasyLocalization.ensureInitialized();
  await di.configureDependencies();
  await di.getIt<HiveService>().init();
  await di.getIt<AuthSessionNotifier>().refreshSession();
  await CashierPushService.instance.initialize();

  runApp(
    ProviderScope(
      child: EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('ar')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        startLocale: _deviceLocale(),
        assetLoader: const CodegenLoader(),
        child: const SpaTimeCashierApp(),
      ),
    ),
  );
}

Locale _deviceLocale() {
  final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;
  const supportedLocales = [Locale('en'), Locale('ar')];

  for (final locale in supportedLocales) {
    if (locale.languageCode == deviceLocale.languageCode) {
      return locale;
    }
  }

  return const Locale('en');
}
