// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/settings/presentation/screens/password_screen.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';
import 'package:lsm_app/shared/widgets/custom_appbar.dart';

class OldEmailScreen extends StatefulWidget {
  const OldEmailScreen({super.key});

  static const String routeName = '/ente-old-email-screen';

  @override
  State<OldEmailScreen> createState() => _OldEmailScreenState();
}

class _OldEmailScreenState extends State<OldEmailScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, title: 'Update email address'),
      body: Column(
        children: [
          Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextRegular(
                  "Update your email to stay connected.",
                  color: context.colorScheme.onSecondary.withOpacity(0.5),
                  fontSize: 16,
                ),
                30.verticalSpace,
                AppField(
                  title: 'Email',
                  hintText: 'Enter old password',
                  controller: emailController,
                ),

                Spacer(),
                CustomButton(
                  title: 'Update email',
                  onTap: () {
                    context.push(
                      PasswordScreen.routeName,
                      extra: 'Update email address',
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
