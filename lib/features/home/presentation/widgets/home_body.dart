import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/enums.dart';
import '../../../../core/theme/styles_manager.dart';
import '../../../../core/widget/custom_network_image_widget.dart';
import '../../../../core/widget/custom_text.dart';
import '../../../../core/widget/custom_error_view.dart';
import '../../../../core/widget/custom_empty_view.dart';
import '../../../../generated/locale_keys.g.dart';
import '../controllers/home_controller.dart';
import 'home_header_section.dart';
import 'specialist_list_tile.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class HomeBody extends ConsumerWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeControllerProvider);

    if (state.isLoading && state.homeData == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == NetworkState.error && state.homeData == null) {
      return CustomErrorView(
        message: state.errorMessage ?? LocaleKeys.error.tr(),
        onRetry: () => ref.read(homeControllerProvider.notifier).loadHomeData(),
      );
    }

    final homeData = state.homeData;
    if (homeData == null) {
      return const SizedBox.shrink();
    }

    final specialist = homeData.employees?.employees;

    return Column(
      children: [
        const HomeHeaderSection(),
        Expanded(
          child: RefreshIndicator(
            color: AppColors.primaryColor,
            onRefresh: () =>
                ref.read(homeControllerProvider.notifier).loadHomeData(),
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                CustomNetworkImageWidget(
                  imageUrl: (homeData.employees?.center != null &&
                          homeData.employees!.center!.isNotEmpty)
                      ? "https://spa-time.net/uploads/${homeData.employees!.center!.first?.logo}"
                      : null,
                ),
                SliverToBoxAdapter(
                  child: ColoredBox(
                    color: AppColors.edGrayColor,
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: Sizes.size12.h),
                      child: CustomText.label(
                        title: LocaleKeys.specialists.tr(),
                        textStyle: StylesManager.medium(
                          fontSize: FontManager.f16,
                          color: AppColors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
                if (specialist?.isEmpty == true)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: ColoredBox(
                      color: AppColors.edGrayColor,
                      child: const CustomEmptyView(
                        icon: Icons.people_outline,
                      ),
                    ),
                  )
                else
                  SliverList.builder(
                    itemCount: specialist!.length,
                    itemBuilder: (context, index) {
                      final specialistData = specialist[index];
                      return SpecialistListTile(
                        specialistData: specialistData!,
                      );
                    },
                  ),
                SliverToBoxAdapter(child: SizedBox(height: Sizes.size16.h)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
