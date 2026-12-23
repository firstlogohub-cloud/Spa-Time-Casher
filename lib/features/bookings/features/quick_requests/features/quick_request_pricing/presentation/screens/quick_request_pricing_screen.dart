import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../core/constants/app_colors.dart';
import '../../../../../../../../core/constants/enums.dart';
import '../../../../../../../../core/constants/font_manager.dart';
import '../../../../../../../../core/constants/size_manager.dart';
import '../../../../../../../../core/constants/spacing.dart';
import '../../../../../../../../core/theme/styles_manager.dart';
import '../../../../../../../../core/widget/app_dialog.dart';
import '../../../../../../../../core/widget/custom_app_bar.dart';
import '../../../../../../../../core/widget/custom_elevated_button.dart';
import '../../../../../../../../core/widget/custom_empty_view.dart';
import '../../../../../../../../core/widget/custom_error_view.dart';
import '../../../../../../../../core/widget/custom_text.dart';
import '../../../../../../../../generated/locale_keys.g.dart';
import '../../../../data/models/quick_requests_response_model/quick_requests_response_model.dart';
import '../../../quick_request_details/presentation/controllers/quick_request_details_controller.dart';
import '../controllers/quick_request_pricing_controller.dart';
import '../../../../presentation/utils/quick_request_formatter.dart';
import '../../../../presentation/widgets/quick_request_common.dart';
import '../widgets/quick_specialist_tile.dart';

class QuickRequestPricingScreen extends StatelessWidget {
  final QuickRequestModel request;

  const QuickRequestPricingScreen({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.edGrayColor,
      appBar: CustomAppBar(
        title: LocaleKeys.quick_your_offer.tr(),
        leading: const BackButton(),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: ListView(
          padding: EdgeInsets.fromLTRB(
              Sizes.size16.w, Sizes.size8.h, Sizes.size16.w, Sizes.size24.h),
          children: [
            CustomText(
              '${QuickRequestFormatter.serviceTitle(context, request)} · ${QuickRequestFormatter.window(context, request)}',
              textAlign: TextAlign.center,
              style: StylesManager.regular(
                  fontSize: FontManager.f13, color: AppColors.gray70),
            ),
            Sizes.size14.h.verticalSpace,
            _PriceField(requestId: request.id!, serverCurrency: request.pricing?.currency),
            Sizes.size20.h.verticalSpace,
            CustomText(
              LocaleKeys.quick_assign_specialist.tr(),
              style: StylesManager.bold(
                  fontSize: FontManager.f13, color: AppColors.gray70),
            ),
            Sizes.size10.h.verticalSpace,
            _SpecialistsList(requestId: request.id!),
          ],
        ),
      ),
      bottomNavigationBar: QuickBottomActions(children: [
        _SendOfferButton(requestId: request.id!),
      ]),
    );
  }
}

class _SendOfferButton extends ConsumerWidget {
  final int requestId;

  const _SendOfferButton({required this.requestId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(quickRequestPricingControllerProvider(requestId));
    final canSend = state.isReadyToSend && !state.isSending && !state.isSent;

    return CustomElevatedButton(
      height: Sizes.size48.h,
      title: _label(state),
      backgroundColor: canSend ? AppColors.primaryColor : AppColors.c1Color,
      borderSideColor: canSend ? AppColors.primaryColor : AppColors.c1Color,
      isLoading: state.isSending,
      onPress: canSend ? () => _send(context, ref) : null,
    );
  }

  String _label(QuickRequestPricingState state) {
    if (state.parsedPrice == null) return LocaleKeys.quick_write_price_first.tr();
    if (state.selectedSpecialistId == null) return LocaleKeys.quick_choose_specialist.tr();
    if (state.selectedSlot == null) return LocaleKeys.quick_choose_slot.tr();
    return LocaleKeys.quick_send_offer.tr();
  }

  Future<void> _send(BuildContext context, WidgetRef ref) async {
    FocusScope.of(context).unfocus();
    final provider = quickRequestPricingControllerProvider(requestId);
    // ignore it, no error dialog.
    final current = ref.read(provider);
    if (current.isSending || current.isSent) return;
    final message = await ref.read(provider.notifier).sendOffer();
    if (!context.mounted) return;

    if (message == null) {
      AppDialog.showAlert(
        context: context,
        title: LocaleKeys.error.tr(),
        message: ref.read(provider).sendError,
        okLabel: LocaleKeys.ok.tr(),
      );
      return;
    }

    await AppDialog.showAlert(
      context: context,
      title: LocaleKeys.success.tr(),
      message: message.isNotEmpty ? message : LocaleKeys.quick_offer_sent_success.tr(),
      okLabel: LocaleKeys.ok.tr(),
    );
    if (context.mounted) Navigator.of(context).popUntil((route) => route.isFirst);
  }
}

class _PriceField extends ConsumerStatefulWidget {
  final int requestId;

