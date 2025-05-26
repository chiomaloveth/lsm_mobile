// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/dashboard/presentation/widget/network_card.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class FollowersScreen extends StatelessWidget {
  const FollowersScreen({super.key});

  static const String routeName = '/followers';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        forceMaterialTransparency: true,
        titleSpacing: 0,
        leading: Icon(
          CupertinoIcons.back,
          color: context.colorScheme.onSecondary,
        ).onTap(onTap: () => context.pop()),
        title: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextRegular("Followers", fontSize: 18),
            AppTextRich(
              spans: [
                TextSpan(
                  text: '7k',
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: context.colorScheme.onSecondary,
                  ),
                ),
                TextSpan(
                  text: ' Followers',
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: context.colorScheme.onSecondary.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ],
        ),
        centerTitle: false,
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder:
            (context, index) => Column(
              children: [
                if (index == 0)
                  Divider(
                    color: context.colorScheme.onSecondary.withOpacity(0.05),
                  ),
                NetworkCard(
                  isFollowing: false,
                  name: 'John Doe',
                  username: '@johndoe',
                ),
                Divider(
                  color: context.colorScheme.onSecondary.withOpacity(0.05),
                ),
                if (index == 9)
                  Divider(
                    color: context.colorScheme.onSecondary.withOpacity(0.05),
                  ),
              ],
            ),
      ),
    );
  }
}
