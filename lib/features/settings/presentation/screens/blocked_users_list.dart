// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/settings/presentation/widgets/blocked_users_card.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/custom_appbar.dart';

class BlockedUsersListScreen extends StatefulWidget {
  const BlockedUsersListScreen({super.key});

  static const String routeName = '/blocked-users-list';

  @override
  State<BlockedUsersListScreen> createState() => _BlockedUsersListScreenState();
}

class _BlockedUsersListScreenState extends State<BlockedUsersListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, title: 'Blocked users'),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
          10.verticalSpace,
          TextRegular(
            "You've blocked the following users:",
            fontSize: 16,
            color: context.colorScheme.onSecondary.withOpacity(0.5),
          ).padSymmetric(horizontal: 14),
          Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
          Expanded(
            child: ListView.builder(
              itemCount: 4,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    BlockedUserCard(
                      name: 'John Doe',
                      username: '@johndoe',
                      isBlocked: false,
                    ),
                    Divider(
                      color: context.colorScheme.onSecondary.withOpacity(0.05),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
