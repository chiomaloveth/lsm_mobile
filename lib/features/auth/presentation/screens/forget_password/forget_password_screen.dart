// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/core/utils/validations.dart';
import 'package:lsm_app/features/auth/presentation/screens/forget_password/confirmation_code_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lsm_app/features/auth/presentation/widgets/privacy_terms_widget.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class ForgotPasswordEmailScreen extends StatefulWidget {
  const ForgotPasswordEmailScreen({super.key});

  static const String routeName = '/forgot-password-screen';

  @override
  State<ForgotPasswordEmailScreen> createState() =>
      _ForgotPasswordEmailScreenState();
}

class _ForgotPasswordEmailScreenState extends State<ForgotPasswordEmailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          60.verticalSpace,
          TextRegular(
            'Forgot password',
            color: context.colorScheme.onSecondary.withOpacity(0.5),
          ),
          TextHeader("What's your email?"),
          30.verticalSpace,
          AppField(
            title: 'Email',
            controller: TextEditingController(),
            validator: AppValidations.validatedEmail,
            hintText: 'Enter email',
          ),
          5.verticalSpace,
          TextRegular(
            'We’ll send you a confirmation code',
            color: context.colorScheme.onSecondary.withOpacity(0.5),
          ),
          Spacer(flex: 4),
          CustomButton(
            title: 'Continue',
            onTap: () {
              context.push(ForgotPasswordConfirmationScreen.routeName);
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
              TextRegular('Sign in', color: context.colorScheme.primary).onTap(
                onTap: () {
                  context.push(LoginScreen.routeName);
                },
              ),
            ],
          ),
          14.verticalSpace,
          Spacer(),
          PrivacyTermsWidget(),
          24.verticalSpace,
        ],
      ).padSymmetric(horizontal: AppSpacings.k16),
    );
  }
}
