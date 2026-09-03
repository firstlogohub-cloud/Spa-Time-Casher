import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';
import 'package:spatime_cashier/features/home/features/employees/presentation/controllers/employees_controller.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../app/router/app_route_navigator.dart';
import '../../../../../../core/utils/extension/num_extension.dart';
import '../../../../../../core/widget/app_dialog.dart';
import '../../../../../../core/widget/custom_text.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class TimeSchedule extends ConsumerWidget {
  const TimeSchedule({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timeSlots = ref.watch(employeesControllerProvider);
    var timeSlotsList = timeSlots.slots;
    var selectedTime = timeSlots.selectedTime;

    return SingleChildScrollView(
      child: LayoutBuilder(
        builder: (context, constraints) {
          const spacing = 12.0;
          final itemWidth = constraints.maxWidth > 700
              ? (constraints.maxWidth - (spacing * 5)) / 6 // iPad
              : (constraints.maxWidth - (spacing * 3)) / 4; // iPhone

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: Sizes.size12.w, vertical: Sizes.size12.h),
            child: Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: timeSlotsList.map((slot) {
                final selectedDateTime = _checkTime(slot.timeStart!);
                final isElapsed = selectedDateTime.isBefore(DateTime.now());

                return SizedBox(
                  width: itemWidth,
                  child: TimeSlotChip(
                    time: slot.timeStart!,
                    timeActive: slot.isActive,
                    selected: selectedTime?.timeStart == slot.timeStart,
                    isElapsed: isElapsed,
                    onTap: () {
                      if (isElapsed) {
                        _showInvalidTimeDialog(context);
                        return;
                      }
                      if (!slot.isActive) {
                        return;
                      }
                      ref
                          .read(employeesControllerProvider.notifier)
                          .selectTime(slot);
                    },
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }

  void _showInvalidTimeDialog(BuildContext context) {
    AppDialog.showAlert(
      context: context,
      title: LocaleKeys.opps.tr(),
      message: LocaleKeys.cannot_select_time.tr(),
      okLabel: LocaleKeys.ok.tr(),
    );
  }
  DateTime _checkTime(String slot) {
    final now = DateTime.now();

    String normalizedSlot = slot
        .replaceAll('ص', 'AM')
        .replaceAll('م', 'PM');

    final selectedTime =
    DateFormat('hh:mm a', 'en').parse(normalizedSlot);

    return DateTime(
      now.year,
      now.month,
      now.day,
      selectedTime.hour,
      selectedTime.minute,
    );
  }
  // DateTime _checkTime(String slot) {
  //   print("$slot");
  //   final now = DateTime.now();
  //   final selectedTime = DateFormat('hh:mm a').parse(slot);
  //   return DateTime(
  //     now.year,
  //     now.month,
  //     now.day,
  //     selectedTime.hour,
  //     selectedTime.minute,
  //   );
  // }
}

class TimeSlotChip extends StatelessWidget {
  final String time;
  final bool selected;
  final VoidCallback? onTap;
  final bool timeActive;
  final bool isElapsed;
  const TimeSlotChip({
    super.key,
    required this.time,
    this.selected = false,
    this.onTap,
    required this.timeActive,
    this.isElapsed = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: Sizes.size4.h, horizontal: Sizes.size4.w),
        decoration: BoxDecoration(
          color: isElapsed
              ? AppColors.edGrayColor
              : (timeActive == false || selected
                  ? AppColors.redColor
                  : AppColors.green),
          borderRadius: BorderRadius.circular(30),
          border: isElapsed
              ? Border.all(color: AppColors.gray89.withValues(alpha: 0.25), width: 1)
              : null,
        ),
        child: Center(
          child: CustomText(
            time,
            style: StylesManager.regular(
              color: isElapsed ? AppColors.gray89.withValues(alpha: 0.25) : AppColors.whiteColor,
              fontSize: FontManager.f12,
            ),
          ),
        ),
      ),
    );
  }
}
