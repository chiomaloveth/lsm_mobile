import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/core/utils/validations.dart';
import 'package:lsm_app/features/auth/presentation/widgets/google_button.dart';
import 'package:lsm_app/features/auth/presentation/widgets/privacy_terms_widget.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const String routeName = '/login-screen';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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
          TextHeader("Enter sign in details"),
          30.verticalSpace,
          AppField(
            title: 'Email',
            controller: TextEditingController(),
            validator: AppValidations.validatedEmail,
            hintText: 'Enter email',
            suffix: Icon(Icons.remove_red_eye),
          ),
          10.verticalSpace,
          AppField(
            title: 'Password',
            controller: TextEditingController(),
            validator: AppValidations.validatePassword,
            hintText: 'Enter password',
            suffix: Icon(Icons.remove_red_eye),
          ),
          Spacer(flex: 2),
          CustomButton(title: 'Continue'),
          14.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpacings.k12,
            children: [
              TextRegular(
                'Don’t have an account?',
                color: context.colorScheme.onSecondary.withOpacity(0.5),
              ),
              TextRegular(
                'Sign up',
                color: context.colorScheme.primary,
              ).onTap(onTap: () {}),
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
