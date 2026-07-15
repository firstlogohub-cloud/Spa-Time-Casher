import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spatime_cashier/features/auth/presentation/screens/widgets/login_background_widget.dart';
import 'package:spatime_cashier/features/auth/presentation/screens/widgets/login_form_widget.dart';
import 'package:spatime_cashier/features/auth/presentation/screens/widgets/login_logo_widget.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const LoginBackgroundWidget(),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: Sizes.size32.w, vertical: Sizes.size24.h),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: Sizes.size420.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const LoginLogoWidget(),
                      SizedBox(height: Sizes.size48.h),
                      const LoginFormWidget(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
