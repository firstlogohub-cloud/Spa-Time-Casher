import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/features/settings/features/help_support/presentation/screen/widget/help_support_body.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/widget/custom_app_bar.dart';
import '../../../../../../generated/locale_keys.g.dart';


class HelpSupportScreen extends ConsumerWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: LocaleKeys.support.tr(),leading: const BackButton(),),
      body: const HelpSupportBody(),
    );
  }
}