  final String? serverCurrency;

  const _PriceField({required this.requestId, this.serverCurrency});

  @override
  ConsumerState<_PriceField> createState() => _PriceFieldState();
}

class _PriceFieldState extends ConsumerState<_PriceField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: ref.read(quickRequestPricingControllerProvider(widget.requestId)).price,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notifier =
        ref.read(quickRequestPricingControllerProvider(widget.requestId).notifier);
    final detailsProvider = quickRequestDetailsControllerProvider(widget.requestId);
    final detailsCurrency = ref.exists(detailsProvider)
        ? ref.watch(detailsProvider).request?.pricing?.currency
        : null;
    final currencyLabel =
        QuickRequestFormatter.currency(detailsCurrency ?? widget.serverCurrency) ??
            '—';

    return QuickCard(
      padding: EdgeInsets.symmetric(horizontal: Sizes.size16.w, vertical: Sizes.size20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            LocaleKeys.quick_enter_price.tr(),
            style: StylesManager.bold(fontSize: FontManager.f13, color: AppColors.gray70),
          ),
          Sizes.size8.h.verticalSpace,
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  cursorColor: AppColors.primaryColor,
                  inputFormatters: [
                    const WesternDigitsInputFormatter(),
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(5),
                  ],
                  onChanged: notifier.onPriceChanged,
                  style: StylesManager.bold(
                      fontSize: FontManager.f28, color: AppColors.primaryColor),
                  decoration: InputDecoration(
                    hintText: '0',
                    hintStyle: StylesManager.bold(
                        fontSize: FontManager.f28, color: AppColors.c1Color),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: AppColors.d6gray, width: Sizes.size2),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: AppColors.primaryColor, width: Sizes.size2),
                    ),
                  ),
                ),
              ),
              Sizes.size10.w.horizontalSpace,
              CustomText(
                currencyLabel,
                key: const ValueKey('quick_price_currency'),
                style: StylesManager.bold(fontSize: FontManager.f16, color: AppColors.gray70),
              ),
            ],
          ),

          Sizes.size12.h.verticalSpace,
          Center(
            child: CustomText(
              LocaleKeys.quick_price_hint.tr(),
              textAlign: TextAlign.center,
              maxLines: 2,
              style: StylesManager.regular(fontSize: FontManager.f12, color: AppColors.gray70),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecialistsList extends ConsumerWidget {
  final int requestId;

  const _SpecialistsList({required this.requestId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = quickRequestPricingControllerProvider(requestId);
    final state = ref.watch(provider);
    final notifier = ref.read(provider.notifier);

    if (state.specialistsStatus == NetworkState.error) {
      return CustomErrorView(
        message: state.errorMessage,
        onRetry: notifier.loadSpecialists,
      );
    }
    if (state.specialistsStatus != NetworkState.success) {
      return Padding(
        padding: EdgeInsets.all(SizeManager.s24),
        child: Center(
          child: CircularProgressIndicator(color: AppColors.primaryColor),
        ),
      );
    }
    if (state.specialists.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: Sizes.size24.h),
        child: CustomEmptyView(
          icon: Icons.person_off_outlined,
          message: LocaleKeys.quick_no_specialists.tr(),
        ),
      );
    }

    return Column(
      children: [
        for (final specialist in state.specialists)
          if (specialist.id != null)
            Padding(
              padding: EdgeInsets.only(bottom: Sizes.size10.h),
              child: QuickSpecialistTile(
                specialist: specialist,
                isOpen: state.selectedSpecialistId == specialist.id,
                selectedSlot: state.selectedSlot,
                onTap: () => notifier.toggleSpecialist(specialist.id!),
                onSlotSelected: (slot) => notifier.selectSlot(specialist.id!, slot),
              ),
            ),
      ],
    );
  }
}