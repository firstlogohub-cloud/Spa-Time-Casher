import 'package:flutter/material.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/constants/app_colors.dart';

class LoginBackgroundWidget extends StatelessWidget {
  const LoginBackgroundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(children: [

      Image.asset(Assets.images.loginBackground,height: double.infinity,width: double.infinity,fit: BoxFit.cover,),

      Container(height: double.infinity,width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primaryColor.withValues(alpha: 0.8),
              AppColors.secondPrimaryColor.withValues(alpha: 0.8),
              AppColors.thirdPrimaryColor.withValues(alpha: 0.8),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,

            stops: const [0.0, 0.4446, 1.0],
          ),
        ),
      ),
    ],);

    //   Container(
    //   width: double.infinity,
    //   height: double.infinity,
    //   decoration: BoxDecoration(
    //     gradient: LinearGradient(
    //       colors: [
    //         AppColors.primaryColor.withValues(alpha: 0.92),
    //         AppColors.secondPrimaryColor.withValues(alpha: 0.92),
    //         AppColors.thirdPrimaryColor.withValues(alpha: 0.92),
    //       ],
    //       begin: Alignment.topCenter,
    //       end: Alignment.bottomCenter,
    //       stops: const [0.0, 0.45, 1.0],
    //     ),
    //   ),
    // );
  }
}
