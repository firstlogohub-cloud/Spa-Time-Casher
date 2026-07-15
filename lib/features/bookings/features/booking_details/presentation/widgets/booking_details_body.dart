import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';

import '../../../../../../core/constants/enums.dart';
import 'booking_details_card_body.dart';
import 'booking_details_card_header.dart';

class BookingDetailsBody extends ConsumerWidget {
  const BookingDetailsBody({super.key});

  @override
  Widget build(BuildContext context,ref) {
    var status = ref.watch(bookingsControllerProvider).isDetailsLoading;
    return status?Center(child: CircularProgressIndicator(color: AppColors.primaryColor,)):
      SingleChildScrollView(
        child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30.5),
          border: Border.all(
            color: AppColors.black,
          ),
        ),
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [BookingDetailsCardHeader(), BookingDetailsCardBody()],
        ),
            ),
      );
  }
}
