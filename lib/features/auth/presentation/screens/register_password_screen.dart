import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/core/utils/validations.dart';
import 'package:lsm_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_username_screen.dart';
import 'package:lsm_app/features/auth/presentation/widgets/privacy_terms_widget.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class RegisterPasswordScreen extends StatefulWidget {
  const RegisterPasswordScreen({super.key});
  static const String routeName = '/register-password-screen';

  @override
  State<RegisterPasswordScreen> createState() => _RegisterPasswordScreenState();
}

class _RegisterPasswordScreenState extends State<RegisterPasswordScreen> {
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
          TextHeader("Create a password"),
          30.verticalSpace,
          AppField(
            title: 'Create password',
            controller: TextEditingController(),
            validator: AppValidations.validatedEmail,
            hintText: 'Enter new password',
            suffix: Icon(
              Icons.remove_red_eye,
              color: context.colorScheme.onPrimary,
            ),
          ),
          10.verticalSpace,
          AppField(
            title: 'Confirm password',
            controller: TextEditingController(),
            validator: AppValidations.validatedEmail,
            hintText: 'Confirm new password',
            suffix: Icon(
              Icons.remove_red_eye,
              color: context.colorScheme.onPrimary,
            ),
          ),
          Spacer(flex: 2),
          CustomButton(
            title: 'Continue',
            onTap: () {
              context.push(RegisterUsernameScreen.routeName);
            },
          ),
          14.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpacings.k12,
            children: [
              TextRegular(
                'Already have an account?',
                color: context.colorScheme.onSecondary.withOpacity(0.5),
              ),
              TextRegular('Sign in', color: context.colorScheme.primary).onTap(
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
    );
  }
}
