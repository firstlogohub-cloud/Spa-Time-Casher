import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../app/router/app_route_navigator.dart';
import '../../../../../../app/router/app_routes.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/enums.dart';
import '../../../../../../core/constants/font_manager.dart';
import '../../../../../../core/constants/spacing.dart';
import '../../../../../../core/theme/styles_manager.dart';
import '../../../../../../core/widget/custom_empty_view.dart';
import '../../../../../../core/widget/custom_error_view.dart';
import '../../../../../../core/widget/custom_text.dart';
import '../../../../../../generated/locale_keys.g.dart';
import '../controllers/quick_requests_controller.dart';
import 'quick_request_card.dart';

/// The provider manages its own polling lifecycle — no initState / dispose
/// needed here. When this widget is removed from the tree it stops being a
/// Riverpod listener, so any in-flight state update is silently dropped
/// (no defunct-element crash).
class QuickRequestsBody extends ConsumerWidget {
  const QuickRequestsBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(quickRequestsControllerProvider);
    final controller = ref.read(quickRequestsControllerProvider.notifier);

    if ((state.isLoading || state.status == NetworkState.idle) &&
        state.requests.isEmpty) {
      return Center(
        child: CircularProgressIndicator(color: AppColors.primaryColor),
      );
    }

    if (state.status == NetworkState.error && state.requests.isEmpty) {
      return CustomErrorView(
        message: state.errorMessage,
        onRetry: () => controller.loadRequests(forceRefresh: true),
      );
    }

    // A failed refresh while rows are shown: keep them, but say they may be
    // out of date. The next successful poll removes this.
    final staleError = state.status == NetworkState.error
        ? state.errorMessage?.trim()
        : null;
    if (staleError != null && staleError.isNotEmpty) {
      return Column(
        children: [
          Container(
            key: const ValueKey('quick-requests-refresh-error'),
            width: double.infinity,
            margin: EdgeInsets.fromLTRB(
                Sizes.size16.w, Sizes.size4.h, Sizes.size16.w, 0),
            padding: EdgeInsets.symmetric(
                horizontal: Sizes.size12.w, vertical: Sizes.size8.h),
            decoration: BoxDecoration(
              color: AppColors.redColor.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(Sizes.size8.r),
            ),
            child: CustomText(
              staleError,
              style: StylesManager.regular(
                  fontSize: FontManager.f12, color: AppColors.redColor),
            ),
          ),
          Expanded(child: _list(context, ref, state, controller)),
        ],
      );
    }
    return _list(context, ref, state, controller);
  }

  Widget _list(
    BuildContext context,
    WidgetRef ref,
    QuickRequestsState state,
    QuickRequestsController controller,
  ) {
    return RefreshIndicator(
      color: AppColors.primaryColor,
      onRefresh: () => controller.loadRequests(forceRefresh: true),
      child: state.requests.isEmpty
          ? LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: constraints.maxHeight,
                  child: CustomEmptyView(
                    icon: Icons.bolt_outlined,
                    message: LocaleKeys.quick_no_requests.tr(),
                  ),
                ),
              ),
            )
          : ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                  Sizes.size16.w, Sizes.size4.h, Sizes.size16.w, Sizes.size24.h),
              itemCount: state.requests.length,
              separatorBuilder: (_, __) => Sizes.size12.h.verticalSpace,
              itemBuilder: (context, index) {
                final request = state.requests[index];
                return QuickRequestCard(
                  key: ValueKey(request.id ?? index),
                  request: request,
                  onTap: () {
                    if (request.id == null) return;
                    AppRouterNavigator.pushTo(
                      context,
                      AppRoutes.quickRequestDetails,
                      extra: request,
                    ).then((_) => controller.loadRequests(forceRefresh: true));
                  },
                );
              },
            ),
    );
  }
}