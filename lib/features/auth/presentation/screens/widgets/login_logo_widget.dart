import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/constants/app_assets.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';


class LoginLogoWidget extends StatelessWidget {
  const LoginLogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return       SvgPicture.asset(
      Assets.images.logo,
      width: Sizes.size99.w,
      height: Sizes.size118_5.h,
    );
  }
}

