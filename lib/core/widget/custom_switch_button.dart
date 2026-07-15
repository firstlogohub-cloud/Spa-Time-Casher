import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
class CustomSwitchButton extends StatelessWidget {
  final bool state;
  final ValueChanged<bool>? onChanged;
  const CustomSwitchButton({super.key, required this.state, this.onChanged});

  @override
  Widget build(BuildContext context) {
  //  return   Widget _switchButton(HomeState homeState) {

      return  Switch(
        value: state,
        activeThumbColor: AppColors.whiteColor,
        activeTrackColor: AppColors.green,

        inactiveThumbColor: AppColors.whiteColor,
        inactiveTrackColor: AppColors.redColor,

        trackOutlineColor: WidgetStateProperty.resolveWith<Color>(
              (states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.green;
            }
            return  AppColors.redColor;
          },
        ),

        trackOutlineWidth: WidgetStateProperty.all(2),

        // activeThumbColor: AppColors.whiteColor,
        //     activeTrackColor: AppColors.primaryColor,
        //     inactiveThumbColor: AppColors.whiteColor,
        //     inactiveTrackColor: AppColors.redColor,
//       trackOutlineColor: WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states) {
// if (states.contains(WidgetState.e)) {
// return Colors.black;
// }
// return null; }),
// U
        //AppColors.whiteColor,
        // activeTrackColor:AppColors.redColor ,
        // activeThumbColor: AppColors.whiteColor,
        onChanged: onChanged
            //(value)=>ref.read(homeControllerProvider.notifier).toggleOnlineOfflineCenter(),

      );
    }

}
