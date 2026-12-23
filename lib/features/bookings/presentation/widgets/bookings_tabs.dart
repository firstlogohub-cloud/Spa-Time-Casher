import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/font_manager.dart';
import '../../../../core/constants/size_manager.dart';
import '../../../../core/constants/spacing.dart';
import '../../../../core/theme/styles_manager.dart';
import '../../../../core/widget/custom_text.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../features/quick_requests/presentation/controllers/quick_requests_controller.dart';
import '../controllers/bookings_controller.dart';
import '../controllers/bookings_tab_controller.dart';

class BookingsTabs extends ConsumerWidget {
  const BookingsTabs({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(bookingsTabControllerProvider);
    final quickRequestsCount = ref.watch(
      quickRequestsControllerProvider.select(
        (s) => s.requests.where((r) => r.canPrice ?? false).length,
      ),
    );
    final controller = ref.read(bookingsTabControllerProvider.notifier);

    return Row(
      children: [
        Expanded(
          child: _TabPill(
            label: LocaleKeys.today_bookings_tab.tr(),
            isSelected: selected == BookingsTab.today,
            onTap: () {
              controller.select(BookingsTab.today);
              ref.read(bookingsControllerProvider.notifier).loadTodayOrders();
            },
          ),
        ),
        Sizes.size10.w.horizontalSpace,
        Expanded(
          child: _TabPill(
            label: LocaleKeys.quick_requests_tab.tr(),
            badge: quickRequestsCount,
            isSelected: selected == BookingsTab.quickRequests,
            onTap: () {
              controller.select(BookingsTab.quickRequests);
              ref.read(quickRequestsControllerProvider.notifier).loadRequests();
            },
          ),
        ),
      ],
    );
  }
}

class _TabPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final int badge;
  final VoidCallback onTap;

  const _TabPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.badge = 0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: Sizes.size40.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? null : AppColors.whiteColor,
          gradient: isSelected
              ? LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppColors.thirdPrimaryColor,
                    AppColors.secondPrimaryColor,
                    AppColors.primaryColor,
                  ],
                )
              : null,
          borderRadius: BorderRadius.circular(SizeManager.s12),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : AppColors.d6gray,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: CustomText(
                label,
                maxLines: 1,
                style: StylesManager.bold(
                  fontSize: FontManager.f13,
                  color: isSelected ? AppColors.whiteColor : AppColors.gray70,
                ),
              ),
            ),
            if (badge > 0) ...[
              Sizes.size6.w.horizontalSpace,
              Container(
                constraints: BoxConstraints(minWidth: Sizes.size20.w),
                padding: EdgeInsets.symmetric(horizontal: Sizes.size6.w, vertical: Sizes.size2.h),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.whiteColor : AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(SizeManager.s20),
                ),
                child: CustomText(
                  '$badge',
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  style: StylesManager.bold(
                    fontSize: FontManager.f11,
                    color: isSelected ? AppColors.primaryColor : AppColors.whiteColor,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}