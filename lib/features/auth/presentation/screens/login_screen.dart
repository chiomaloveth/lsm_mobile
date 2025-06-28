// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/core/utils/validations.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/auth/presentation/screens/forget_password/forget_password_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_screen.dart';
import 'package:lsm_app/features/auth/presentation/widgets/google_button.dart';
import 'package:lsm_app/features/auth/presentation/widgets/privacy_terms_widget.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});
  static const String routeName = '/login-screen';

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isPasswordVisible = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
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
              'Sign in',
              color: context.colorScheme.onSecondary.withOpacity(0.5),
            ),
            TextHeader("Enter sign in details"),
            30.verticalSpace,
            AppField(
              title: 'Email',
              controller: emailController,
              validator: AppValidations.validatedEmail,
              hintText: 'Enter email',
              maxLines: 1,
            ),
            10.verticalSpace,
            AppField(
              title: 'Password',
              controller: passwordController,
              validator: AppValidations.validatePassword,
              hintText: 'Enter password',
              maxLines: 1,
              obscure: isPasswordVisible,
              suffix: Icon(
                Icons.remove_red_eye,
                color: context.colorScheme.onPrimary,
              ).onTap(
                onTap: () {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  });
                },
              ),
            ),
            4.verticalSpace,
            TextRegular(
              'Forgot password?',
              color: context.colorScheme.primary,
            ).onTap(
              onTap: () {
                context.push(ForgotPasswordEmailScreen.routeName);
              },
            ),
            Spacer(flex: 2),
            CustomButton(
              title: 'Continue',
              onTap: () {
                if (!formKey.currentState!.validate()) return;
                ref
                    .read(authProvider.notifier)
                    .login(
                      context,
                      email: emailController.text,
                      password: passwordController.text,
                    );
              },
            ),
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
                ).onTap(
                  onTap: () {
                    context.push(RegisterEmailScreen.routeName);
                  },
                ),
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
      ),
    );
  }
}
