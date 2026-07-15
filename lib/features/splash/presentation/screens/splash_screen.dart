import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/splash_destination.dart';
import '../constants/splash_constants.dart';
import '../controllers/splash_controller.dart';
import '../widgets/splash_background_widget.dart';
import '../widgets/splash_logo_widget.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _logoAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: SplashConstants.logoAnimationDuration,
    );
    _logoAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    _animationController.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) => _initialize());
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _initialize() async {
    final destination =
        await ref.read(splashControllerProvider.notifier).initialize();

    if (!mounted) return;
    _navigateTo(destination);
  }

  void _navigateTo(SplashDestination destination) {
    final route = switch (destination) {
      SplashDestination.home => AppRoutes.home,
      SplashDestination.login => AppRoutes.login,
    };
    context.go(route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const SplashBackgroundWidget(),
          Center(
            child: SplashLogoWidget(animation: _logoAnimation),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: Sizes.size48.h,
            child: Center(
              child: SizedBox(
                width: Sizes.size28.w,
                height: Sizes.size28.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: AppColors.whiteColor.withValues(alpha: 0.9),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
