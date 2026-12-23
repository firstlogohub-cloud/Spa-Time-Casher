import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../app/router/app_route_navigator.dart';
import '../../../../../../../../app/router/app_routes.dart';
import '../../../../../../../../core/constants/app_colors.dart';
import '../../../../../../../../core/constants/enums.dart';
import '../../../../../../../../core/constants/font_manager.dart';
import '../../../../../../../../core/constants/spacing.dart';
import '../../../../../../../../core/widget/custom_app_bar.dart';
import '../../../../../../../../core/theme/styles_manager.dart';
import '../../../../../../../../core/widget/custom_elevated_button.dart';
import '../../../../../../../../core/widget/custom_text.dart';
import '../../../../../../../../generated/locale_keys.g.dart';
import '../../../../data/models/quick_requests_response_model/quick_requests_response_model.dart';
import '../../../../presentation/controllers/quick_requests_controller.dart';
import '../../../../presentation/utils/quick_request_actions.dart';
import '../../../../presentation/utils/quick_request_formatter.dart';
import '../../../../presentation/widgets/quick_request_common.dart';
import '../controllers/quick_request_details_controller.dart';
import '../widgets/quick_request_details_body.dart';

class QuickRequestDetailsScreen extends ConsumerWidget {
  final QuickRequestModel initialRequest;

  const QuickRequestDetailsScreen({super.key, required QuickRequestModel request})
      : initialRequest = request;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = initialRequest.id;
    final fromQueue = ref.watch(quickRequestsControllerProvider
        .select((s) => s.requests.where((r) => r.id == id).firstOrNull));
    final queueLoaded = ref.watch(quickRequestsControllerProvider
        .select((s) => s.status == NetworkState.success));
    final details = id == null
        ? null
        : ref.watch(quickRequestDetailsControllerProvider(id)
            .select((s) => s.request));

    final leftQueue = queueLoaded && fromQueue == null;
    ref.listen<bool>(
      quickRequestsControllerProvider.select(
          (s) => s.status == NetworkState.success &&
              !s.requests.any((r) => r.id == id)),
      (previous, next) {
        if (next && previous != true && id != null) {
          ref.read(quickRequestDetailsControllerProvider(id).notifier).loadDetails();
        }
      },
    );

    final request = fromQueue ?? details ?? initialRequest;
    final isClosed = leftQueue &&
        !(details != null &&
            QuickRequestFormatter.isAwaitingConfirmation(details));

    final isAwaitingConfirmation = QuickRequestFormatter.canConfirm(request);
    final canPrice = QuickRequestFormatter.canPrice(request);

    Widget? bottomBar;
    if (isClosed) {
      bottomBar = QuickBottomActions(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: Sizes.size12.h),
            child: CustomText(
              LocaleKeys.quick_request_closed.tr(),
              textAlign: TextAlign.center,
              style: StylesManager.bold(
                  fontSize: FontManager.f14, color: AppColors.gray70),
            ),
          ),
        ],
      );
    } else if (isAwaitingConfirmation) {
      bottomBar = QuickBottomActions(
        children: [
          Row(
            children: [
              Expanded(
                child: CustomElevatedButton(
                  height: Sizes.size48.h,
                  title: LocaleKeys.accept.tr(),
                  backgroundColor: AppColors.green,
                  borderSideColor: AppColors.green,
                  isLoading: request.id != null &&
                      ref.watch(quickRequestsControllerProvider
                              .select((s) => s.acceptingRequestId)) ==
                          request.id,
                  onPress: () {
                    if (request.id != null) {
                      QuickRequestActions.accept(
                        context,
                        ref,
                        request.copyWith(customer: details?.customer),
                      );
                    }
                  },
                ),
              ),
              Sizes.size12.w.horizontalSpace,
              Expanded(
                child: CustomElevatedButton(
                  height: Sizes.size48.h,
                  title: LocaleKeys.reject.tr(),
                  backgroundColor: AppColors.redColor,
                  borderSideColor: AppColors.redColor,
                  isLoading: request.id != null &&
                      ref.watch(quickRequestsControllerProvider
                              .select((s) => s.rejectingRequestId)) ==
                          request.id,
                  onPress: () {
                    if (request.id != null) {
                      QuickRequestActions.reject(
                        context,
                        ref,
                        request.copyWith(customer: details?.customer),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      );
    } else if (canPrice) {
      bottomBar = QuickBottomActions(
        children: [
          Row(
            children: [
              Expanded(
                child: CustomElevatedButton(
                  height: Sizes.size48.h,
                  title: LocaleKeys.quick_ignore_request.tr(),
                  backgroundColor: AppColors.gray70,
                  borderSideColor: AppColors.gray70,
                  isLoading: request.id != null &&
                      ref.watch(quickRequestsControllerProvider
                              .select((s) => s.ignoringRequestId)) ==
                          request.id,
                  onPress: () {
                    if (request.id != null) {
                      QuickRequestActions.ignore(context, ref, request);
                    }
                  },
                ),
              ),
              Sizes.size12.w.horizontalSpace,
              Expanded(
                flex: 2,
                child: CustomElevatedButton(
                  height: Sizes.size48.h,
                  title: LocaleKeys.quick_price_request.tr(),
                  backgroundColor: AppColors.primaryColor,
                  borderSideColor: AppColors.primaryColor,
                  onPress: () => AppRouterNavigator.pushTo(
                    context,
                    AppRoutes.quickRequestPricing,
                    extra: request,
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    } else if (QuickRequestFormatter.canWithdraw(request)) {
      bottomBar = QuickBottomActions(
        children: [
          CustomElevatedButton(
            height: Sizes.size48.h,
            title: LocaleKeys.quick_withdraw_offer.tr(),
            backgroundColor: AppColors.redColor,
            borderSideColor: AppColors.redColor,
            isLoading: request.id != null &&
                ref.watch(quickRequestsControllerProvider
                        .select((s) => s.withdrawingRequestId)) ==
                    request.id,
            onPress: () {
              if (request.id != null) {
                QuickRequestActions.withdraw(context, ref, request);
              }
            },
          ),
        ],
      );
    }

    return Scaffold(
      backgroundColor: AppColors.edGrayColor,
      appBar: CustomAppBar(
        title: LocaleKeys.quick_request_details.tr(),
        leading: const BackButton(),
      ),
      body: QuickRequestDetailsBody(request: request),
      bottomNavigationBar: bottomBar,
    );
  }
}