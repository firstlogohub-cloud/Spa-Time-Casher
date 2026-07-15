import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/font_manager.dart';
import '../../generated/locale_keys.g.dart';
import 'controller/navigation_controller.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class AppBottomNavigationBar extends ConsumerWidget {
  const AppBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navigationState = ref.watch(navigationControllerProvider);
    final navigationNotifier = ref.read(navigationControllerProvider.notifier);

    final selectedColor = AppColors.whiteColor;
    final unselectedColor = AppColors.d6gray;

    return    Container(
    decoration:  BoxDecoration(
    gradient: LinearGradient(
    begin: Alignment.centerRight,
    end: Alignment.centerLeft,
    colors: [AppColors.primaryColor, AppColors.secondPrimaryColor, AppColors.thirdPrimaryColor],
    stops: [0.0, 0.049, 1.0],
    )),
    child: SafeArea(top: false,
      child: BottomNavigationBar(
          currentIndex: navigationState.activeTab.index,
          onTap: (index) => navigationNotifier.changeTab(NavigationTab.values[index]),
          type: BottomNavigationBarType.fixed,

        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: AppColors.whiteColor,
        unselectedItemColor: AppColors.d6gray,

          selectedFontSize: FontManager.f11,
      //         unselectedFontSize: FontManager.f11,
      //         selectedLabelStyle: TextStyle(
      //           fontFamily: FontManager.fontFamily,
      //           fontWeight: FontWeight.w500,
      //           fontSize: FontManager.f11,
      //         ),
      //         unselectedLabelStyle: TextStyle(
      //           fontFamily: FontManager.fontFamily,
      //           fontWeight: FontWeight.w500,
      //           fontSize: FontManager.f11,
      //         ),
      // //
        selectedLabelStyle: TextStyle(
          fontFamily: FontManager.fontFamily,
          fontSize: FontManager.f15,
          fontWeight: FontWeight.w400,
          //color: AppColors.whiteColor,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: FontManager.fontFamily,
          fontSize: FontManager.f15,
          fontWeight: FontWeight.w400,
          // color: AppColors.d6gray,
        ),
      //
          items: [
            BottomNavigationBarItem(
              icon: _NavIcon(path: Assets.icons.home, color: unselectedColor),
              activeIcon: _NavIcon(path: Assets.icons.home, color: selectedColor),
              label: LocaleKeys.home_tab.tr(),
            ),
            BottomNavigationBarItem(
              icon: _NavIcon(path: Assets.icons.calender, color: unselectedColor),
              activeIcon: _NavIcon(path: Assets.icons.calender, color: selectedColor),
              label: LocaleKeys.bookings_tab.tr(),
            ),
            BottomNavigationBarItem(
              icon: _NavIcon(path: Assets.icons.settings, color: unselectedColor),
              activeIcon: _NavIcon(path: Assets.icons.settings, color: selectedColor),
              label: LocaleKeys.settings_tab.tr(),
            ),
          ],
        ),
    ),
    );
  }
}

class _NavIcon extends StatelessWidget {
  final String path;
  final Color color;

  const _NavIcon({required this.path, required this.color});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      path,
      width: Sizes.size24.w,
      height: Sizes.size24.h,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}
