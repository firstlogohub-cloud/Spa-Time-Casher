import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widget/custom_app_bar.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../../notifications/presentation/notifications_bell.dart';
import '../widgets/home_body.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.edGrayColor,
      appBar: CustomAppBar(
        title: LocaleKeys.home.tr(),
        actions: const [NotificationsBell()],
      ),
      body: const HomeBody(),
    );
  }
}
