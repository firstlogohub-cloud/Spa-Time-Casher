import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/core/widget/custom_app_bar.dart';
import 'package:spatime_cashier/core/widget/custom_empty_view.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/widgets/my_ticketing_body.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../core/constants/enums.dart';
import '../../../../../../core/widget/custom_error_view.dart';
import '../controllers/my_ticketing_controller.dart';
import '../widgets/ticket_reason_body.dart';

class TicketReasonScreen extends ConsumerWidget {
  const TicketReasonScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {

    return Scaffold(
      appBar: CustomAppBar(
        title: LocaleKeys.ticket.tr(),
        leading: BackButton(),
      ),
      body:TicketReasonBody());
  }
}
