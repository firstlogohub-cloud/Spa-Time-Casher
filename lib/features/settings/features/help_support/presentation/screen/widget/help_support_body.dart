import 'package:easy_localization/easy_localization.dart';
import 'package:spatime_cashier/core/auth/session_rejection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spatime_cashier/app/router/app_route_navigator.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';

import '../../../../../../../core/constants/app_colors.dart';
import '../../../../../../../core/constants/enums.dart';
import '../../../../../../../core/theme/styles_manager.dart';
import '../../../../../../../core/widget/app_dialog.dart';
import '../../../../../../../core/widget/custom_text.dart';
import '../../../../../../../generated/locale_keys.g.dart';
import '../../../../../../auth/presentation/providers/auth_providers.dart';
import 'package:spatime_cashier/features/settings/features/help_support/presentation/controllers/help_support_controller.dart';
import 'help_support_item_widget.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';


class HelpSupportBody extends ConsumerWidget {
  const HelpSupportBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      helpSupportControllerProvider.select((s) => s.deleteAccountStatus),
      (previous, next) {
        if (next == NetworkState.loading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => const Center(
              child: CircularProgressIndicator(),
            ),
          );
        } else if (next == NetworkState.success) {
          if (previous == NetworkState.loading) {
            Navigator.of(context).pop();
          }
          AppDialog.showAlert(
            context: context,
            title: LocaleKeys.success.tr(),
            message: ref.read(helpSupportControllerProvider).successMessage ??
                LocaleKeys.account_deleted_success.tr(),
            okLabel: LocaleKeys.ok.tr(),
            onPress: () async {
              Navigator.of(context).pop();
              ref.read(authSessionNotifierProvider).notifySessionChanged();
            },
          );
        } else if (next == NetworkState.error) {
          if (previous == NetworkState.loading) {
            Navigator.of(context).pop();
          }
          final errorMsg = ref.read(helpSupportControllerProvider).errorMessage ??
              LocaleKeys.error.tr();
          // The backend rejected the session: the cashier is taken to login.
          if (sessionRejected) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: CustomText.label(
                title: errorMsg,
                textStyle: StylesManager.medium(
                  fontSize: FontManager.f14,
                  color: AppColors.whiteColor,
                ),
              ),
              backgroundColor: AppColors.redColor,
            ),
          );
        }
      },
    );

    return ListView(
      padding: EdgeInsets.symmetric(vertical: Sizes.size0.h, horizontal: Sizes.size16.w),
      children: [
        HelpSupportItemWidget(
          trailing: Icon(
            Icons.arrow_forward_ios_outlined,
            size: Sizes.size18.w,
            color: AppColors.primaryColor,
          ),
          title: LocaleKeys.my_ticket.tr(),
          onTap: () {
              AppRouterNavigator.pushTo(context, AppRoutes.myTicket);
          },
        ),
        Divider(
          color: AppColors.gray89,
          height: 1,
          thickness: .5,
        ),
        HelpSupportItemWidget(
          trailing: Icon(
            Icons.arrow_forward_ios_outlined,
            size: Sizes.size18.w,
            color: AppColors.primaryColor,
          ),
          title: LocaleKeys.delete_account.tr(),
          onTap: () => _onDeleteAccountPressed(context, ref),
        ),
        Divider(
          color: AppColors.gray89,
          height: 1,
          thickness: .5,
        ),
      ],
    );
  }

  Future<void> _onDeleteAccountPressed(BuildContext context, WidgetRef ref) async {
    final confirmed = await AppDialog.showConfirm(
      context: context,
      title: LocaleKeys.delete_account.tr(),
      message: LocaleKeys.delete_account_confirm.tr(),
      confirmLabel: LocaleKeys.yes.tr(),
      cancelLabel: LocaleKeys.cancel.tr(),
    );

    if (confirmed == true) {
      await ref.read(helpSupportControllerProvider.notifier).deleteAccount();
    }
  }
}
