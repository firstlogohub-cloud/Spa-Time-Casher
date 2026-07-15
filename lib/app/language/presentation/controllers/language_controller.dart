import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/di/providers/core_providers.dart';
import '../../../router/app_route_navigator.dart';

part 'language_state.dart';
part 'language_controller.freezed.dart';
part 'language_controller.g.dart';

@riverpod
class LanguageController extends _$LanguageController {
  @override
  LanguageState build() => const LanguageState();

  Future<void> selectLanguage(String languageCode, BuildContext context) async {
    final hive = ref.read(hiveServiceProvider);

    try {
      await context.setLocale(Locale(languageCode));
      await hive.writeLanguageCode(languageCode);
      state = state.copyWith(languageCode: languageCode);
      AppRouterNavigator.navigateTo(context, AppRoutes.splash);
    } catch (e) {
      debugPrint('Error changing language: $e');
      state = state.copyWith(languageCode: context.locale.languageCode);
    }
  }

  Future<void> getLanguageCode(BuildContext context) async {
    final hive = ref.read(hiveServiceProvider);

    String? languageCode = hive.readLanguageCode();

    if (languageCode == null || languageCode.isEmpty) {
      final deviceLang = Localizations.localeOf(context).languageCode;
      languageCode = deviceLang;
      await hive.writeLanguageCode(languageCode);
    }

    state = state.copyWith(languageCode: languageCode);
  }
}
