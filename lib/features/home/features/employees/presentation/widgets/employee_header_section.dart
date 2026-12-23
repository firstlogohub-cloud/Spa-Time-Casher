import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spatime_cashier/core/constants/app_assets.dart';
import 'package:spatime_cashier/core/theme/styles_manager.dart';
import 'package:spatime_cashier/core/widget/custom_avatar.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/features/home/data/models/home_data_model.dart';
import 'package:spatime_cashier/features/home/features/employees/presentation/controllers/employees_controller.dart';
import 'package:spatime_cashier/features/home/features/employees/presentation/widgets/shifts_menu.dart';
import 'package:spatime_cashier/generated/locale_keys.g.dart';

import '../../../../../../core/constants/app_colors.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import '../../../../../../core/widget/app_dialog.dart';
import '../../../../../../core/widget/custom_switch_button.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class EmployeeHeaderSection extends ConsumerStatefulWidget {
  final EmployeeData employee;
  const EmployeeHeaderSection({super.key, required this.employee});

  @override
  ConsumerState<EmployeeHeaderSection> createState() =>
      _EmployeeHeaderSectionState();
}

class _EmployeeHeaderSectionState extends ConsumerState<EmployeeHeaderSection> {
  late EmployeeData _employee;
  @override
  void initState() {
    super.initState();
    _employee = widget.employee;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(employeesControllerProvider.notifier)
          .initializeEmployeeStatus(_employee.status!);
      ref.read(employeesControllerProvider.notifier)
          .loadEmployeeData(
            context.locale.languageCode,
            _employee.id!,
            centerShiftId: _employee.centerShiftId,
          ); // ✅ دالة واحدة
    });
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   ref
    //       .read(employeesControllerProvider.notifier)
    //       .initializeEmployeeStatus(_employee.status!);
    //   ref.read(employeesControllerProvider.notifier)
    //     ..getEmployeeShifts(context.locale.languageCode)
    //     ..getEmployeeSchedule(_employee.id!);
    // });
  }

  @override
  Widget build(BuildContext context) {
    // final homeState = ref.watch(homeControllerProvider);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Sizes.size12.w, vertical: Sizes.size6.h),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              CustomAvatar(
                imageUrl: _employee.photoUrl,
                fallbackUrls: [_employee.photo],
              ),
              Sizes.size10.w.horizontalSpace,
              Expanded(
                child: Column(
                  //mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Expanded(
                            child: CustomText(
                          context.locale.languageCode == 'ar'
                              ? _employee.name?.ar ?? ''
                              : _employee.name?.en ?? '',
                          style: StylesManager.regular(fontSize: FontManager.f14),
                        )),
                        Sizes.size10.w.horizontalSpace,
                        ShiftsMenu(),
                        Sizes.size10.w.horizontalSpace,
                        Consumer(builder: (context, ref, child) {
                          final employeesState = ref
                              .watch(employeesControllerProvider);
                          final employeeStatus = employeesState.employeeStatus;
                          final isLoading = employeesState.status == NetworkState.loading;
                          return CustomSwitchButton(
                              state: employeeStatus != 2,
                              onChanged: isLoading
                                  ? null
                                  : (value) async {
                                      final success = await ref
                                          .read(employeesControllerProvider.notifier)
                                          .setOnlineOfflineEmployee(
                                              _employee.id!, value ? 1 : 2);
                                      if (success && context.mounted) {
                                        AppDialog.showAlert(
                                          context: context,
                                          title: LocaleKeys.updated.tr(),
                                          message: value
                                              ? LocaleKeys.specialist_now_online.tr()
                                              : LocaleKeys.specialist_now_offline.tr(),
                                          okLabel: LocaleKeys.ok.tr(),
                                        );
                                      }
                                    });
                        })
                      ],
                    ),
                    Sizes.size5.h.verticalSpace,
                    Divider(
                      color: AppColors.gray89,
                      height: 1,
                      thickness: .5,
                    )
                  ],
                ),
              )
            ],
          ),
          Sizes.size30.h.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                Assets.images.watch,
                width: Sizes.size24.w,
                height: Sizes.size24.w,
              ),
              Sizes.size10.w.horizontalSpace,
              CustomText(
                LocaleKeys.time.tr(),
                style: StylesManager.medium(
                    fontSize: FontManager.f14, color: AppColors.black),
              )
            ],
          )
        ],
      ),
    );
  }
}
