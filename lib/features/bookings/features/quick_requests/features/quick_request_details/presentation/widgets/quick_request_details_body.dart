import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../core/constants/app_colors.dart';
import '../../../../../../../../core/constants/enums.dart';
import '../../../../../../../../core/constants/font_manager.dart';
import '../../../../../../../../core/constants/size_manager.dart';
import '../../../../../../../../core/constants/spacing.dart';
import '../../../../../../../../core/theme/styles_manager.dart';
import '../../../../../../../../core/widget/custom_text.dart';
import '../../../../../../../../generated/locale_keys.g.dart';
import '../../../../data/models/quick_requests_response_model/quick_requests_response_model.dart';
import '../controllers/quick_request_details_controller.dart';
import '../../../../presentation/utils/quick_request_formatter.dart';
import 'quick_customer_map.dart';
import '../../../../presentation/widgets/quick_request_common.dart';

class QuickRequestDetailsBody extends ConsumerWidget {
  final QuickRequestModel request;

  const QuickRequestDetailsBody({super.key, required this.request});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = quickRequestDetailsControllerProvider(request.id!);
    final state = ref.watch(provider);
    final details = state.request;
    final rivalsCount = details?.rivalsCount ?? 0;

    return RefreshIndicator(
      color: AppColors.primaryColor,
      onRefresh: ref.read(provider.notifier).loadDetails,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
            Sizes.size16.w, Sizes.size8.h, Sizes.size16.w, Sizes.size24.h),
        children: [
          CustomText(
            QuickRequestFormatter.serviceTitle(context, request),
            style: StylesManager.bold(fontSize: FontManager.f20),
          ),
          Sizes.size4.h.verticalSpace,
          CustomText(
            LocaleKeys.quick_request_from_customer.tr(),
            style: StylesManager.regular(fontSize: FontManager.f13, color: AppColors.gray70),
          ),
          Sizes.size14.h.verticalSpace,
          QuickCard(
            child: QuickInfoRows(rows: [
              (
                LocaleKeys.quick_requested_window.tr(),
                QuickRequestFormatter.window(context, request),
                null
              ),
              (LocaleKeys.quick_neighborhood.tr(), request.neighborhood ?? '-', null),
              (
                LocaleKeys.quick_distance.tr(),
                QuickRequestFormatter.distance(request.distanceKm),
                null
              ),
              (LocaleKeys.customer.tr(), details?.customer?.name ?? '-', null),
            ]),
          ),
          if (state.status == NetworkState.error) ...[
            Sizes.size12.h.verticalSpace,
            _DetailsErrorNote(
              message: state.errorMessage,
              onRetry: ref.read(provider.notifier).loadDetails,
            ),
          ],
          // Offer summary — separate card, only when an offer was sent.
          if ((details?.myOffer ?? request.myOffer) != null) ...[
            Sizes.size12.h.verticalSpace,
            _OfferPriceBanner(
              offer: (details?.myOffer ?? request.myOffer)!,
              currencyLabel: QuickRequestFormatter.currency(
                details?.pricing?.currency ?? request.pricing?.currency,
              ),
            ),
          ],
          Sizes.size12.h.verticalSpace,
          QuickCustomerMap(location: details?.map, isLoading: state.isLoading),
          if (rivalsCount > 0) ...[
            Sizes.size12.h.verticalSpace,
            _RivalsNote(count: rivalsCount),
          ],
        ],
      ),
    );
  }
}

class _DetailsErrorNote extends StatelessWidget {
  final String? message;
  final VoidCallback onRetry;

  const _DetailsErrorNote({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final text = message?.trim();
    return QuickCard(
      key: const ValueKey('quick_request_details_error'),
      borderColor: AppColors.redColor,
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded,
              size: Sizes.size18.sp, color: AppColors.redColor),
          Sizes.size8.w.horizontalSpace,
          Expanded(
            child: CustomText(
              text == null || text.isEmpty ? LocaleKeys.error_unexpected.tr() : text,
              style: StylesManager.regular(
                  fontSize: FontManager.f13, color: AppColors.redColor),
            ),
          ),
          TextButton(
            key: const ValueKey('quick_request_details_retry'),
            onPressed: onRetry,
            child: CustomText(
              LocaleKeys.try_again.tr(),
              style: StylesManager.bold(
                  fontSize: FontManager.f13, color: AppColors.primaryColor),
            ),
          ),
        ],
      ),
    );
  }
}

class _RivalsNote extends StatelessWidget {
  final int count;

  const _RivalsNote({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Sizes.size12.w, vertical: Sizes.size10.h),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(SizeManager.s12),
      ),
      child: Row(
        children: [
          Container(
            width: Sizes.size8.w,
            height: Sizes.size8.w,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              shape: BoxShape.circle,
            ),
          ),
          Sizes.size8.w.horizontalSpace,
          Expanded(
            child: CustomText(
              pluralText('quick_other_centers', count),
              style: StylesManager.bold(
                  fontSize: FontManager.f12, color: AppColors.thirdPrimaryColor),
            ),
          ),
        ],
      ),
    );
  }
}

/// Highlighted banner that shows the cashier's offer price.
/// Rendered as a separate card below the request-info card.
class _OfferPriceBanner extends StatelessWidget {
  final QuickRequestOfferModel offer;

  final String? currencyLabel;

  const _OfferPriceBanner({required this.offer, this.currencyLabel});

  @override
  Widget build(BuildContext context) {
    final price = offer.price;
    if (price == null) return const SizedBox.shrink();
    final commission = offer.commission;
    final rate = offer.commissionRate;
    final net = offer.net;

    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: Sizes.size16.w, vertical: Sizes.size14.h),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(SizeManager.s16),
        border: Border.all(
          color: AppColors.primaryColor.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: CustomText(
                  LocaleKeys.quick_your_offer.tr(),
                  style: StylesManager.regular(
                      fontSize: FontManager.f13, color: AppColors.primaryColor),
                ),
              ),
              CustomText(
                QuickRequestFormatter.money(price, currencyLabel),
                style: StylesManager.bold(
                    fontSize: FontManager.f18, color: AppColors.primaryColor),
              ),
            ],
          ),
          if (commission != null)
            _AmountRow(
              label: LocaleKeys.quick_commission.tr(args: [
                rate == null ? '-' : QuickRequestFormatter.amount(rate),
              ]),
              value: QuickRequestFormatter.money(commission, currencyLabel),
            ),
          if (net != null)
            _AmountRow(
              label: LocaleKeys.quick_net_for_center.tr(),
              value: QuickRequestFormatter.money(net, currencyLabel),
              isBold: true,
            ),
        ],
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _AmountRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: Sizes.size8.h),
      child: Row(
        children: [
          Expanded(
            child: CustomText(
              label,
              style: StylesManager.regular(
                  fontSize: FontManager.f12, color: AppColors.gray70),
            ),
          ),
          CustomText(
            value,
            style: isBold
                ? StylesManager.bold(fontSize: FontManager.f13)
                : StylesManager.regular(fontSize: FontManager.f13),
          ),
        ],
      ),
    );
  }
}
