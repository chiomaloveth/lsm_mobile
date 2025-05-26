import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/core/utils/validations.dart';
import 'package:lsm_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lsm_app/features/auth/presentation/widgets/privacy_terms_widget.dart';
import 'package:lsm_app/features/dashboard/presentation/screens/build_your_network_screen.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class RegisterUsernameScreen extends StatefulWidget {
  const RegisterUsernameScreen({super.key});
  static const String routeName = '/register-username-screen';

  @override
  State<RegisterUsernameScreen> createState() => _RegisterUsernameScreenState();
}

class _RegisterUsernameScreenState extends State<RegisterUsernameScreen> {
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
          TextHeader("Choose a username"),
          30.verticalSpace,
          AppField(
            title: 'Username',
            controller: TextEditingController(),
            validator: AppValidations.validatedEmail,
            hintText: 'Choose username',
          ),
          10.verticalSpace,
          Spacer(flex: 2),
          CustomButton(
            title: 'Continue',
            onTap: () {
              context.push(BuildYourNetworkScreen.routeName);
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
