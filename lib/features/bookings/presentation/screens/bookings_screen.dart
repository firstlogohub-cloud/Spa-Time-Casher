import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/core/widget/custom_app_bar.dart';
import 'package:spatime_cashier/features/bookings/presentation/widgets/bookings_body.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(title: LocaleKeys.bookings_tab.tr()),
        const Expanded(
          child: BookingsBody(),
        ),
      ],
    );
  }
}
