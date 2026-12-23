import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../core/constants/api_endpoints.dart';
import '../../../../../../core/di/providers/core_providers.dart';

/// What the conversation screen is opened with from a booking: the
/// booking's `ticket_id` and its number.
class TicketConversationArgs {
  const TicketConversationArgs({required this.ticketId, this.orderId});

  final int ticketId;
  final int? orderId;
}

/// Does booking [orderId] have a ticket the cashier opened (app_source c)?
/// GET hasTicket (cashier.jwt): 880 yes, 890 no; null when unknown.
///
/// get_order_details returns the booking's first ticket of ANY source. A
/// customer's ticket (app_source e) must stay read-only for the cashier:
/// send_comment would store the cashier's text in it as if the customer
/// had written it.
final cashierOwnsBookingTicketProvider =
    FutureProvider.autoDispose.family<bool?, int>((ref, orderId) async {
  try {
    final response = await ref.read(apiClientProvider).request<void>(
      url: ApiEndpoints.hasTicket,
      method: 'GET',
      queryParameters: {'order_id': orderId},
    );
    return switch (response.code) {
      880 => true,
      890 => false,
      _ => null,
    };
  } catch (_) {
    return null;
  }
});
