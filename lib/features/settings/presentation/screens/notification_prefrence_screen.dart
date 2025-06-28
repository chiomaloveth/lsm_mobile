// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/custom_appbar.dart';

class NotificationPrefrenceScreen extends StatefulWidget {
  const NotificationPrefrenceScreen({super.key});
  static const String routeName = '/notification-prefrence-screen';

  @override
  State<NotificationPrefrenceScreen> createState() =>
      _NotificationPrefrenceScreenState();
}

class _NotificationPrefrenceScreenState
    extends State<NotificationPrefrenceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, title: 'Notification Prefrence'),
      body: Column(
        children: [
          Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
          ...notificationPrefences.map((e) {
            return Column(
              children: [
                NotificationPrefrenceTile(
                  title: e.title,
                  description: e.description,
                  isSelected: e.isSelected,
                  onChanged: (value) {
                    setState(() {
                      e.isSelected = value;
                    });
                  },
                ).padSymmetric(vertical: 12),
                Divider(
                  color: context.colorScheme.onSecondary.withOpacity(0.05),
                ),
              ],
            ).padSymmetric(horizontal: 14);
          }),
        ],
      ),
    );
  }
}

class NotificationPrefrenceTile extends StatelessWidget {
  const NotificationPrefrenceTile({
    super.key,
    required this.title,
    required this.description,
    required this.isSelected,
    required this.onChanged,
  });
  final String title;
  final String description;
  final bool isSelected;
  final Function(bool)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextRegular(title, fontSize: 16, fontWeight: FontWeight.w500),
            8.verticalSpace,
            SizedBox(
              width: 0.8.sw,
              child: TextRegular(
                description,
                color: context.colorScheme.onSecondary.withOpacity(0.5),
                maxLines: 8,
              ),
            ),
          ],
        ),

        const Spacer(),
        Transform.scale(
          scale: 0.8,
          child: Switch.adaptive(
            value: isSelected,
            onChanged: onChanged,
            activeColor: context.colorScheme.primary,
            activeTrackColor: context.colorScheme.primary.withOpacity(0.2),
            inactiveTrackColor: context.colorScheme.onSecondary.withOpacity(
              0.2,
            ),
          ),
        ),
      ],
    );
  }
}

final List<NotificationPrefences> notificationPrefences = [
  NotificationPrefences(
    title: 'In-App Notifications',
    description:
        "Stay updated in real-time while using the app. You’ll see alerts for likes, comments, follows, therapist replies, and more right within your notification tab.",
  ),
  NotificationPrefences(
    title: 'Push Notifications',
    description:
        "Get instant alerts on your device even when you’re not actively using the app. Great for staying connected to conversations, support, and your community on the go.",
  ),
  NotificationPrefences(
    title: 'Email Notifications',
    description:
        "Prefer updates in your inbox? We’ll send you occasional emails about important activity on your account, reminders, and special announcements — so you never miss a thing.",
  ),
];

class NotificationPrefences {
  final String title;
  final String description;
  bool isSelected;
  NotificationPrefences({
    required this.title,
    required this.description,
    this.isSelected = false,
  });
}
