// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';
import 'package:lsm_app/shared/widgets/custom_appbar.dart';

class NewEmailScreen extends StatefulWidget {
  const NewEmailScreen({super.key});

  static const String routeName = '/enter-new-email-screen';

  @override
  State<NewEmailScreen> createState() => _NewEmailScreenState();
}

class _NewEmailScreenState extends State<NewEmailScreen> {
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
                  "Keep your account secure and make sure you don’t miss important updates. Your previous email is “johndoe@gmail.com”, set up a new email",
                  color: context.colorScheme.onSecondary.withOpacity(0.5),
                  fontSize: 16,
                ),
                30.verticalSpace,
                AppField(
                  title: 'Email',
                  hintText: 'Enter new email',
                  controller: emailController,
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
                                    'Email updated successfully',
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
                              "Your email address has been changed. We’ve sent a confirmation to your new email for verification.",
                              color: context.colorScheme.onSecondary
                                  .withOpacity(0.5),
                              textAlign: TextAlign.center,
                            ),
                            actions: [
                              CustomButton(
                                title: 'Continue',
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
