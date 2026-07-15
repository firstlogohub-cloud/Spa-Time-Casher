import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:spatime_cashier/core/widget/custom_app_bar.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../widgets/previous_bookings_body.dart';

class PreviousBookingsScreen extends StatelessWidget {
  const PreviousBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: CustomAppBar(title: LocaleKeys.previous_bookings.tr(),leading: BackButton(),) ,



            body: PreviousBookingsBody(),

    );
  }
}
