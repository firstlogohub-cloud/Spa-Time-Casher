import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/core/utils/helper/validation_service.dart';
import 'package:spatime_cashier/core/widget/custom_elevated_button.dart';
import 'package:spatime_cashier/core/widget/custom_text_field.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/ticket_comments_response_model/ticket_comments_response_model.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/theme/styles_manager.dart';
import '../../../../../../core/utils/extension/num_extension.dart';
import '../../../../../../core/widget/custom_text.dart';
import '../../../../../bookings/presentation/utills/order_utils.dart';
import '../../data/models/my_ticket_response_model/my_ticket_response_model.dart';
import '../controllers/my_ticketing_controller.dart';
import '../providers/ticket_ownership_provider.dart';
import '../../../../../../core/constants/enums.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class ConversationContent extends ConsumerStatefulWidget {
  final int ticketId;

  /// The booking it was opened from (null from My Tickets).
  final int? orderId;
  const ConversationContent(this.ticketId, {super.key, this.orderId});

  @override
  ConsumerState<ConversationContent> createState() =>
      _ConversationContentState();
}

class _ConversationContentState extends ConsumerState<ConversationContent> {
  // Kept across rebuilds, so typed text survives and nothing leaks.
  final _formKey = GlobalKey<FormState>();
  final _commentCtrl = TextEditingController();

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final comments = ref.read(myTicketingControllerProvider).comments;
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size16.h),
            itemCount: comments.length,
            separatorBuilder: (context, index) => SizedBox(
              height: Sizes.size8.h,
            ),
            itemBuilder: (context, index) {


              return _ticketCard(comments[index]);},
          ),
        ),
        if (_canReply)
          _sendWidget()
        else if (_notYours)
          _readOnlyNote(),
      ],
    );
  }

  Widget _ticketCard(MessageData? comment) {
    // final statusLabel = OrderUtils.statusLabel(ticket?.status);
    // final statusColor = OrderUtils.labelColor(ticket?.status);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: Sizes.size10.h),
      child: Column(
        spacing: Sizes.size6.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                comment?.sender ?? '',
                style: StylesManager.regular(
                  fontSize: FontManager.f12,
                  color: AppColors.c5Color,
                ),
              ),
              CustomText(
                comment?.commentDate ?? '',
                style: StylesManager.regular(
                  fontSize: FontManager.f12,
                  color: AppColors.c5Color,
                ),
              ),
            ],
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: Sizes.size12.w, vertical: Sizes.size12.h),
            decoration: BoxDecoration(
                border: Border.all(color: AppColors.black),
                borderRadius: BorderRadius.circular(12)),
            child: CustomText(
              comment?.content ?? '',
              textAlign: TextAlign.center,
              style: StylesManager.regular(
                fontSize: FontManager.f12,
                color: AppColors.c5Color,
              ),
            ),
          )
        ],
      ),
    );
  }

  /// Opened from a booking: only a ticket the cashier opened takes replies
  /// (checked with hasTicket). From My Tickets every ticket is the
  /// cashier's own.
  AsyncValue<bool?>? get _ownership => widget.orderId == null
      ? null
      : ref.watch(cashierOwnsBookingTicketProvider(widget.orderId!));

  bool get _notYours => _ownership?.valueOrNull == false;

  bool get _canReply {
    final ownership = _ownership;
    if (ownership == null) return true;
    return !ownership.isLoading && ownership.valueOrNull != false;
  }

  Widget _readOnlyNote() => SafeArea(
    child: Container(
      key: const ValueKey('ticket-reply-not-yours'),
      width: double.infinity,
      color: AppColors.c1Color.withValues(alpha: 0.3),
      padding: EdgeInsets.symmetric(
        horizontal: Sizes.size16.w,
        vertical: Sizes.size12.h,
      ),
      child: CustomText(
        LocaleKeys.ticket_reply_not_yours.tr(),
        style: StylesManager.regular(
          fontSize: FontManager.f12,
          color: AppColors.c5Color,
        ),
      ),
    ),
  );

  Future<void> _send() async {
    if (!_formKey.currentState!.validate()) return;
    final text = _commentCtrl.text.trim();
    final sent = await ref
        .read(myTicketingControllerProvider.notifier)
        .sendComment(text, widget.ticketId, LocaleKeys.ticket_from_me.tr());
    if (!mounted) return;
    if (sent) {
      // Only now: after a failure the text stays for another try.
      _commentCtrl.clear();
    } else {
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        SnackBar(content: Text(LocaleKeys.ticket_reply_failed.tr())),
      );
    }
  }

  Widget _sendWidget() {
    final sending =
        ref.watch(myTicketingControllerProvider).sendCommentStatus ==
        NetworkState.loading;
    final formKey = _formKey;
    final commentCtrl = _commentCtrl;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Sizes.size20.h,
          children: [
            Form(
              key: formKey,
              child: CustomTextField(
                controller: commentCtrl,
                validator: (value) =>
                    ValidationService.commentValidation(value),
                borderRadius: 12,
                borderColor: AppColors.black,textColor: AppColors.c5Color,
                borderWidth: 1,
              ),
            ),
            CustomElevatedButton(
              key: const ValueKey('ticket-reply-send'),
              title: LocaleKeys.reply.tr(),
              onPress: sending ? () {} : _send,
              height: Sizes.size35.h,
              width: Sizes.size70.w,
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              radius: 12,
              fontSize: FontManager.f12,
              fontWeight: FontWeight.w400,
              backgroundColor: AppColors.primaryColor,
              titleColor: AppColors.whiteColor,
            )
          ],
        ),
      ),
    );
  }
}
