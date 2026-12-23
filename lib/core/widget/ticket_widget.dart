import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../app/router/app_route_navigator.dart';
import '../../app/router/app_routes.dart';
import '../../generated/locale_keys.g.dart';
import '../constants/app_colors.dart';
import '../theme/styles_manager.dart';
import '../utils/extension/num_extension.dart';
import '../widget/app_dialog.dart';
import '../../features/settings/features/my_ticketing/presentation/providers/ticket_ownership_provider.dart';
import 'custom_text.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

/// What a tap on the ticket bar does.
enum TicketBarAction {
  /// The booking already has a ticket: open its conversation.
  openTicket,

  /// No ticket yet and the booking can still be cancelled: open the
  /// cancellation ticket form (reason -> create_new_ticket).
  createTicket,

  /// No ticket and the booking is already rejected (2) or cancelled (6):
  /// a new cancellation ticket is not allowed.
  cannotCreate,
}

/// An existing ticket always wins, whatever the booking status: a cancelled
/// or rejected booking keeps its ticket and the cashier can still read it.
/// Only without one does the status decide whether a new cancellation
/// ticket may be opened (not for 2 rejected or 6 cancelled, as before).
///
/// [ticketId] is the booking's `ticket_id` from get_order_details (the
/// cashier endpoint has no `is_ticket`; a ticket id means one exists).
TicketBarAction ticketBarAction({required int? ticketId, required int orderStatus}) {
  if (ticketId != null && ticketId > 0) return TicketBarAction.openTicket;
  if (orderStatus == 2 || orderStatus == 6) return TicketBarAction.cannotCreate;
  return TicketBarAction.createTicket;
}

class TicketWidget extends StatelessWidget {
  final int orderStatus;

  /// The booking's `ticket_id` (never its number), null when it has none.
  final int? ticketId;

  /// The booking's number: the conversation checks with it whether the
  /// ticket is the cashier's own (only then can the cashier reply).
  final int? orderId;
  const TicketWidget({
    super.key,
    required this.orderStatus,
    this.ticketId,
    this.orderId,
  });

  void _onTap(BuildContext context) {
    switch (ticketBarAction(ticketId: ticketId, orderStatus: orderStatus)) {
      case TicketBarAction.openTicket:
        AppRouterNavigator.pushTo(
          context,
          AppRoutes.ticketConversation,
          extra: TicketConversationArgs(ticketId: ticketId!, orderId: orderId),
        );
      case TicketBarAction.createTicket:
        AppRouterNavigator.pushTo(context, AppRoutes.ticketReason);
      case TicketBarAction.cannotCreate:
        _showAlertDialog(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(key: const ValueKey('ticket-bar'), onTap: () => _onTap(context),
      child: Container(
        height: Sizes.size70.h,
        color: AppColors.c1Color,
        child: Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText.label(
                title: LocaleKeys.my_ticket.tr(),
                textStyle: StylesManager.semiBold(
                    fontSize: FontManager.f12, color: AppColors.black)),
            Icon(
              Icons.sticky_note_2,
              color: AppColors.black,
            )
          ],
        ),
      ),
    );
  }
  void _showAlertDialog(BuildContext context) {
    AppDialog.showAlert(
      context: context,
      title: LocaleKeys.alert.tr(),
      message: LocaleKeys.cannot_open_ticket.tr(),
      okLabel: LocaleKeys.ok.tr(),
    );
  }
}
