import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../app/router/app_route_navigator.dart';
import '../../app/router/app_routes.dart';
import '../../generated/locale_keys.g.dart';
import '../constants/app_colors.dart';
import '../theme/styles_manager.dart';
import '../utils/extension/num_extension.dart';
import '../widget/app_dialog.dart';
import 'custom_text.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class TicketWidget extends StatelessWidget {
  final int orderStatus;
  const TicketWidget({super.key, required this. orderStatus});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: (){orderStatus==2||orderStatus==6?_showAlertDialog(context):AppRouterNavigator.pushTo(context, AppRoutes.ticketReason);},
      child: Container(
        height: Sizes.size70.h,
        color: AppColors.c1Color,
        child: Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText.label(
                title: "My Tickting",
                textStyle: StylesManager.semiBold(
                    fontSize: FontManager.f12, color: AppColors.black)),
            Icon(
              Icons.sticky_note_2,
              color: AppColors.black,
            )
          ],
        ),
      ),
    );
  }
  void _showAlertDialog(BuildContext context) {
    AppDialog.showAlert(
      context: context,
      title: LocaleKeys.alert.tr(),
      message: LocaleKeys.cannot_open_ticket.tr(),
      okLabel: LocaleKeys.ok.tr(),
    );
  }
}
