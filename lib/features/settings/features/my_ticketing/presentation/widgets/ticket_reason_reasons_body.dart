import 'package:dartz/dartz.dart';
import 'package:spatime_cashier/core/auth/session_rejection.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/app/router/app_route_navigator.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';
import 'package:spatime_cashier/core/widget/app_dialog.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/controllers/my_ticketing_controller.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../core/constants/enums.dart';
import '../../../../../../core/utils/extension/num_extension.dart';
import '../../../../../../core/widget/custom_empty_view.dart';
import '../../../../../bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class TicketReasonReasonsBody extends ConsumerWidget {
  const TicketReasonReasonsBody({super.key});

  @override
  Widget build(BuildContext context, ref) {
    var languageCode = context.locale.languageCode == 'ar';
    var reasons =
        ref.watch(myTicketingControllerProvider).cancelTicketReasons?.reasons;
    ref.listen(
        myTicketingControllerProvider
            .select((s) => s.addCancelTicketReasonsStatus), (previous, next) {
      if (next == NetworkState.success) {
        AppDialog.showAlert(
            context: context,
            title: LocaleKeys.success.tr(),
            message: LocaleKeys.ticket_added_successfully.tr(),
            okLabel: LocaleKeys.ok.tr(),
            onPress: () {
              AppRouterNavigator.navigateTo(context, AppRoutes.home);
              ref.read(bookingsControllerProvider.notifier).loadTodayOrders(forceRefresh: true);
            });
      } else if (next == NetworkState.error) {
        final errorMsg = ref.read(myTicketingControllerProvider).errorMessage;
        // The backend rejected the session: the cashier is taken to login.
        if (sessionRejected) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: CustomText.label(
              title: errorMsg ?? LocaleKeys.error.tr(),
              textStyle: StylesManager.medium(
                  fontSize: FontManager.f14, color: AppColors.whiteColor),
            ),
            backgroundColor: AppColors.redColor,
          ),
        );
      }
    });

    return Column(
      children: [
        SizedBox(
          height: Sizes.size30.h,
        ),
        Align(
            alignment: Alignment.center,
            child: CustomText.label(
              title: LocaleKeys.how_can_we_help_you.tr(),
              textStyle: StylesManager.medium(
                  fontSize: FontManager.f16, color: AppColors.primaryColor),
            )),
        Expanded(
          child: reasons == null
              ? CustomEmptyView(
                  message: LocaleKeys.no_reasons_found.tr(),
                )
              : ListView.builder(
                  padding:
                      EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size16.h),
                  itemBuilder: (context, index) => Padding(
                        padding: EdgeInsets.symmetric(vertical: Sizes.size0.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: Sizes.size10.h,
                            ),
                            InkWell(
                              onTap: () {
                                ref
                                    .read(
                                        myTicketingControllerProvider.notifier)
                                    .addCancelTicketReasons(
                                        reasonId: reasons[index]!.id!,
                                        ticketTitle: languageCode
                                            ? reasons[index]?.message?.ar ?? ''
                                            : reasons[index]?.message?.en ??
                                                '');
                              },
                              child: CustomText.label(
                                maxLines: 2,
                                title: languageCode
                                    ? reasons[index]?.message?.ar ?? ''
                                    : reasons[index]?.message?.en ?? '',
                                textStyle: StylesManager.regular(
                                    fontSize: FontManager.f14, color: AppColors.gray70),
                              ),
                            ),
                            SizedBox(
                              height: Sizes.size10.h,
                            ),
                            Divider(
                              height: 0,
                              // height: 14,
                              thickness: 1.5,
                              color: AppColors.gray70,
                            )
                          ],
                        ),
                      ),
                  itemCount: reasons.length),
        ),
      ],
    );
  }
}
