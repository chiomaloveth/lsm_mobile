// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/custom_appbar.dart';

class ContactSupportScreen extends StatelessWidget {
  const ContactSupportScreen({super.key});

  static const String routeName = '/contact-support-screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, title: 'Contact Support'),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
          TextRegular(
            'Need help or have a question? We’re here for you.',
            fontSize: 16,
            color: context.colorScheme.onSecondary.withOpacity(0.5),
          ).padSymmetric(horizontal: 14),

          20.verticalSpace,
          TextRegular('Email us', fontSize: 16).padSymmetric(horizontal: 14),
          TextRegular(
            'support@lsm.app',

            style: context.textTheme.bodyLarge?.copyWith(
              decoration: TextDecoration.underline,
              color: context.colorScheme.primary,
            ),
          ).padSymmetric(horizontal: 14),
        ],
      ),
    );
  }
}
