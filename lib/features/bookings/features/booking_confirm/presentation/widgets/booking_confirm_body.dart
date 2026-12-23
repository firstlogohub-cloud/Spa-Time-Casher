import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:spatime_cashier/core/auth/session_rejection.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:spatime_cashier/app/router/app_routes.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';
import 'package:spatime_cashier/core/utils/helper/validation_service.dart';
import 'package:spatime_cashier/core/widget/custom_elevated_button.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/core/widget/custom_text_field.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../app/router/app_route_navigator.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/utils/extension/num_extension.dart';
import '../../../../../../core/widget/ticket_widget.dart';
import '../../../../presentation/controllers/bookings_controller.dart';
import '../../../../presentation/utills/order_utils.dart';
import '../../../../presentation/widgets/home_visit_location_section.dart';
import '../../../booking_details/presentation/widgets/booking_service_section.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class BookingConfirmBody extends ConsumerStatefulWidget {
  const BookingConfirmBody({super.key});

  @override
  ConsumerState<BookingConfirmBody> createState() => _BookingConfirmBodyState();
}

class _BookingConfirmBodyState extends ConsumerState<BookingConfirmBody> {
  final TextEditingController cashierCode = TextEditingController();
  final _codeErrorKey = GlobalKey();

  /// Shown under the code row: the 80x35 field cannot hold a sentence.
  String? _codeError;

