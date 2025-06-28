// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/custom_snack_bar.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lsm_app/features/auth/presentation/widgets/pin_input_field.dart';
import 'package:lsm_app/features/auth/presentation/widgets/privacy_terms_widget.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';

class RegisterConfirmationScreen extends ConsumerStatefulWidget {
  const RegisterConfirmationScreen({super.key, required this.email});
  static const routeName = '/register-second-screen';

  final String email;
  @override
  ConsumerState<RegisterConfirmationScreen> createState() =>
      _RegisterConfirmationScreenState();
}

class _RegisterConfirmationScreenState
    extends ConsumerState<RegisterConfirmationScreen> {
  final TextEditingController _codeController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _codeController.dispose();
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
              'Sign up',
              color: context.colorScheme.onSecondary.withOpacity(0.5),
            ),
            TextHeader("Enter confirmation code"),
            30.verticalSpace,
            // pin input
            PinInputField(controller: _codeController),
            TextRegular(
              "Resend code in ${ref.watch(authProvider).resendTime}",
              color: context.colorScheme.primary,
              textAlign: TextAlign.center,
            ).onTap(
              onTap: () {
                if (ref.watch(authProvider).resendTime != "00:00") {
                  showCustomSnackBar(
                    context,
                    message: 'Please wait 1 minute to resend code',
                  );
                  return;
                }
                ref
                    .read(authProvider.notifier)
                    .registerUser(context, email: widget.email, resend: true);
              },
            ),
            Spacer(flex: 2),
            CustomButton(
              title: 'Continue',
              onTap: () {
                if (!formKey.currentState!.validate()) return;
                ref
                    .read(authProvider.notifier)
                    .verifyEmail(
                      context,
                      code: _codeController.text,
                      email: widget.email,
                    );
                // context.push(RegisterNameScreen.routeName);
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
