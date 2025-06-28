// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/presentation/widgets/pin_input_field.dart';
import 'package:lsm_app/features/settings/presentation/screens/enter_new_password_screen.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/custom_appbar.dart';

class UpdatePasswordVerifyScreen extends StatefulWidget {
  const UpdatePasswordVerifyScreen({super.key});

  static const routeName = '/update-password-verify';

  @override
  State<UpdatePasswordVerifyScreen> createState() =>
      _UpdatePasswordVerifyScreenState();
}

class _UpdatePasswordVerifyScreenState
    extends State<UpdatePasswordVerifyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, title: 'Update Password'),
      body: Column(
        children: [
          Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextRegular(
                  "Enter the confirmation code sent to the email address connected with this account",
                  color: context.colorScheme.onSecondary.withOpacity(0.5),
                  fontSize: 16,
                ),
                30.verticalSpace,

                PinInputField(controller: TextEditingController()),
                TextRegular('Resend', color: context.colorScheme.primary),
                Spacer(),
                CustomButton(
                  title: 'Continue',
                  onTap: () {
                    context.push(EnterNewPasswordScreen.routeName);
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
