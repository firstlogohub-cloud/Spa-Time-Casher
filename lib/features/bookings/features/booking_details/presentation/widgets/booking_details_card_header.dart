import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/utils/extension/num_extension.dart';
import '../../../../../../core/widget/custom_text.dart';
import '../../../../../../generated/locale_keys.g.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';


class BookingDetailsCardHeader extends StatelessWidget {
  const BookingDetailsCardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Sizes.size50.h,
      alignment: Alignment.center,
      decoration:  BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        //border: Border(top: BorderSide(color: AppColors.black),right:  BorderSide(color: AppColors.black),left:  BorderSide(color: AppColors.black)),

          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors:
                [
                  AppColors.thirdPrimaryColor,
                  AppColors.secondPrimaryColor,
                  AppColors.primaryColor,

                ],
          ),
      ),
      child:  CustomText(
LocaleKeys.new_booking.tr(),
        style: StylesManager.medium(fontSize: FontManager.f14,color: AppColors.whiteColor),

      ),
    );
  }
}