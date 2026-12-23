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


class MyTicketingScreen extends ConsumerWidget {
  const MyTicketingScreen({super.key});

  @override
  Widget build(BuildContext context,ref) {
    final state = ref.watch(myTicketingControllerProvider);
    final notifier = ref.read(myTicketingControllerProvider.notifier);
    return Scaffold(appBar: CustomAppBar(title: LocaleKeys.my_ticket.tr(),leading: BackButton(),) ,



            body:

 switch (state.myTicketStatus) {
      NetworkState.idle    => const SizedBox.shrink(),
        NetworkState.loading => const Center(child: CircularProgressIndicator()),
        NetworkState.error   => CustomErrorView(
          message: state.errorMessage ?? LocaleKeys.error_unexpected.tr(),
          onRetry: notifier.getMyTicket,
        ),
        NetworkState.success =>  MyTicketingBody(state.myTicket?.ticket)

        // state.myTicket != null
        //     ? TicketContent(ticket: state.myTicket!)
        //       : CustomEmptyView(message: "No ticket found",)

      },
    );
  }






}
