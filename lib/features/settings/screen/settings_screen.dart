import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/features/settings/screen/widget/settings_body.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widget/custom_app_bar.dart';
import '../../../generated/locale_keys.g.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: LocaleKeys.settings.tr()),
      body: const SettingsBody(),
    );
  }
}
