// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/dashboard/presentation/widget/network_card.dart';
import 'package:lsm_app/features/post/provider/post_provider.dart';
import 'package:lsm_app/features/profile/presentation/provider/profile_provider.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class FollowingScreen extends ConsumerStatefulWidget {
  const FollowingScreen({super.key, this.userId});

  static const String routeName = '/following';
  final String? userId;

  @override
  ConsumerState<FollowingScreen> createState() => _FollowingScreenState();
}

class _FollowingScreenState extends ConsumerState<FollowingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (widget.userId != null) {
        await ref
            .read(profileProvider.notifier)
            .getFollowing(context, limit: 10, page: 1);
      } else {
        await ref
            .read(profileProvider.notifier)
            .getOtherFollowing(
              context,
              limit: 10,
              page: 1,
              userId: widget.userId!,
            );
      }
      isFollowing = List.filled(
        ref.read(profileProvider).following?.data.length ?? 0,
        true,
      );
    });
  }

  List<bool> isFollowing = [];

  @override
  Widget build(BuildContext context) {
    final following = ref.watch(profileProvider).following;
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
            TextRegular("Following", fontSize: 18),
            AppTextRich(
              spans: [
                TextSpan(
                  text: '${following?.data.length ?? 0}',
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: context.colorScheme.onSecondary,
                  ),
                ),
                TextSpan(
                  text: ' Following',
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
          (following?.data.isEmpty ?? true) || isFollowing.isEmpty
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
              : Column(
                children: [
                  Divider(
                    color: context.colorScheme.onSecondary.withOpacity(0.05),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: following?.data.length ?? 0,
                      itemBuilder:
                          (context, index) => Column(
                            children: [
                              NetworkCard(
                                isFollowing: isFollowing[index],
                                name:
                                    "${following?.data[index].followingId.firstName} ${following?.data[index].followingId.lastName}",
                                username:
                                    following
                                        ?.data[index]
                                        .followingId
                                        .username ??
                                    '',
                                callback: () async {
                                  setState(() {
                                    this.isFollowing[index] =
                                        !this.isFollowing[index];
                                  });
                                  final isFollowing = await ref
                                      .read(postProvider.notifier)
                                      .followUser(
                                        context,
                                        following?.data[index].followingId.id ??
                                            '',
                                        this.isFollowing[index],
                                      );
                                  setState(() {
                                    this.isFollowing[index] = isFollowing;
                                  });
                                },
                              ).onTap(
                                onTap: () {
                                  // context.push(
                                  //   OthersProfileScreen.routeName,
                                  //   extra: following?.data[index].followingId.a,
                                  // );
                                },
                              ),
                              Divider(
                                color: context.colorScheme.onSecondary
                                    .withOpacity(0.05),
                              ),
                              if (index == (following?.data.length ?? 0) - 1)
                                Divider(
                                  color: context.colorScheme.onSecondary
                                      .withOpacity(0.05),
                                ),
                            ],
                          ),
                    ),
                  ),
                ],
              ),
    );
  }
}
