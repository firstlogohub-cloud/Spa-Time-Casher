import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spatime_cashier/app/language/presentation/screens/languages_dialog.dart';
import 'package:spatime_cashier/app/router/app_route_navigator.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';
import 'package:spatime_cashier/features/settings/screen/widget/about_app_widget.dart';
import 'package:spatime_cashier/features/settings/screen/widget/settings_item_widget.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../generated/locale_keys.g.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class SettingsBody extends ConsumerWidget {
  const SettingsBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: Sizes.size0.h, horizontal: Sizes.size16.w),
      children: [
        SettingsItemWidget(
          trailing: Icon(
            Icons.arrow_forward_ios_outlined,
            size: Sizes.size18.w,
            color: AppColors.primaryColor,
          ),
          title: LocaleKeys.previous_bookings.tr(),
          onTap: () {
              AppRouterNavigator.pushTo(context, AppRoutes.previousBookings);
          },
        ),
        Divider(
          color: AppColors.gray89,
          height: 1,
          thickness: .5,
        ),
        SettingsItemWidget(
          trailing: Icon(
            Icons.arrow_forward_ios_outlined,
            size: Sizes.size18.w,
            color: AppColors.primaryColor,
          ),
          title: LocaleKeys.languages.tr(),
          subTitle:
              context.locale.languageCode == 'en' ? 'English' : 'العربية',
          onTap: () {
            showLanguageDialog(context);
          },
        ),
        Divider(
          color: AppColors.gray89,
          height: 1,
          thickness: .5,
        ),
        SettingsItemWidget(
          trailing: Icon(
            Icons.arrow_forward_ios_outlined,
            size: Sizes.size18.w,
            color: AppColors.primaryColor,
          ),
          title: LocaleKeys.help_support.tr(),
          onTap: () {AppRouterNavigator.pushTo(context, AppRoutes.helpSupport);},
        ),
        // Divider(
        //   color: AppColors.gray89,
        //   height: 1,
        //   thickness: .5,
        // ),
        // SettingsItemWidget(
        //   trailing: Switch(
        //     value: true,
        //     activeThumbColor: AppColors.whiteColor,
        //     activeTrackColor: AppColors.green,
        //     inactiveThumbColor: AppColors.whiteColor,
        //     inactiveTrackColor: AppColors.redColor,
        //     trackOutlineColor: WidgetStateProperty.resolveWith<Color>(
        //       (states) {
        //         if (states.contains(WidgetState.selected)) {
        //           return AppColors.green;
        //         }
        //         return AppColors.redColor;
        //       },
        //     ),
        //     trackOutlineWidth: WidgetStateProperty.all(2),
        //     onChanged: (value) {},
        //   ),
        //   title: LocaleKeys.notifications.tr(),
        //   onTap: () {
        //     //  AppRouter.router.favoritesCenterScreen();
        //   },
        // ),
        Divider(
          color: AppColors.gray89,
          height: 1,
          thickness: .5,
        ),
        const AboutAppWidget()
      ],
    );
  }
}
