import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/styles_manager.dart';
import '../../../../core/widget/custom_switch_button.dart';
import '../../../../generated/locale_keys.g.dart';
import 'package:spatime_cashier/core/widget/app_dialog.dart';
import 'package:spatime_cashier/core/constants/enums.dart';
import '../controllers/home_controller.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/size_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class HomeHeaderSection extends ConsumerStatefulWidget {
  const HomeHeaderSection({super.key});

  @override
  ConsumerState<HomeHeaderSection> createState() => _HomeHeaderSectionState();
}

class _HomeHeaderSectionState extends ConsumerState<HomeHeaderSection> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeControllerProvider);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Sizes.size20.w, vertical: Sizes.size6.h),
      child: Row(
        children: [
          Expanded(child: _customSearchField()),
          Sizes.size20.w.horizontalSpace,
          CustomSwitchButton(
            state: homeState.centerStatus,
            onChanged: homeState.status == NetworkState.loading
                ? null
                : (value) async {
                    final success = await ref
                        .read(homeControllerProvider.notifier)
                        .toggleOnlineOfflineCenter();
                    if (success && context.mounted) {
                      AppDialog.showAlert(
                        context: context,
                        title: LocaleKeys.updated.tr(),
                        message: value
                            ? LocaleKeys.center_now_online.tr()
                            : LocaleKeys.center_now_offline.tr(),
                        okLabel: LocaleKeys.ok.tr(),
                      );
                    }
                  },
          )
        ],
      ),
    );
  }

  Widget _customSearchField() {
    return SizedBox(
      height: Sizes.size32.h,
      width: double.infinity,
      child: TextField(
        controller: _searchController,
        cursorColor: AppColors.primaryColor,
        cursorHeight: Sizes.size10.h,
        enabled: true,
        textAlign: TextAlign.center,
        onChanged: ref.read(homeControllerProvider.notifier).onSearchChanged,
        style: StylesManager.medium(
          color: AppColors.secondColor,
          decoration: TextDecoration.none,
          fontSize: FontManager.f14,
        ),
        decoration: InputDecoration(
          errorStyle: StylesManager.medium(
            fontSize: FontManager.f12,
            color: AppColors.redColor,
            // ,height: 0.07
          ),
          filled: true,
          fillColor: AppColors.whiteColor,
          hintText: LocaleKeys.search_here.tr(),
          errorMaxLines: 1,
          contentPadding: EdgeInsets.symmetric(horizontal: Sizes.size18.w),
          prefixIcon: Icon(Icons.search, size: Sizes.size20.h),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(SizeManager.s16)),
            borderSide: BorderSide(color: AppColors.whiteColor, width: Sizes.size1.w),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(SizeManager.s16)),
            borderSide: BorderSide(color: AppColors.whiteColor, width: Sizes.size1.w),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(SizeManager.s16)),
            borderSide: BorderSide(color: AppColors.whiteColor, width: Sizes.size1.w),
          ),
        ),
      ),
    );
  }
}
