import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../app/router/app_route_navigator.dart';
import '../../../../../../app/router/app_routes.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/theme/styles_manager.dart';
import '../../../../../../core/utils/extension/num_extension.dart';
import '../../../../../../core/widget/custom_text.dart';
import '../../../../../bookings/presentation/utills/order_utils.dart';
import '../../data/models/my_ticket_response_model/my_ticket_response_model.dart';
import '../controllers/my_ticketing_controller.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class TicketContent extends ConsumerWidget {
  final List<TicketData?> tickets;

  const TicketContent({super.key, required this.tickets});

  @override
  Widget build(BuildContext context, ref) {
    return RefreshIndicator(
      color: AppColors.primaryColor,
      onRefresh: () =>
          ref.read(myTicketingControllerProvider.notifier).getMyTicket(),
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w,vertical: Sizes.size16.h),
        itemCount: tickets.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) => _ticketCard(tickets[index],context),
      ),
    );
  }

  Widget _ticketCard(TicketData? ticket, BuildContext context) {
    final statusLabel = OrderUtils.statusLabel(ticket?.status);
    final statusColor = OrderUtils.labelColor(ticket?.status);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: Sizes.size10.h),
      child: InkWell(
      onTap: ()=>AppRouterNavigator.pushTo(context, AppRoutes.ticketConversation, extra: ticket!.id),
      //order.status==6?AppRouterNavigator.pushTo(context, AppRoutes.bookingCancel, extra: order.number):order.status==3?AppRouterNavigator.pushTo(context, AppRoutes.bookingConfirm, extra: order.number):AppRouterNavigator.pushTo(context, AppRoutes.bookingDetails, extra: order.number),
        child: Column(spacing: Sizes.size6.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [
                CustomText(
                  ticket?.ticketDate ?? '',
                  style: StylesManager.regular(
                    fontSize: FontManager.f12,
                    color: AppColors.c5Color,
                  ),
                ),
                Spacer(),
                CustomText(
                  LocaleKeys.ticket_number.tr(),
                  style: StylesManager.regular(
                    fontSize: FontManager.f12,
                    color: AppColors.c5Color,
                  ),
                ),
                CustomText(
                  ticket?.orderId.toString() ?? '',
                  style: StylesManager.regular(
                    fontSize: FontManager.f12,
                    color: AppColors.c5Color,
                  ),
                ),
              ],
            ),

            CustomText(
              ticket?.ticketTitle ?? '',
              maxLines: 2,
              style: StylesManager.regular(
                fontSize: FontManager.f12,
                color: AppColors.c5Color,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  LocaleKeys.order_number.tr(),
                  style: StylesManager.regular(
                    fontSize: FontManager.f12,
                    color: AppColors.c5Color,
                  ),
                ),
                CustomText(
                  ticket?.orderId.toString() ?? '',
                  style: StylesManager.regular(
                    fontSize: FontManager.f12,
                    color: AppColors.c5Color,
                  ),
                ),
                Spacer(),
                CustomText(
                  statusLabel,
                  style: StylesManager.regular(
                    fontSize: FontManager.f12,
                    color: statusColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
