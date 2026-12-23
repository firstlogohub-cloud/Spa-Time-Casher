import 'package:spatime_cashier/core/localization/l10n.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:spatime_cashier/core/auth/bearer_token.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/date_symbol_data_custom.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:spatime_cashier/features/bookings/presentation/controllers/bookings_controller.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/ticket_comments_response_model/ticket_comments_response_model.dart';

import '../../../../../../core/di/providers/core_providers.dart';
import '../../../../../../core/constants/enums.dart';
import '../../../../../../core/utils/helper/date_formatter.dart';
import '../../../../../home/presentation/providers/home_providers.dart';
import '../../data/models/cancel_ticket_reasons_response_model/cancel_ticket_reasons_response_model.dart';
import '../../data/models/my_ticket_response_model/my_ticket_response_model.dart';
import '../providers/my_ticketing_providers.dart';

part 'my_ticketing_state.dart';
part 'my_ticketing_controller.freezed.dart';
part 'my_ticketing_controller.g.dart';

@riverpod
class MyTicketingController extends _$MyTicketingController {
  @override
  MyTicketingState build() {
    Future.microtask(getMyTicket);
    return const MyTicketingState();
  }

  Future<void> getMyTicket() async {
    state = state.copyWith(
      myTicketStatus: NetworkState.loading,
      errorMessage: null,
    );

    final centerId = _cashierId();

    if (centerId == null) {
      state = state.copyWith(
        myTicketStatus: NetworkState.error,
        errorMessage: L10n.centerSessionMissing,
      );
      return;
    }

    final response = await ref.read(getMyTicketingUseCaseProvider)(centerId);

    response.fold(
      (failure) => state = state.copyWith(
        myTicketStatus: NetworkState.error,
        errorMessage: _ticketMessage(
          failure,
          LocaleKeys.cashier_tickets_unavailable.tr(),
        ),
      ),
      (data) => state = state.copyWith(
        myTicketStatus: NetworkState.success,
        myTicket: data,
      ),
    );
  }

  Future<void> getCancelTicketReasons() async {
    state = state.copyWith(
      cancelTicketReasonsStatus: NetworkState.loading,
      errorMessage: null,
    );
    final response = await ref.read(getMyCancelTicketReasonsUseCaseProvider)();
    response.fold(
        (failure) => state = state.copyWith(
              cancelTicketReasonsStatus: NetworkState.error,
              errorMessage: failure.message,
            ),
        (data) => state = state.copyWith(
            cancelTicketReasonsStatus: NetworkState.success,
            cancelTicketReasons: data));
  }

  Future<void> addCancelTicketReasons(
      {required int reasonId, required String ticketTitle}) async {
    state = state.copyWith(
      addCancelTicketReasonsStatus: NetworkState.loading,
      errorMessage: null,
    );
    final cashierId = _cashierId();

    if (cashierId == null) {
      state = state.copyWith(
        myTicketStatus: NetworkState.error,
        addCancelTicketReasonsStatus: NetworkState.error,
        errorMessage: L10n.centerSessionMissing,
      );
      return;
    }
    var orderId = ref.read(bookingsControllerProvider).orderId;
    if (orderId == null) {
      state = state.copyWith(
        addCancelTicketReasonsStatus: NetworkState.error,
        errorMessage: L10n.unknownError,
      );
      return;
    }
    final response = await ref.read(addCancelTicketReasonsUseCaseProvider)(
        ticketTitle: ticketTitle,
        reasonId: reasonId,
        orderId: orderId,
        userId: cashierId);
    response.fold(
        (failure) => state = state.copyWith(
              addCancelTicketReasonsStatus: NetworkState.error,
              errorMessage: _ticketMessage(
                failure,
                LocaleKeys.cashier_ticket_create_unavailable.tr(),
              ),
            ),
        (data) => state =
            state.copyWith(addCancelTicketReasonsStatus: NetworkState.success));
  }



  int? _cashierId() {
    return ref.read(hiveServiceProvider).readCashierIdAsInt();
  }
  Future<void> getTicketComments(int ticketId) async {
    state = state.copyWith(
      ticketCommentsStatus: NetworkState.loading,
      errorMessage: null,
    );
    final response = await ref.read(getTicketCommentsUseCaseProvider)(ticketId);
    response.fold(
          (failure) => state = state.copyWith(
        ticketCommentsStatus: NetworkState.error,
        errorMessage: failure.message,
      ),
          (data) => state = state.copyWith(
        ticketCommentsStatus: NetworkState.success,
        comments: data.comments ?? [],
      ),
    );
  }
  // Future<int?> _resolveCenterId() async {
  //   final stored = await ref.read(secureStorageServiceProvider).readCenterId();
  //   if (stored == null || stored.trim().isEmpty) return null;
  //   return int.tryParse(stored.trim());
  // }

  /// Shows the reply at once and sends it (send_comment). True when the
  /// server stored it. On a failure the reply is taken off the list again.
  /// A second send while one is in flight is ignored.
  Future<bool> sendComment(String content, int ticketId, String sender) async {
    if (state.sendCommentStatus == NetworkState.loading) return false;
    final cashierId = _cashierId();
    if (cashierId == null) {
      state = state.copyWith(
        sendCommentStatus: NetworkState.error,
        errorMessage: L10n.centerSessionMissing,
      );
      return false;
    }
    final date = DateTime.now().toString().split('.').first;
    final pending =
        MessageData(sender: sender, content: content, commentDate: date);
    state = state.copyWith(
      sendCommentStatus: NetworkState.loading,
      errorMessage: null,
      comments: [...state.comments, pending],
    );
    final response = await ref.read(sendCommentUseCaseProvider)(
        userId: cashierId, ticketId: ticketId, content: content);
    return response.fold(
      (failure) {
        state = state.copyWith(
          sendCommentStatus: NetworkState.error,
          errorMessage: failure.message,
          comments: [
            for (final c in state.comments)
              if (!identical(c, pending)) c,
          ],
        );
        return false;
      },
      (_) {
        state = state.copyWith(sendCommentStatus: NetworkState.success);
        return true;
      },
    );
  }

  /// The ticket routes behind api.jwt (get_my_ticket_cashier,
  /// create_new_ticket) reject a cashier token (401 token_not_for_user):
  /// say so plainly instead of "contact the center administrator".
  String _ticketMessage(Failure failure, String roleMismatchText) =>
      tokenRoleMismatchCodes.contains(failure.errorCode?.toLowerCase())
      ? roleMismatchText
      : failure.message;
}
