import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_name_screen.dart';
import 'package:lsm_app/features/auth/presentation/widgets/pin_input_field.dart';
import 'package:lsm_app/features/auth/presentation/widgets/privacy_terms_widget.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';

class RegisterConfirmationScreen extends StatefulWidget {
  const RegisterConfirmationScreen({super.key});
  static const routeName = '/register-second-screen';
  @override
  State<RegisterConfirmationScreen> createState() =>
      _RegisterConfirmationScreenState();
}

class _RegisterConfirmationScreenState
    extends State<RegisterConfirmationScreen> {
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
          TextHeader("Enter confirmation code"),
          30.verticalSpace,
          //TODO pin input
          PinInputField(),
          Spacer(flex: 2),
          CustomButton(
            title: 'Continue',
            onTap: () {
              context.push(RegisterNameScreen.routeName);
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
