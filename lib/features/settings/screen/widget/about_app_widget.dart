import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/styles_manager.dart';
import '../../../../core/widget/app_dialog.dart';
import '../../../../core/widget/custom_text.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/size_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class AboutAppWidget extends ConsumerWidget {
  const AboutAppWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Sizes.size12.h.verticalSpace,
        CustomText(
          LocaleKeys.about.tr(),
          style: StylesManager.medium(
            fontSize: FontManager.f14,
            color: AppColors.primaryColor,
          ),
        ),
        Sizes.size10.h.verticalSpace,
        CustomText(
          LocaleKeys.app_version.tr(namedArgs: {
            'version': '1.0.0',
          }),
          style: StylesManager.regular(
            fontSize: FontManager.f14,
            color: AppColors.gray70,
          ),
        ),
        Sizes.size24.h.verticalSpace,
        InkWell(
          borderRadius: BorderRadius.circular(SizeManager.s8),
          onTap: () => _showLogoutDialog(context, ref),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: Sizes.size8.h),
            child: Row(
              children: [
                Icon(
                  Icons.power_settings_new_outlined,
                  size: Sizes.size20.w,
                  color: AppColors.gray70,
                ),
                Sizes.size10.horizontalSpace,
                CustomText(
                  LocaleKeys.log_out.tr(),
                  style: StylesManager.medium(
                    fontSize: FontManager.f16,
                    color: AppColors.gray70,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _showLogoutDialog(BuildContext context, WidgetRef ref) async {
    final confirmed = await AppDialog.showConfirm(
      context: context,
      title: LocaleKeys.log_out.tr(),
      message: LocaleKeys.logout_confirmation.tr(),
      confirmLabel: LocaleKeys.yes.tr(),
      cancelLabel: LocaleKeys.cancel.tr(),
    );

    if (confirmed == true) {
      await ref.read(authSessionNotifierProvider).signOut();
    }
  }
}
