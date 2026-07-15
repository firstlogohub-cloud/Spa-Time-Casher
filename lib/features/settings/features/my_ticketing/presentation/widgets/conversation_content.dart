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
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class ConversationContent extends ConsumerStatefulWidget {
 final int ticketId;
  const ConversationContent(this. ticketId, {
    super.key,
  });

  @override
  ConsumerState<ConversationContent> createState() =>
      _ConversationContentState();
}

class _ConversationContentState extends ConsumerState<ConversationContent> {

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
        _sendWidget(comments.first?.sender??'')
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

  Widget _sendWidget(String sender) {
    final formKey = GlobalKey<FormState>();
    final commentCtrl = TextEditingController();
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
              title: LocaleKeys.reply.tr(),
              onPress: () {
                formKey.currentState!.validate()
                    ? ref
                        .read(myTicketingControllerProvider.notifier)
                        .sendComment(commentCtrl.text,widget.ticketId,sender)
                    : null;
              },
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
