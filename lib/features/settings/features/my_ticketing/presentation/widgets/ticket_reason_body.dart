import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../app/router/app_route_navigator.dart';
import '../../../../../../app/router/app_routes.dart';
import '../../../../../../core/utils/extension/num_extension.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class TicketReasonBody extends StatelessWidget {
  const TicketReasonBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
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
        SizedBox(
          height: Sizes.size30.h,
        ),
        GestureDetector(onTap: (){AppRouterNavigator.pushTo(context, AppRoutes.ticketReasonReasons);},
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w),
            child: CustomText.label(
              title: LocaleKeys.cancel_booking.tr(),
              textStyle: StylesManager.regular(
                  fontSize: FontManager.f14, color: AppColors.gray70),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w),
          child: Divider(
            height: 14,
            thickness: 1.5,
            color: AppColors.gray70,
          ),
        )
      ],
    );
  }
}
