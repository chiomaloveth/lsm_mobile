// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/settings/presentation/screens/password_screen.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';
import 'package:lsm_app/shared/widgets/custom_appbar.dart';

class DeleteDeactivateAccountScreen extends StatelessWidget {
  const DeleteDeactivateAccountScreen({super.key});

  static const String routeName = '/delete-deactivate-account-screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, title: 'Deactivate or Delete Account'),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
          Container(
            padding: EdgeInsets.all(14).copyWith(left: 16),
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: context.colorScheme.onSecondary.withOpacity(0.1),
                width: 1,
              ),
              color: context.colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: context.colorScheme.onSecondary.withOpacity(0.1),
                  blurRadius: 0.5,
                  offset: const Offset(0, 0.1),
                ),
              ],
            ),
            child: Row(
              spacing: 14.w,
              children: [
                AppCachedImage(
                  imageUrl:
                      'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
                  shape: BoxShape.circle,
                  height: 80,
                  width: 80,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextRegular(
                      'John Doe',
                      color: context.colorScheme.onSecondary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                    TextRegular(
                      '@username',
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: context.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          24.verticalSpace,
          TextRegular(
            'Need a break?, deactivate your account',
            style: context.textTheme.bodyLarge?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: context.colorScheme.onSecondary,
            ),
          ).padSymmetric(horizontal: 16),
          TextRegular(
            "Deactivating your account will temporarily hide your profile, posts, and messages. You can come back anytime by simply logging in again.",
            style: context.textTheme.bodyLarge?.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: context.colorScheme.onSecondary.withOpacity(0.5),
            ),
          ).padSymmetric(horizontal: 16, vertical: 12),
          Row(
            children: [
              Container(
                height: 80,
                width: 2,
                color: context.colorScheme.onSecondary,
              ),
              12.horizontalSpace,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextRegular(
                    '💤 Your data stays safe',
                    color: context.colorScheme.onSecondary.withOpacity(0.5),
                  ),
                  TextRegular(
                    '🫂 You won’t lose your followers or messages',
                    color: context.colorScheme.onSecondary.withOpacity(0.5),
                  ),
                  TextRegular(
                    "🔓 You can reactivate whenever you're ready",
                    color: context.colorScheme.onSecondary.withOpacity(0.5),
                  ),
                ],
              ),
            ],
          ).padSymmetric(horizontal: 16),

          Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
          TextRegular(
            'Deleting your account for good?',
            style: context.textTheme.bodyLarge?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: context.colorScheme.onSecondary,
            ),
          ).padSymmetric(horizontal: 16),
          TextRegular(
            "Deleting your account is permanent. All your posts, messages, and saved data will be removed and cannot be recovered.",
            style: context.textTheme.bodyLarge?.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: context.colorScheme.onSecondary.withOpacity(0.5),
            ),
          ).padSymmetric(horizontal: 16, vertical: 12),
          Row(
            children: [
              Container(
                height: 80,
                width: 2,
                color: context.colorScheme.onSecondary,
              ),
              12.horizontalSpace,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextRegular(
                    '🚫 Your profile and activity will be erased',
                    color: context.colorScheme.onSecondary.withOpacity(0.5),
                  ),
                  TextRegular(
                    '💬 Any conversations will be removed',
                    color: context.colorScheme.onSecondary.withOpacity(0.5),
                  ),
                  TextRegular(
                    "🔐 This action cannot be undone",
                    color: context.colorScheme.onSecondary.withOpacity(0.5),
                  ),
                ],
              ),
            ],
          ).padSymmetric(horizontal: 16),
          Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomButton(
                title: 'Deactivate Account',
                bgColor: context.colorScheme.onSecondary.withOpacity(0.1),
                textColor: context.colorScheme.onSecondary,
                onTap: () {
                  context.push(
                    PasswordScreen.routeName,
                    extra: 'Deactivate or Delete Account',
                  );
                },
              ),
              12.verticalSpace,
              CustomButton(
                title: 'Delete Account',
                bgColor: context.colorScheme.error,
                onTap: () {
                  context.push(
                    PasswordScreen.routeName,
                    extra: 'Deactivate or Delete Account',
                  );
                },
              ),
            ],
          ).padSymmetric(horizontal: 14).padOnly(bottom: 24),
        ],
      ),
    );
  }
}
