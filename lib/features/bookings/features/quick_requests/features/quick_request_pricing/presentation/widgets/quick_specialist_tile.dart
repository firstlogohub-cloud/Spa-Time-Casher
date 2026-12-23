import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../core/constants/app_colors.dart';
import '../../../../../../../../core/constants/font_manager.dart';
import '../../../../../../../../core/constants/size_manager.dart';
import '../../../../../../../../core/constants/spacing.dart';
import '../../../../../../../../core/theme/styles_manager.dart';
import '../../../../../../../../core/widget/custom_avatar.dart';
import '../../../../../../../../core/widget/custom_text.dart';
import '../../../../../../../../generated/locale_keys.g.dart';
import '../../../../data/models/quick_specialists_response_model/quick_specialists_response_model.dart';
import '../../../../presentation/utils/quick_request_formatter.dart';

class QuickSpecialistTile extends StatelessWidget {
  final QuickSpecialistModel specialist;
  final bool isOpen;
  final String? selectedSlot;
  final VoidCallback onTap;
  final ValueChanged<String> onSlotSelected;

  const QuickSpecialistTile({
    super.key,
    required this.specialist,
    required this.isOpen,
    required this.selectedSlot,
    required this.onTap,
    required this.onSlotSelected,
  });

  @override
  Widget build(BuildContext context) {
    final slots = specialist.slots ?? [];
    final isAvailable = slots.isNotEmpty;

    return Opacity(
      opacity: isAvailable ? 1 : 0.5,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(SizeManager.s14),
          border: Border.all(
            color: isOpen ? AppColors.primaryColor : AppColors.d6gray,
            width: Sizes.size1_5,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: isAvailable ? onTap : null,
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: Sizes.size12.w, vertical: Sizes.size12.h),
                child: Row(
                  children: [
                    CustomAvatar(
                      imageUrl: specialist.photo,
                      width: Sizes.size40,
                      height: Sizes.size40,
                      radius: SizeManager.s20,
                    ),
                    Sizes.size12.w.horizontalSpace,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            QuickRequestFormatter.localizedName(context, specialist.name),
                            style: StylesManager.bold(fontSize: FontManager.f14),
                          ),
                          Sizes.size2.h.verticalSpace,
                          CustomText(
                            _statusLine(context, slots.length),
                            style: StylesManager.regular(
                                fontSize: FontManager.f12, color: AppColors.gray70),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      !isAvailable
                          ? Icons.remove
                          : isOpen
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                      color: AppColors.gray70,
                    ),
                  ],
                ),
              ),
            ),
            if (isOpen && isAvailable)
              Padding(
                padding: EdgeInsets.fromLTRB(
                    Sizes.size12.w, 0, Sizes.size12.w, Sizes.size12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      LocaleKeys.quick_available_slots.tr(),
                      style: StylesManager.bold(
                          fontSize: FontManager.f12, color: AppColors.gray70),
                    ),
                    Sizes.size8.h.verticalSpace,
                    Wrap(
                      spacing: Sizes.size8.w,
                      runSpacing: Sizes.size8.h,
                      children: [
                        for (final slot in slots)
                          _SlotChip(
                            label: QuickRequestFormatter.time(context, slot),
                            isSelected: slot == selectedSlot,
                            onTap: () => onSlotSelected(slot),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _statusLine(BuildContext context, int slotsCount) {
    if (slotsCount == 0) return LocaleKeys.quick_no_slots.tr();
    final availability = specialist.availability == 'now'
        ? LocaleKeys.quick_available_now.tr()
        : LocaleKeys.quick_available_from.tr(
            args: [QuickRequestFormatter.time(context, specialist.availableFrom)]);
    return '$availability · ${pluralText('quick_slots', slotsCount)}';
  }
}

class _SlotChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SlotChip({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SizeManager.s12),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: Sizes.size12.w, vertical: Sizes.size8.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor : AppColors.whiteColor,
          borderRadius: BorderRadius.circular(SizeManager.s12),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : AppColors.d6gray,
            width: Sizes.size1_5,
          ),
        ),
        child: CustomText(
          label,
          maxLines: 1,
          style: StylesManager.bold(
            fontSize: FontManager.f13,
            color: isSelected ? AppColors.whiteColor : AppColors.black,
          ),
        ),
      ),
    );
  }
}
