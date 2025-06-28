// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/core/utils/validations.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lsm_app/features/auth/presentation/widgets/pin_input_field.dart';
import 'package:lsm_app/features/auth/presentation/widgets/privacy_terms_widget.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';

class ForgotPasswordConfirmationScreen extends ConsumerStatefulWidget {
  final String email;

  const ForgotPasswordConfirmationScreen({super.key, required this.email});
  static const routeName = '/forgot-password-second-screen';
  @override
  ConsumerState<ForgotPasswordConfirmationScreen> createState() =>
      _ForgotPasswordConfirmationScreenState();
}

class _ForgotPasswordConfirmationScreenState
    extends ConsumerState<ForgotPasswordConfirmationScreen> {
  final formKey = GlobalKey<FormState>();
  final codeController = TextEditingController();

  @override
  void dispose() {
    codeController.dispose();
    super.dispose();
  }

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
            TextHeader("Enter confirmation code"),
            30.verticalSpace,
            PinInputField(
              controller: codeController,
              validator: AppValidations.validateOtp,
            ),
            TextRegular(
              "Resend code",
              color: context.colorScheme.primary,
            ).onTap(
              onTap: () {
                ref
                    .read(authProvider.notifier)
                    .forgotPassword(context, email: widget.email, resend: true);
              },
            ),
            Spacer(flex: 4),
            CustomButton(
              title: 'Continue',
              onTap: () {
                if (!formKey.currentState!.validate()) return;
                ref
                    .read(authProvider.notifier)
                    .verifyForgotPasswordOtp(
                      context,
                      email: widget.email,
                      otp: codeController.text,
                    );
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
