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

class ReportAProblemScreen extends StatefulWidget {
  const ReportAProblemScreen({super.key});

  static const routeName = '/report-a-problem';

  @override
  State<ReportAProblemScreen> createState() => _ReportAProblemScreenState();
}

class _ReportAProblemScreenState extends State<ReportAProblemScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, title: 'Report a problem'),
      body: Column(
        children: [
          Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
          10.verticalSpace,
          TextRegular(
            "If something’s not working right, let us know. Your feedback helps us improve your experience on LSM.\nYour report is private and will only be used to help resolve the issue.",
            fontSize: 16,
            color: context.colorScheme.onSecondary.withOpacity(0.5),
          ).padSymmetric(horizontal: 14),
          20.verticalSpace,
          AppField(
            controller: TextEditingController(),
            title: "What's the issue?",
            hintText: "Describe the problem in details",
            maxLines: 6,
            minLines: 4,
          ).padSymmetric(horizontal: 14),
          20.verticalSpace,
          AppField(
            controller: TextEditingController(),
            title: 'Add a screenshot(optional)',
            hintText: 'Pick a file',
          ).padSymmetric(horizontal: 14),
          Spacer(),
          CustomButton(
            title: 'Submit',
            onTap: () {
              showDialog(
                context: context,
                builder:
                    (context) => AlertDialog(
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextHeader(
                            'Report Submitted',
                            // fontSize: 20,
                            fontWeight: FontWeight.w700,
                            textAlign: TextAlign.center,
                          ),
                          Icon(
                            Icons.cancel_rounded,
                            color: context.colorScheme.onSecondary,
                          ).onTap(onTap: () => context.pop()),
                        ],
                      ),
                      content: TextRegular(
                        "Thanks for letting us know!. Our team has received your report and will review it shortly. If needed, we’ll follow up via your registered email.",
                        color: context.colorScheme.onSecondary.withOpacity(0.5),
                        textAlign: TextAlign.center,
                      ),
                      actions: [
                        CustomButton(
                          title: 'Done',
                          onTap: () {
                            // context.pushReplacement(
                            //   LoginScreen.routeName,
                            // );
                            context.pop();
                          },
                        ),
                      ],
                    ),
              );
            },
          ),
          20.verticalSpace,
        ],
      ),
    );
  }
}
