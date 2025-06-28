// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/settings/presentation/screens/blocked_users_list.dart';
import 'package:lsm_app/features/settings/presentation/screens/contact_support_screen.dart';
import 'package:lsm_app/features/settings/presentation/screens/delete_deactivate_account_screen.dart';
import 'package:lsm_app/features/settings/presentation/screens/notification_prefrence_screen.dart';
import 'package:lsm_app/features/settings/presentation/screens/old_email_screen.dart';
import 'package:lsm_app/features/settings/presentation/screens/password_verify_screen.dart';
import 'package:lsm_app/features/settings/presentation/screens/report_a_problem_screen.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class SettingsTab extends ConsumerWidget {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          spacing: 4.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextHeader('Account', fontSize: 18),
            greyContainer(
              context,
              child: Column(
                spacing: 6.h,
                children: [
                  textRow(context, title: 'Update email address').onTap(
                    onTap: () {
                      context.push(OldEmailScreen.routeName);
                    },
                  ),
                  Divider(
                    color: context.colorScheme.onSecondary.withOpacity(0.05),
                  ),
                  textRow(context, title: 'Update password').onTap(
                    onTap: () {
                      context.push(UpdatePasswordVerifyScreen.routeName);
                    },
                  ),
                  Divider(
                    color: context.colorScheme.onSecondary.withOpacity(0.05),
                  ),
                  textRow(context, title: 'View subscription plans'),
                  Divider(
                    color: context.colorScheme.onSecondary.withOpacity(0.05),
                  ),
                  textRow(context, title: 'Deactivate or Delete account').onTap(
                    onTap: () {
                      context.push(DeleteDeactivateAccountScreen.routeName);
                    },
                  ),
                  Divider(
                    color: context.colorScheme.onSecondary.withOpacity(0.05),
                  ),
                  textRow(context, title: 'Logout').onTap(
                    onTap: () async {
                      await ref
                          .read(authProvider.notifier)
                          .logout(context, ref);
                    },
                  ),
                ],
              ),
            ),
            12.verticalSpace,
            TextHeader('Notifications', fontSize: 18),
            greyContainer(
              context,
              child: textRow(context, title: 'Notifications preference'),
            ).onTap(
              onTap: () {
                context.push(NotificationPrefrenceScreen.routeName);
              },
            ),
            12.verticalSpace,
            TextHeader('Privacy & Safety', fontSize: 18),
            greyContainer(
              context,
              child: textRow(context, title: 'Blocked users list').onTap(
                onTap: () {
                  context.push(BlockedUsersListScreen.routeName);
                },
              ),
            ),
            12.verticalSpace,
            TextHeader('Support & Help', fontSize: 18),
            greyContainer(
              context,
              child: Column(
                spacing: 6.h,
                children: [
                  textRow(context, title: 'Contact support').onTap(
                    onTap: () {
                      context.push(ContactSupportScreen.routeName);
                    },
                  ),
                  Divider(
                    color: context.colorScheme.onSecondary.withOpacity(0.05),
                  ),
                  textRow(context, title: 'Report a problem').onTap(
                    onTap: () {
                      context.push(ReportAProblemScreen.routeName);
                    },
                  ),
                ],
              ),
            ),
            20.verticalSpace,
          ],
        ),
      ),
    );
  }

  Container greyContainer(BuildContext context, {required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(12),
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.colorScheme.onSecondary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: child,
    );
  }

  Row textRow(BuildContext context, {required String title}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextRegular(
          title,
          fontWeight: FontWeight.w500,
          fontSize: 16,
          color: context.colorScheme.onSecondary.withOpacity(0.5),
        ),
        Icon(
          Icons.arrow_forward_ios_outlined,
          weight: 10,
          size: 16,
          // color: context.colorScheme.onSecondary.withOpacity(0.5),
        ),
      ],
    );
  }
}
