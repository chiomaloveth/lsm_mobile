// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:lsm_app/features/settings/presentation/screens/new_email_screen.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';
import 'package:lsm_app/shared/widgets/custom_appbar.dart';

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({super.key, required this.title});

  final String title;

  static const String routeName = '/password-screen';

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, title: widget.title),
      body: Column(
        children: [
          Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                TextRegular(
                  widget.title == "Deactivate or Delete Account"
                      ? 'Provide the account password to confirm this action is being taken by you'
                      : "Enter your password to verify this action is being taken by you",
                  color: context.colorScheme.onSecondary.withOpacity(0.5),
                  fontSize: 16,
                ),
                30.verticalSpace,
                AppField(
                  title: 'Password',
                  hintText: 'Enter password',
                  controller: passwordController,
                ),

                Spacer(),
                CustomButton(
                  title: 'Continue',
                  onTap: () {
                    if (widget.title == "Deactivate or Delete Account") {
                      showDialog(
                        context: context,
                        builder:
                            (context) => AlertDialog(
                              title: FittedBox(
                                child: Row(
                                  children: [
                                    TextHeader(
                                      'Account Deactivated',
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
                                "Your account has been successfully deactivated, you can reactivate it anytime by simply logging back in.",
                                color: context.colorScheme.onSecondary
                                    .withOpacity(0.5),
                                textAlign: TextAlign.center,
                              ),
                              actions: [
                                CustomButton(
                                  title: 'Done',
                                  onTap: () {
                                    // context.pushReplacement(
                                    //   LoginScreen.routeName,
                                    // );
                                    context.pushReplacement(
                                      DashboardScreen.routeName,
                                    );
                                  },
                                ),
                              ],
                            ),
                      );
                      return;
                    }
                    context.push(NewEmailScreen.routeName);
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
