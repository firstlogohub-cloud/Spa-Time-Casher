import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spatime_cashier/core/constants/app_colors.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';
import 'package:spatime_cashier/core/widget/app_dialog.dart';
import 'package:spatime_cashier/core/widget/custom_gradient_button_widget.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/features/home/data/models/home_data_model.dart';
import 'package:spatime_cashier/features/home/features/employees/presentation/controllers/employees_controller.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class SaveTimeSchedule extends ConsumerStatefulWidget {
  final EmployeeData employee;

  const SaveTimeSchedule({super.key, required this.employee});

  @override
  ConsumerState<SaveTimeSchedule> createState() => _SaveTimeScheduleState();
}

class _SaveTimeScheduleState extends ConsumerState<SaveTimeSchedule> {
  @override
  Widget build(BuildContext context) {
    final status = ref.watch(employeesControllerProvider).bookTimeStatus;
    final isLoading = status == NetworkState.loading;

    // Fires once per transition, so a rebuild never shows a dialog again.
    ref.listen<EmployeesState>(employeesControllerProvider, (prev, next) {
      if (prev?.bookTimeStatus == next.bookTimeStatus) return;
      if (next.bookTimeStatus == NetworkState.success) {
        _showResultDialog(context, isSuccess: true, message: null);
      } else if (next.bookTimeStatus == NetworkState.error) {
        _showResultDialog(context,
            isSuccess: false, message: next.errorMessage);
      }
    });

    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    return Container(
      width: double.infinity,
      color: AppColors.whiteColor,
      padding: EdgeInsets.only(
        left: Sizes.size120.w,
        right: Sizes.size120.w,
        top: Sizes.size10.h,
        bottom: Sizes.size10.h + bottomPadding,
      ),
      child: CustomGradientButtonWidget(
        titleColor: AppColors.whiteColor,
        height: Sizes.size34.h,
        // The controller also ignores calls while a request is in flight.
        onPress: _bookTime,
        borderSideColor: AppColors.borderColor,
        child: Center(
          child: isLoading
              ? SizedBox(
                  width: Sizes.size20.w,
                  height: Sizes.size20.h,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.whiteColor,
                  ),
                )
              : Padding(
                  padding: EdgeInsets.symmetric(horizontal: Sizes.size8.w),
                  child: CustomText(
                    LocaleKeys.save.tr(),
                    maxLines: 1,
                    style: StylesManager.regular(
                      fontSize: FontManager.f15,
                      color: AppColors.whiteColor,
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  void _bookTime() {
    if (ref.read(employeesControllerProvider).bookTimeStatus ==
        NetworkState.loading) {
      return;
    }
    ref
        .read(employeesControllerProvider.notifier)
        .bookTime(widget.employee.id);
  }

  void _showResultDialog(BuildContext context,
      {required bool isSuccess, String? message}) {
    AppDialog.showAlert(
      context: context,
      barrierDismissible: false,
      title: isSuccess
          ? LocaleKeys.updated.tr()
          : LocaleKeys.error.tr(),
      message: isSuccess
          ? LocaleKeys.schedule_successfully_updated.tr()
          : (message ?? LocaleKeys.error_unexpected.tr()),
      okLabel: LocaleKeys.ok.tr(),
    );
  }
}
