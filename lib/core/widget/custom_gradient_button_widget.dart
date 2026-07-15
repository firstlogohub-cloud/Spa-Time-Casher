
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/size_manager.dart';

class CustomGradientButtonWidget extends StatelessWidget {
  // final String title;
  final VoidCallback onPress;
  final double? width;
  final double? height;
  final double? radius;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? titleColor;
  final Color? borderSideColor;
  final List<Color>? gradientColors;
  final Widget child;
  final double elevation;
  const CustomGradientButtonWidget({
    super.key,
    // required this.title,
    required this.onPress,
    this.width,
    this.height,
    this.radius,
    this.fontSize,
    this.fontWeight,
    this.titleColor,
    this.borderSideColor,
    this.gradientColors,required this.child,  this. elevation=0
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onPress,
      child: Material(
        color: Colors.transparent,
        child: Ink(
          height: height,
          //width: width,
          decoration: BoxDecoration(
             gradient: LinearGradient(
                      begin: Alignment.centerRight,
                      end: Alignment.centerLeft,
                      colors: gradientColors ??
                          [
                            AppColors.thirdPrimaryColor,
                            AppColors.secondPrimaryColor,
                            AppColors.primaryColor,

                          ],
                    ),
            // LinearGradient(
            //   colors: [Colors.purple, Colors.blue],
            // ),

            border: Border.all(
                      color: borderSideColor ?? AppColors.primary,
                    ),
            borderRadius: BorderRadius.circular(radius ?? SizeManager.s28),
          ),
            child:child
          //   GestureDetector(
          // //  borderRadius: BorderRadius.circular(25),
          //   onTap: onPress,
          //   child:child

            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 18),
            //   child: Row(
            //     mainAxisSize: MainAxisSize.min, // 👈 مهم علشان العرض ما يتمددش
            //     children: [
            //       Icon(Icons.login, color: Colors.white, size: 18),
            //       SizedBox(width: 8),
            //       Text(
            //         "تسجيل الدخول",
            //         style: TextStyle(color: Colors.white, fontSize: FontManager.f15),
            //       ),
            //     ],
            //   ),
            // ),
        //  ),
        ),
      ),
    );





  }
}