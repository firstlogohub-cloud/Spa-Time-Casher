import 'package:flutter/material.dart';


import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/utils/extension/num_extension.dart';
import 'booking_action_button.dart';
import 'booking_info_section.dart';
import 'booking_service_section.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class BookingDetailsCardBody extends StatelessWidget {
  const BookingDetailsCardBody();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: Sizes.size10.w,vertical: Sizes.size10.h),
      child: Column(
        children: [
           BookingInfoSection(),

           SizedBox(height: Sizes.size20.h),

           Divider(color:   AppColors.black,height:0,thickness: .5,),

           SizedBox(height: Sizes.size20.h),

          // const _ClientSection(),
          //
          // const SizedBox(height: 20),

          const BookingServiceSection(),
          //
           SizedBox(height: Sizes.size16.h),
          //
          // Divider(color:   AppColors.black,height:0,thickness: .5,),
          //
          // const SizedBox(height: 16),
          //
          // const _SpecialistSection(),

           SizedBox(height: Sizes.size10.h),
          BookingActionButton()
          // Row(
          //   children: [
          //     Expanded(
          //       child: _ActionButton(
          //         text: 'Accept',
          //         color: Color(0xff67B512),
          //       ),
          //     ),
          //     const SizedBox(width: 20),
          //     Expanded(
          //       child: _ActionButton(
          //         text: 'Reject',
          //         color: Colors.red,
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }
}
