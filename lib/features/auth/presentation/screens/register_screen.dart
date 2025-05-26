// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/core/utils/validations.dart';
import 'package:lsm_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_second_screen.dart';
import 'package:lsm_app/features/auth/presentation/widgets/google_button.dart';
import 'package:lsm_app/features/auth/presentation/widgets/privacy_terms_widget.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class RegisterEmailScreen extends StatefulWidget {
  const RegisterEmailScreen({super.key});

  static const String routeName = '/register-screen';

  @override
  State<RegisterEmailScreen> createState() => _RegisterEmailScreenState();
}

class _RegisterEmailScreenState extends State<RegisterEmailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          60.verticalSpace,
          TextRegular(
            'Sign up',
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
          Spacer(flex: 2),
          CustomButton(title: 'Continue', onTap:(){
            context.push(RegisterConfirmationScreen.routeName);
          }),
          14.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpacings.k12,
            children: [
              TextRegular(
                'Already have an account?',
                color: context.colorScheme.onSecondary.withOpacity(0.5),
              ),
              TextRegular(
                'Sign in',
                color: context.colorScheme.primary,
              ).onTap(onTap: () {
                context.push(LoginScreen.routeName);
              }),
            ],
          ),
          14.verticalSpace,
          Row(
            spacing: AppSpacings.k8,
            children: [
              Expanded(
                child: Container(
                  height: 1,
                  color: context.colorScheme.onSecondary.withOpacity(0.2),
                ),
              ),
              TextRegular('or', fontSize: AppSpacings.k16),
              Expanded(
                child: Container(
                  height: 1,
                  color: context.colorScheme.onSecondary.withOpacity(0.2),
                ),
              ),
            ],
          ),
          14.verticalSpace,
          GoogleButton(),
          Spacer(),
          PrivacyTermsWidget(),
          24.verticalSpace,
        ],
      ).padSymmetric(horizontal: AppSpacings.k16),
    );
  }
}
