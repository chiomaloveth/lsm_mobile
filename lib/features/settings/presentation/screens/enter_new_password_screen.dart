// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';
import 'package:lsm_app/shared/widgets/custom_appbar.dart';

class EnterNewPasswordScreen extends StatefulWidget {
  const EnterNewPasswordScreen({super.key});

  static const String routeName = '/enter-new-password-screen';

  @override
  State<EnterNewPasswordScreen> createState() => _EnterNewPasswordScreenState();
}

class _EnterNewPasswordScreenState extends State<EnterNewPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, title: 'Update Password'),
      body: Column(
        children: [
          Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
          Expanded(
            child: Column(
              children: [
                TextRegular(
                  "Update your password to regain full access into your account",
                  color: context.colorScheme.onSecondary.withOpacity(0.5),
                  fontSize: 16,
                ),
                30.verticalSpace,
                AppField(
                  title: 'New Password',
                  hintText: 'Enter new password',
                  controller: passwordController,
                ),
                10.verticalSpace,
                AppField(
                  title: 'Confirm Password',
                  hintText: 'Confirm new password',
                  controller: confirmPasswordController,
                ),
                Spacer(),
                CustomButton(
                  title: 'Continue',
                  onTap: () {
                    showDialog(
                      context: context,
                      builder:
                          (context) => AlertDialog(
                            title: FittedBox(
                              child: Row(
                                children: [
                                  TextHeader(
                                    'Password updated successfully',
                                    // fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    textAlign: TextAlign.center,
                                  ),
                                  10.horizontalSpace,
                                  Icon(
                                    Icons.cancel_rounded,
                                    color: context.colorScheme.onSecondary,
                                  ).onTap(onTap: () => context.pop()),
                                ],
                              ),
                            ),
                            content: TextRegular(
                              'Your password has been changed. You can now log in securely with your new credentials.',
                              color: context.colorScheme.onSecondary
                                  .withOpacity(0.5),
                              textAlign: TextAlign.center,
                            ),
                            actions: [
                              CustomButton(
                                title: 'Continue',
                                onTap: () {
                                  context.pushReplacement(
                                    LoginScreen.routeName,
                                  );
                                },
                              ),
                            ],
                          ),
                    );
                  },
                ),
                30.verticalSpace,
              ],
            ).padSymmetric(horizontal: 20),
          ),
        ],
      ),
    );
  }
}
