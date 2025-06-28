// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/dashboard/presentation/widget/network_card.dart';
import 'package:lsm_app/features/profile/presentation/provider/profile_provider.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class FollowersScreen extends ConsumerStatefulWidget {
  const FollowersScreen({super.key});

  static const String routeName = '/followers';

  @override
  ConsumerState<FollowersScreen> createState() => _FollowersScreenState();
}

class _FollowersScreenState extends ConsumerState<FollowersScreen> {
  @override
  void initState() {
    super.initState();
    ref
        .read(profileProvider.notifier)
        .getFollowers(context, limit: 10, page: 1);
  }

  @override
  Widget build(BuildContext context) {
    final followers = ref.watch(profileProvider).followers;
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
                  text: '${followers?.data.length ?? 0}',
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
      body:
          followers?.data.isEmpty ?? true
              ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextHeader(
                    'Oops!, nothing here',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                  TextRegular(
                    'There’s nothing to see here at the moment, check\nback in a few minutes',
                    textAlign: TextAlign.center,
                    color: context.colorScheme.onSecondary.withOpacity(0.5),
                  ),
                  SizedBox(width: double.infinity),
                ],
              )
              : ListView.builder(
                itemCount: followers?.data.length ?? 0,
                itemBuilder:
                    (context, index) => Column(
                      children: [
                        if (index == 0)
                          Divider(
                            color: context.colorScheme.onSecondary.withOpacity(
                              0.05,
                            ),
                          ),
                        NetworkCard(
                          isFollowing: false,
                          name:
                              "${followers?.data[index].followingId.firstName} ${followers?.data[index].followingId.lastName}",
                          username:
                              followers?.data[index].followingId.username ?? '',

                          // user: followers?.data[index].followingId,
                        ),
                        Divider(
                          color: context.colorScheme.onSecondary.withOpacity(
                            0.05,
                          ),
                        ),
                        if (index == (followers?.data.length ?? 0) - 1)
                          Divider(
                            color: context.colorScheme.onSecondary.withOpacity(
                              0.05,
                            ),
                          ),
                      ],
                    ),
              ),
    );
  }
}
