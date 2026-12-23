import 'package:spatime_cashier/core/localization/app_language.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'router/app_router.dart';
import '../core/network/widgets/network_status_wrapper.dart';
import '../core/theme/app_theme.dart';
import '../generated/locale_keys.g.dart';

class SpaTimeCashierApp extends StatelessWidget {
  const SpaTimeCashierApp({super.key});

  Size _getDesignSize() {
    final view = WidgetsBinding.instance.platformDispatcher.views.firstOrNull;
    final width = view != null
        ? view.physicalSize.width / view.devicePixelRatio
        : 375.0;

    if (width >= 1024) return const Size(1024, 1366);
    if (width >= 600) return const Size(768, 1024);
    return const Size(375, 812);
  }

  @override
  Widget build(BuildContext context) {
    AppLanguage.code = context.locale.languageCode;
    return ScreenUtilInit(
      designSize: _getDesignSize(),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          onGenerateTitle: (context) => LocaleKeys.spa_time_cashier.tr(),
          debugShowCheckedModeBanner: false,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          theme: AppTheme.lightTheme,
          themeMode: ThemeMode.light,
          routerConfig: AppRouter.router,
          builder: (context, child) {
            return NetworkStatusWrapper(
              child: child ?? const SizedBox.shrink(),
            );
          },
        );
      },
    );
  }
}
