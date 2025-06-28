// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/custom_snack_bar.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/core/utils/validations.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lsm_app/features/auth/presentation/widgets/privacy_terms_widget.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class ForgotPasswordResetPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordResetPasswordScreen({super.key});
  static const String routeName = '/reset-password-screen';

  @override
  ConsumerState<ForgotPasswordResetPasswordScreen> createState() =>
      _ForgotPasswordResetPasswordScreenState();
}

class _ForgotPasswordResetPasswordScreenState
    extends ConsumerState<ForgotPasswordResetPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            60.verticalSpace,
            TextRegular(
              'Forgot password',
              color: context.colorScheme.onSecondary.withOpacity(0.5),
            ),
            TextHeader("Reset password"),
            30.verticalSpace,
            AppField(
              title: 'Create a password',
              controller: passwordController,
              validator: AppValidations.validatePassword,
              hintText: 'Enter new password',
              suffix: Icon(
                Icons.remove_red_eye,
                color: context.colorScheme.onPrimary,
              ),
            ),
            20.verticalSpace,
            AppField(
              title: 'Confirm password',
              controller: confirmPasswordController,
              validator: AppValidations.validatePassword,
              hintText: 'Confirm new password',
              suffix: Icon(
                Icons.remove_red_eye,
                color: context.colorScheme.onPrimary,
              ),
            ),
            Spacer(flex: 4),
            CustomButton(
              title: 'Continue',
              onTap: () {
                if (!formKey.currentState!.validate()) return;

                if (passwordController.text != confirmPasswordController.text) {
                  showCustomSnackBar(
                    context,
                    message: 'Passwords do not match',
                  );
                  return;
                }

                ref
                    .read(authProvider.notifier)
                    .resetPassword(
                      context,
                      password: passwordController.text,
                      confirmPassword: confirmPasswordController.text,
                    );
                // context.push(.routeName);
              },
            ),
            14.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: AppSpacings.k12,
              children: [
                TextRegular(
                  'Remember your password?',
                  color: context.colorScheme.onSecondary.withOpacity(0.5),
                ),
                TextRegular(
                  'Sign in',
                  color: context.colorScheme.primary,
                ).onTap(
                  onTap: () {
                    context.push(LoginScreen.routeName);
                  },
                ),
              ],
            ),
            Spacer(),
            PrivacyTermsWidget(),
            24.verticalSpace,
          ],
        ).padSymmetric(horizontal: AppSpacings.k16),
      ),
    );
  }
}