  /// Returns whether the code can be sent, and shows the message if it cannot.
  bool _validateCode() {
    final error = ValidationService.cashierCodeValidation(cashierCode.text);
    setState(() => _codeError = error);
    if (error == null) return true;
    // The row can be the last thing on the page, leaving the message below it
    // outside the visible area.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final errorContext = _codeErrorKey.currentContext;
      if (errorContext == null || !errorContext.mounted) return;
      Scrollable.ensureVisible(
        errorContext,
        duration: const Duration(milliseconds: 200),
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
    });
    return false;
  }

  @override
  void dispose() {
    cashierCode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final order = ref.watch(bookingsControllerProvider).orderDetails;
    final firstItem = order.firstOrNull;
    final orderTypeName = OrderUtils.orderTypeName(firstItem?.orderType);

    ref.listen(
      bookingsControllerProvider.select((s) => s.cashierStatus),
      (previous, next) {
        if (next == NetworkState.success) {
          final orderDetails =
              ref.read(bookingsControllerProvider).orderDetails;
          // The next screen reloads the booking, which replaces this body with
          // a new one, so `ref` and `context` are no longer valid afterwards.
          final notifier = ref.read(bookingsControllerProvider.notifier);
          final router = GoRouter.of(context);
          AppRouterNavigator.pushTo(
            context,
            AppRoutes.bookingComplete,
            extra: orderDetails.firstOrNull?.number,
          ).then((_) {
            notifier.loadTodayOrders(forceRefresh: true);
            router.pop();
          });
        } else if (next == NetworkState.error) {
          final errorMsg =
              ref.read(bookingsControllerProvider).updateErrorMessage;
          // The backend rejected the session: the cashier is taken to login.
          if (sessionRejected) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: CustomText.label(
                title: errorMsg ?? LocaleKeys.error.tr(),
                textStyle: StylesManager.medium(
                  fontSize: FontManager.f14,
                  color: AppColors.whiteColor,
                ),
              ),
              backgroundColor: AppColors.redColor,
            ),
          );
        }
      },
    );

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Sizes.size16.w,
                vertical: Sizes.size20.h,
              ),
              child: Column(
                spacing: Sizes.size10.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText.label(
                        title:
                            '${LocaleKeys.booking.tr()}: ($orderTypeName)',
                        textStyle: StylesManager.semiBold(
                          fontSize: FontManager.f12,
                          color: AppColors.black,
                        ),
                      ),
                      CustomText.label(
                        title: "#${firstItem?.number ?? ''}",
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.black,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      CustomText.label(
                        title: "${LocaleKeys.date.tr()}: ",
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.gray89,
                        ),
                      ),
                      CustomText.label(
                        title: displayDate(firstItem?.date),
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.gray89,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      CustomText.label(
                        title: "${LocaleKeys.customer.tr()}: ",
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.black,
                        ),
                      ),
                      CustomText.label(
                        title: firstItem?.client ?? '',
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                   Divider(
                    color: AppColors.black,
                    height: 0,
                    thickness: .5,
                  ),
                  Row(
                    children: [
                      CustomText.label(
                        title: '${LocaleKeys.mobile_number.tr()}: ',
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.black,
                        ),
                      ),
                      CustomText.label(
                        title: ltrText(firstItem?.mobileNo ?? ''),
                        textStyle: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                   Divider(
                    color: AppColors.black,
                    height: 0,
                    thickness: .5,
                  ),
                  HomeVisitLocationSection(order: firstItem),
                  SizedBox(
                    height: Sizes.size6.h,
                  ),
                  CustomText.label(
                    title: LocaleKeys.services.tr(),
                    textStyle: StylesManager.regular(
                      fontSize: FontManager.f14,
                      color: AppColors.black,
                    ),
                  ),
                  SizedBox(
                    height: Sizes.size20.h,
                  ),
                  const BookingServiceSection(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            CustomText(
                              '${LocaleKeys.payment_method.tr()}: ',
                              style: StylesManager.regular(
                                fontSize: FontManager.f14,
                                color: AppColors.black,
                              ),
                            ),
                            CustomText(
                              OrderUtils.paymentMethodLabel(firstItem?.paymentMethod),
                              style: StylesManager.semiBold(
                                fontSize: FontManager.f12,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          CustomText(
                            '${LocaleKeys.total.tr()}: ',
                            style: StylesManager.regular(
                              fontSize: FontManager.f14,
                              color: AppColors.black,
                            ),
                          ),
                          CustomText(
                            formatMoney(firstItem?.total),
                            style: StylesManager.semiBold(
                              fontSize: FontManager.f12,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (OrderUtils.canComplete(firstItem?.status))
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        '${LocaleKeys.cashier_code.tr()}: ',
                        style: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.black,
                        ),
                      ),
                      SizedBox(
                        height: Sizes.size35.h,
                        width: Sizes.size80.w,
                        child: CustomTextField(
                          borderColor: _codeError == null
                              ? AppColors.borderColor
                              : AppColors.redColor,
                          textColor: AppColors.black,
                          fontSize: FontManager.f12,
                          borderRadius: 10,
                          borderWidth: 1,
                          controller: cashierCode,
                          inputFormatters: const [WesternDigitsInputFormatter()],
                        ),
                      ),
                      CustomElevatedButton(
                        title: LocaleKeys.save.tr(),
                        onPress: () {
                          if (firstItem?.number == null) return;
                          if (_validateCode()) {
                            ref
                                .read(bookingsControllerProvider.notifier)
                                .updateOrderCheckCashierCode(
                                  firstItem!.number!,
                                  cashierCode.text.trim(),
                                  5,
                                );
                          }
                        },
                        height: Sizes.size35.h,
                        width: Sizes.size80.w,
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        fontSize: FontManager.f12,
                        isLoading: ref
                            .watch(bookingsControllerProvider)
                            .isCashierLoading,
                        fontWeight: FontWeight.w700,
                        backgroundColor: AppColors.primaryColor,
                      ),
                    ],
                  )
                  else
                    CustomText(
                      OrderUtils.statusLabel(firstItem?.status),
                      style: StylesManager.regular(
                        fontSize: FontManager.f14,
                        color: OrderUtils.labelColor(firstItem?.status),
                      ),
                    ),
                  if (_codeError != null)
                    Semantics(
                      key: _codeErrorKey,
                      liveRegion: true,
                      child: CustomText(
                        _codeError!,
                        style: StylesManager.regular(
                          fontSize: FontManager.f14,
                          color: AppColors.redColor,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        TicketWidget(
          orderStatus: firstItem?.status ?? 0,
          ticketId: firstItem?.ticketId,
          orderId: firstItem?.number,
        ),
      ],
    );
  }
}
