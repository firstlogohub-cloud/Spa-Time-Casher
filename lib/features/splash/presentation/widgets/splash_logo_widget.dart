import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_styles.dart';
import '../../../../generated/locale_keys.g.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class SplashLogoWidget extends StatelessWidget {
  final Animation<double> animation;

  const SplashLogoWidget({
    super.key,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.88, end: 1).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              Assets.images.logo,
              width: Sizes.size120.w,
              height: Sizes.size140.h,
            ),

          ],
        ),
      ),
    );
  }
}
