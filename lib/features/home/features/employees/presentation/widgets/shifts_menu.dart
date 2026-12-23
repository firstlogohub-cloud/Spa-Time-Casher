import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/features/home/features/employees/presentation/controllers/employees_controller.dart';

import '../../../../../../core/constants/enums.dart';
import '../../../../../../core/utils/extension/num_extension.dart';
import '../../data/models/employee_shifts_response_model/custom_employee_shifts_model/custom_employee_shifts_model.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class ShiftsMenu extends ConsumerWidget {
  const ShiftsMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(employeesControllerProvider);
    final employeeShiftsStatus = state.employeeShiftsStatus;
    final employeeShifts = state.employeeShifts;
    final selectedShift = state.selectedShift;

    return Container(
      width: Sizes.size70.w,
      height: Sizes.size35.h,
      padding: EdgeInsets.zero,
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderColor, width: Sizes.size1_5.w),
      ),
      child: employeeShiftsStatus == NetworkState.loading
          ?  Center(child: CircularProgressIndicator(color: AppColors.whiteColor,))
          : DropdownButtonHideUnderline(
              child: DropdownButton<CustomEmployeeShiftsModel?>(
                value: selectedShift,
                isDense: true,
                padding: EdgeInsets.symmetric(horizontal: Sizes.size6.w, vertical: Sizes.size6.h),
                isExpanded: true,
                dropdownColor: AppColors.primaryColor,
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Colors.white,
                  size: Sizes.size16.w,
                ),
                style: StylesManager.regular(
                  color: Colors.white,
                  fontSize: FontManager.f14,
                ),
                items: employeeShifts?.map((item) {
                  return DropdownMenuItem<CustomEmployeeShiftsModel?>(
                    value: item,
                    child: CustomText(
                      item?.name ?? '',
                      maxLines: 1,
                      style: StylesManager.regular(
                        fontSize: FontManager.f14,
                        color: AppColors.whiteColor,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  ref
                      .read(employeesControllerProvider.notifier)
                      .changeShift(value, context);
                },
              ),
            ),
    );
  }
}
