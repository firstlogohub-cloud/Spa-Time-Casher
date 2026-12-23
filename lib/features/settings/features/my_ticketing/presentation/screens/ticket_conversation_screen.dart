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
import '../widgets/ticket_conversation_body.dart';
import '../widgets/ticket_reason_body.dart';
import '../widgets/ticket_reason_reasons_body.dart';

// class TicketReasonReasonsScreen extends ConsumerWidget {
//   const TicketReasonReasonsScreen({super.key});

class TicketConversationScreen extends ConsumerStatefulWidget {
  final int ticketId;

  /// The booking it was opened from; null from My Tickets (the cashier's
  /// own tickets).
  final int? orderId;
  const TicketConversationScreen({
    super.key,
    required this.ticketId,
    this.orderId,
  });

  @override
  ConsumerState<TicketConversationScreen> createState() =>
      _TicketConversationScreenState();
}

class _TicketConversationScreenState
    extends ConsumerState<TicketConversationScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() => ref
        .read(myTicketingControllerProvider.notifier)
        .getTicketComments(widget.ticketId));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(myTicketingControllerProvider);
    final notifier = ref.read(myTicketingControllerProvider.notifier);
    return Scaffold(
      appBar: CustomAppBar(
        title: LocaleKeys.conversation.tr(),
        leading: BackButton(),
      ),
      body:switch(state.ticketCommentsStatus) {
    NetworkState.idle    => const SizedBox.shrink(),
    NetworkState.loading => const Center(child: CircularProgressIndicator()),
    NetworkState.error   => CustomErrorView(
    message: state.errorMessage ?? LocaleKeys.error_unexpected.tr(),
    onRetry: () => notifier.getTicketComments(widget.ticketId),
    ),
    NetworkState.success => TicketConversationBody(
          widget.ticketId,
          orderId: widget.orderId,
        )

    // state.myTicket != null
    //     ? TicketContent(ticket: state.myTicket!)
    //       : CustomEmptyView(message: "No ticket found",)




});}}
