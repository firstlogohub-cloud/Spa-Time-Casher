import 'package:spatime_cashier/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/widget/custom_empty_view.dart';
import 'package:spatime_cashier/core/widget/custom_error_view.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/features/bookings/presentation/widgets/order_card.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/my_ticket_response_model/my_ticket_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/controllers/my_ticketing_controller.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/presentation/widgets/ticket_content.dart';
import 'package:spatime_cashier/features/settings/features/previous_bookings/presentation/controllers/previous_bookings_controller.dart';
import 'package:spatime_cashier/features/settings/features/previous_bookings/presentation/widgets/previous_bookings_order_card.dart';

import '../../../../../../core/constants/enums.dart';
import 'conversation_content.dart';

class TicketConversationBody extends ConsumerWidget {
// final  List<TicketData?>? myTicket;
  final int ticketId;
  final int? orderId;
  const TicketConversationBody(this.ticketId, {super.key, this.orderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var comments = ref.watch(myTicketingControllerProvider).comments;
    return comments.isNotEmpty
        ? ConversationContent(ticketId, orderId: orderId)
        : CustomEmptyView(message: LocaleKeys.no_comments.tr());

  }
}

