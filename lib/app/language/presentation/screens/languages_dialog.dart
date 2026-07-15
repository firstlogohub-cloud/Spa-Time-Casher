import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/app/language/presentation/controllers/language_controller.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../core/utils/extension/num_extension.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

showLanguageDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (_) {
      return Dialog(
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomText(
                LocaleKeys.language.tr(),
                style: StylesManager.medium(
                    fontSize: FontManager.f14, color: AppColors.whiteColor),
              ),
              const SizedBox(height: 8),
              const SizedBox(height: 24),
              Consumer(
                builder: (context,ref,child) {
                  return _LanguageTile(
                    title: 'English',
                    selected: context.locale.languageCode == 'en',
                    onTap: () {ref.read(languageControllerProvider.notifier).selectLanguage('en',context);},
                  );
                }
              ),
              const SizedBox(height: 12),
          Consumer(
            builder: (context,ref,child) {
              return _LanguageTile(
                title: 'العربية',
                selected: context.locale.languageCode == 'ar',
                onTap: () {ref.read(languageControllerProvider.notifier).selectLanguage('ar',context);},
              );}),
              const SizedBox(height: 24),
            ],
          ),
        ),
      );
    },
  );
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Sizes.size16.w,
          vertical: Sizes.size16.h,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: selected ? AppColors.whiteColor : AppColors.gray70,
              strokeAlign: 1.5),
          color: selected ? AppColors.primaryColor.withAlpha(8) : null,
        ),
        child: Row(
          children: [
            Expanded(
                child: CustomText(title,
                    style: StylesManager.regular(
                        fontSize: FontManager.f14, color: AppColors.whiteColor))),
            if (selected) Icon(Icons.check_circle, color: AppColors.whiteColor),
          ],
        ),
      ),
    );
  }
}
