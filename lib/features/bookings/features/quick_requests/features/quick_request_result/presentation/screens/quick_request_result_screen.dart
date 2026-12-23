import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../core/constants/app_colors.dart';
import '../../../../../../../../core/constants/font_manager.dart';
import '../../../../../../../../core/constants/spacing.dart';
import '../../../../../../../../core/theme/styles_manager.dart';
import '../../../../../../../../core/widget/custom_app_bar.dart';
import '../../../../../../../../core/widget/custom_elevated_button.dart';
import '../../../../../../../../core/widget/custom_text.dart';
import '../../../../../../../../generated/locale_keys.g.dart';
import '../../../../presentation/utils/quick_request_formatter.dart';
import '../../../../presentation/widgets/quick_request_common.dart';
import '../models/quick_request_result.dart';

class QuickRequestResultScreen extends StatelessWidget {
  final QuickRequestResult result;

  const QuickRequestResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final request = result.request;
    final previous = result.previous;
    final accepted = result.accepted;
    final offer = accepted ? request.selectedOffer : previous?.myOffer;
    final customerName = previous?.customer?.name;
    final pricing = request.pricing;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _backToRequests(context);
      },
      child: Scaffold(
        backgroundColor: AppColors.edGrayColor,
        appBar: CustomAppBar(
          title: LocaleKeys.quick_request_details.tr(),
          leading: BackButton(onPressed: () => _backToRequests(context)),
        ),
        body: ListView(
          padding: EdgeInsets.fromLTRB(
              Sizes.size16.w, Sizes.size8.h, Sizes.size16.w, Sizes.size24.h),
          children: [
            _StatusHeader(result: result),
            Sizes.size16.h.verticalSpace,
            QuickCard(
              child: QuickInfoRows(rows: [
                if (!accepted && request.id != null)
                  (LocaleKeys.quick_request_number.tr(), '#${request.id}', null),
                (
                  LocaleKeys.service.tr(),
                  QuickRequestFormatter.serviceTitle(context, request),
                  null
                ),
                (
                  LocaleKeys.quick_requested_window.tr(),
                  QuickRequestFormatter.window(context, request),
                  null
                ),
                if (customerName != null && customerName.isNotEmpty)
                  (LocaleKeys.customer.tr(), customerName, null),
                if (result.bookingOrderId != null)
                  (LocaleKeys.booking_number.tr(), '${result.bookingOrderId}', null),
              ]),
            ),
            if (offer != null) ...[
              Sizes.size12.h.verticalSpace,
              _SectionTitle(accepted
                  ? LocaleKeys.quick_booking_info.tr()
                  : LocaleKeys.quick_rejected_offer.tr()),
              QuickCard(
                child: QuickInfoRows(rows: [
                  (
                    LocaleKeys.specialist.tr(),
                    QuickRequestFormatter.localizedName(
                        context, offer.specialist?.name),
                    null
                  ),
                  (
                    LocaleKeys.quick_session_time.tr(),
                    QuickRequestFormatter.dateTime(
                        context, offer.startsAt?.datetime),
                    null
                  ),
                  if (!accepted && offer.price != null)
                    (
                      LocaleKeys.quick_your_offer.tr(),
                      _money(offer.price, pricing?.currency),
                      null
                    ),
                ]),
              ),
            ],
            if (accepted && pricing != null) ...[
              Sizes.size12.h.verticalSpace,
              QuickCard(
                child: QuickInfoRows(rows: [
                  (
                    LocaleKeys.total.tr(),
                    _money(pricing.total, pricing.currency),
                    AppColors.primaryColor
                  ),
                ]),
              ),
            ],
          ],
        ),
        bottomNavigationBar: QuickBottomActions(children: [
          CustomElevatedButton(
            height: Sizes.size48.h,
            title: LocaleKeys.quick_back_to_requests.tr(),
            backgroundColor: AppColors.primaryColor,
            borderSideColor: AppColors.primaryColor,
            onPress: () => _backToRequests(context),
          ),
        ]),
      ),
    );
  }

  void _backToRequests(BuildContext context) {
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  static String _money(double? value, String? currency) =>
      QuickRequestFormatter.money(value, QuickRequestFormatter.currency(currency));
}

class _StatusHeader extends StatelessWidget {
  final QuickRequestResult result;

  const _StatusHeader({required this.result});

  @override
  Widget build(BuildContext context) {
    final color = result.accepted ? AppColors.green : AppColors.redColor;

    return QuickCard(
      padding: EdgeInsets.symmetric(
          horizontal: Sizes.size16.w, vertical: Sizes.size24.h),
      child: Column(
        children: [
          Container(
            width: Sizes.size72.w,
            height: Sizes.size72.w,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              result.accepted ? Icons.check_rounded : Icons.close_rounded,
              color: color,
              size: Sizes.size36.sp,
            ),
          ),
          Sizes.size12.h.verticalSpace,
          CustomText(
            result.accepted
                ? LocaleKeys.quick_booking_confirmed.tr()
                : LocaleKeys.quick_request_rejected.tr(),
            textAlign: TextAlign.center,
            style: StylesManager.bold(fontSize: FontManager.f18, color: color),
          ),
          if (result.accepted && result.message.isNotEmpty) ...[
            Sizes.size6.h.verticalSpace,
            CustomText(
              result.message,
              textAlign: TextAlign.center,
              maxLines: 3,
              style: StylesManager.regular(
                  fontSize: FontManager.f13, color: AppColors.gray70),
            ),
          ],
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: Sizes.size8.h),
      child: CustomText(
        title,
        style: StylesManager.bold(
            fontSize: FontManager.f13, color: AppColors.gray70),
      ),
    );
  }
}
