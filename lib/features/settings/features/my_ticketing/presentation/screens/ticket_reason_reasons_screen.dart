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
import '../widgets/ticket_reason_reasons_body.dart';

// class TicketReasonReasonsScreen extends ConsumerWidget {
//   const TicketReasonReasonsScreen({super.key});

class TicketReasonReasonsScreen extends ConsumerStatefulWidget {

  const TicketReasonReasonsScreen({super.key,});

  @override
  ConsumerState<TicketReasonReasonsScreen> createState() =>
      _TicketReasonReasonsScreenState();
}

class _TicketReasonReasonsScreenState
    extends ConsumerState<TicketReasonReasonsScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() => ref
        .read(myTicketingControllerProvider.notifier)
        .getCancelTicketReasons());
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(myTicketingControllerProvider);
    final notifier = ref.read(myTicketingControllerProvider.notifier);
    return Scaffold(
      appBar: CustomAppBar(
        title: LocaleKeys.ticket.tr(),
        leading: BackButton(),
      ),
      body:switch(state.cancelTicketReasonsStatus) {
    NetworkState.idle    => const SizedBox.shrink(),
    NetworkState.loading => const Center(child: CircularProgressIndicator()),
    NetworkState.error   => CustomErrorView(
    message: state.errorMessage ?? LocaleKeys.error_unexpected.tr(),
    onRetry: notifier.getCancelTicketReasons,
    ),
    NetworkState.success =>  TicketReasonReasonsBody()

    // state.myTicket != null
    //     ? TicketContent(ticket: state.myTicket!)
    //       : CustomEmptyView(message: "No ticket found",)




});}}
