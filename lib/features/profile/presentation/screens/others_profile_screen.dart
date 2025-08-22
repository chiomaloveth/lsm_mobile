// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/post/provider/post_provider.dart';
import 'package:lsm_app/features/profile/presentation/provider/profile_provider.dart';
import 'package:lsm_app/features/profile/presentation/widgets/post_tabs.dart';
import 'package:lsm_app/features/profile/presentation/widgets/profile_top_card.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';

class OthersProfileScreen extends ConsumerStatefulWidget {
  const OthersProfileScreen({super.key, required this.userId});
  static const String routeName = '/others_profile_screen';
  // final bool isFollowing;
  // final Author? author;
  final String userId;

  @override
  ConsumerState<OthersProfileScreen> createState() =>
      _OthersProfileScreenState();
}

class _OthersProfileScreenState extends ConsumerState<OthersProfileScreen> {
  final GlobalKey menuKey = GlobalKey();
  bool isFollowing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      setState(() {
        isFollowing =
            ref.read(profileProvider).viewUserStats?.data?.isFollowing ?? false;
      });
      // Logger().d("starting getUserStats other profile screen");
      // await ref
      //     .read(profileProvider.notifier)
      //     .getUserStats(context, id: widget.userId, isCurrentUser: false);
      // Logger().d("ending getUserStats other profile screen");
    });
  }

  @override
  Widget build(BuildContext context) {
    final userStats = ref.watch(profileProvider);
    final userData = userStats.viewUserStats?.data;
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 0.2.sh,
            decoration: BoxDecoration(
              // color: context.colorScheme.primary,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  context.colorScheme.primary.withOpacity(0.5),
                  context.colorScheme.surface,
                ],
              ),
            ),
          ),

          Column(
            children: [
              Row(
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      context.pop();
                    },
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: context.colorScheme.onSecondary,
                      size: 24,
                    ),
                  ),
                  // 12.horizontalSpace,
                  TextRegular(
                    'Back',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: context.colorScheme.onSecondary,
                  ).onTap(onTap: () => context.pop()),
                  const Spacer(),
                  IconButton(
                    key: menuKey,
                    onPressed: () {
                      final RenderBox renderBox =
                          menuKey.currentContext!.findRenderObject()
                              as RenderBox;
                      final Offset offset = renderBox.localToGlobal(
                        Offset.zero,
                      );
                      final Size size = renderBox.size;
                      showMenu(
                        context: context,
                        position: RelativeRect.fromLTRB(
                          offset.dx,
                          offset.dy + size.height,
                          offset.dx + size.width,
                          0,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        items: [
                          _buildMenuItem(
                            context,
                            icon: Icons.link,
                            label: 'Share Profile',
                            color: context.colorScheme.onSecondary,
                            onTap: () {},
                            isFirst: true,
                          ),
                          _buildMenuItem(
                            context,
                            icon: Icons.block,
                            label: 'Block user',
                            color: context.colorScheme.error,
                            onTap: () {},
                            isLast: true,
                          ),
                        ],
                      );
                    },
                    icon: Icon(
                      Icons.more_horiz,
                      color: context.colorScheme.onSecondary,
                    ),
                  ),
                ],
              ).padSymmetric(horizontal: 14),
              ProfileTopCard(showGetVerified: false, userId: widget.userId),
              12.verticalSpace,
              if (userData?.isFollowing == true)
                CustomButton(
                  title: 'Unfollow',
                  onTap: () async {
                    // setState(() {
                    //   isFollowing = false;
                    // });
                    final value = await ref
                        .read(postProvider.notifier)
                        .followUser(
                          context,
                          userData?.id ?? '',
                          userStats.viewUserStats?.data?.isFollowing ?? false,
                        );
                    if (value) {
                      setState(() {
                        isFollowing = false;
                      });
                      ref
                          .read(profileProvider.notifier)
                          .getUserStats(
                            context,
                            id: userData?.id ?? '',
                            isCurrentUser: false,
                          );
                    }
                  },
                  bgColor: context.colorScheme.onSecondary.withOpacity(0.1),
                  textColor: context.colorScheme.onSecondary,
                )
              else
                CustomButton(
                  title: 'Follow',
                  onTap: () async {
                    // setState(() {
                    //   isFollowing = true;
                    // });
                    final value = await ref
                        .read(postProvider.notifier)
                        .followUser(context, userData?.id ?? '', false);
                    if (value) {
                      setState(() {
                        isFollowing = true;
                      });
                      ref
                          .read(profileProvider.notifier)
                          .getUserStats(
                            context,
                            id: userData?.id ?? '',
                            isCurrentUser: false,
                          );
                    }
                  },
                ),
              20.verticalSpace,
              Align(
                alignment: Alignment.centerLeft,
                child: TextRegular(
                  'All posts',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: context.colorScheme.onSecondary.withOpacity(0.5),
                ),
              ).padSymmetric(horizontal: 14),
              Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
              PostsTab(
                showPadding: true,
                userId: widget.userId,
                isOtherUser: true,
              ),
            ],
          ).padOnly(top: 0.05.sh),
        ],
      ),
    );
  }

  PopupMenuItem _buildMenuItem(
    BuildContext context, {
    required IconData? icon,
    required String label,
    required Color? color,
    required VoidCallback onTap,
    bool isLast = false,
    bool isFirst = false,
  }) {
    return PopupMenuItem(
      onTap: onTap,
      padding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      child: Column(
        children: [
          Row(
            children: [
              if (icon != null) Icon(icon, color: color, size: 20),
              12.horizontalSpace,
              TextRegular(label, style: TextStyle(color: color)),
            ],
          ).padSymmetric(horizontal: 16),
          // if (isFirst) 4.verticalSpace,
          8.verticalSpace,
          if (!isLast)
            Divider(
              color: context.colorScheme.onSecondary.withOpacity(0.05),
              thickness: 1,
            ),
        ],
      ),
    );
  }
}
