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
import 'package:lsm_app/features/auth/presentation/screens/register_password_screen.dart';
import 'package:lsm_app/features/auth/presentation/widgets/privacy_terms_widget.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class RegisterNameScreen extends ConsumerStatefulWidget {
  const RegisterNameScreen({super.key});
  static const String routeName = '/register-name-screen';

  @override
  ConsumerState<RegisterNameScreen> createState() => _RegisterNameScreenState();
}

class _RegisterNameScreenState extends ConsumerState<RegisterNameScreen> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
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
            TextHeader("What's your name?"),
            30.verticalSpace,
            AppField(
              title: 'First name',
              controller: _firstNameController,
              validator: AppValidations.validatedName,
              hintText: 'Enter first name',
            ),
            10.verticalSpace,
            AppField(
              title: 'Last name',
              controller: _lastNameController,
              validator: AppValidations.validatedName,
              hintText: 'Enter last name',
            ),
            Spacer(flex: 2),
            CustomButton(
              title: 'Continue',
              onTap: () {
                if (!formKey.currentState!.validate()) return;

                ref
                    .read(authProvider.notifier)
                    .updateUserDetails(
                      context,
                      firstName: _firstNameController.text,
                      lastName: _lastNameController.text,
                    );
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
