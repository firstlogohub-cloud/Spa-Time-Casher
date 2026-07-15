import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/styles_manager.dart';
import '../../../../../core/utils/helper/validation_service.dart';
import '../../../../../core/widget/custom_elevated_button.dart';
import '../../../../../core/widget/custom_text.dart';
import '../../../../../core/widget/custom_text_field.dart';
import '../../../../../generated/locale_keys.g.dart';
import '../../controllers/login_controller.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/constants/size_manager.dart';
import 'package:spatime_cashier/core/constants/spacing.dart';

class LoginFormWidget extends ConsumerStatefulWidget {
  const LoginFormWidget({super.key});

  @override
  ConsumerState<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends ConsumerState<LoginFormWidget> {
  final _loginFormKey = GlobalKey<FormState>();
  final _userNameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _userNameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(loginControllerProvider, (previous, next) {
      if (next.hasError) {
        _showErrorSnackBar(next.errorMessage!);
      }
    });

    final loginState = ref.watch(loginControllerProvider);

    return Form(
      key: _loginFormKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomText.label(
            title: LocaleKeys.email_or_mobile.tr(),
            textStyle: StylesManager.semiBold(
              fontSize: FontManager.f16,
              color: AppColors.whiteColor,
            ),
          ),
          Sizes.size15.h.verticalSpace,
          CustomTextField(
            controller: _userNameCtrl,
            validator: ValidationService.nameValidation,
            borderColor: AppColors.whiteColor,
            prefixIcon: Assets.icons.person2,
          ),
          Sizes.size15.h.verticalSpace,
          CustomText.label(
            title: LocaleKeys.password.tr(),
            textStyle: StylesManager.semiBold(
              fontSize: FontManager.f16,
              color: AppColors.whiteColor,
            ),
          ),
          Sizes.size15.h.verticalSpace,
          CustomTextField(
            controller: _passwordCtrl,
            validator: ValidationService.passwordValidation,
            borderColor: AppColors.whiteColor,
            prefixIcon: Assets.icons.lock,
            isPassword: true,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: loginState.isLoading ? null : _login,
          ),
          Sizes.size40.h.verticalSpace,
          CustomElevatedButton(
            title: LocaleKeys.login.tr(),
            titleColor: AppColors.primaryColor,
            backgroundColor: AppColors.whiteColor,
            onPress: loginState.isLoading ? null : _login,
            borderSideColor: AppColors.primaryColor,
            fontSize: FontManager.f16,
            fontWeight: FontWeight.w700,
            height: Sizes.size50.h,
            radius: SizeManager.s28,
            isLoading: loginState.isLoading,
          ),
        ],
      ),
    );
  }

  void _login() {
    FocusScope.of(context).unfocus();
    ref.read(loginControllerProvider.notifier).clearError();

    if (!_loginFormKey.currentState!.validate()) return;

    ref.read(loginControllerProvider.notifier).login(
          username: _userNameCtrl.text.trim(),
          password: _passwordCtrl.text,
        );
  }

  void _showErrorSnackBar(String message) {
    print('eeee${message}');
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: AppColors.redColor,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }
}
