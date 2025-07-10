// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/colors.dart';
import 'package:lsm_app/core/constants/images.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/home/presentation/widgets/thread_card.dart';
import 'package:lsm_app/features/notification/presentation/screens/notification_screen.dart';
import 'package:lsm_app/features/post/provider/post_provider.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:logger/logger.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(postProvider.notifier).getFeeds(context);
  }

  @override
  Widget build(BuildContext context) {
    final posts = ref.watch(postProvider).posts;
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 80.sp,
        forceMaterialTransparency: true,
        leading: TextHeader(
          'LSM',
          fontWeight: FontWeight.w500,
        ).padOnly(left: 16.w, top: 5.h),
        title: Image.asset(AppImage.kLSMLogo, width: 45.sp, height: 40.sp),
        centerTitle: true,
        actions: [
          SvgPicture.asset(
                AppSvgs.kNotificationInactive,
                width: 45.sp,
                height: 20.sp,
                // color: context.colorScheme.primary,
                colorFilter: ColorFilter.mode(
                  context.colorScheme.primary,
                  BlendMode.srcIn,
                ),
              )
              .onTap(
                onTap: () {
                  context.push(NotificationScreen.routeName);
                },
              )
              .padOnly(right: 16.sp),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HomeTopBar().padSymmetric(horizontal: 20.sp).padOnly(top: 25.sp),
          Container(
            width: double.infinity,
            height: 1,
            color: context.colorScheme.secondary.withOpacity(0.2),
          ),
          if (posts.isNotEmpty)
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  await ref.read(postProvider.notifier).getFeeds(context);
                  Logger().i('Posts: ${posts.toString()}');
                },
                child: ListView.builder(
                  itemCount: posts.length,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return Column(
                      children: [
                        ThreadCard(
                          post: post,
                          username:
                              '@${post.isAnonymous ?? false ? 'anonymous' : post.author?.username}',
                          name: post.author?.firstName ?? 'Chosen',
                          content: post.content ?? 'Hello world',
                          // "I've been battling depression for years. Therapy changed my life. If you're thinking about it, take that step. You’re worth it!",
                          imageUrl: post.imageUrl,
                          // 'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
                        ).padSymmetric(horizontal: 10.sp, vertical: 10.sp),
                        Container(
                          width: double.infinity,
                          height: 1,
                          color: context.colorScheme.secondary.withOpacity(0.2),
                        ),
                      ],
                    );
                  },
                ),
              ),
            )
          else
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextHeader(
                    'Oops!, nothing here',
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  TextRegular(
                    'There’s nothing to see here at the moment, check\nback in a few minutes',
                    textAlign: TextAlign.center,
                    color: context.colorScheme.onSecondary.withOpacity(0.5),
                  ),
                  SizedBox(width: double.infinity),
                  SizedBox(height: 20.sp),
                  CustomButton(
                    title: 'Refresh',
                    width: 150.sp,
                    onTap: () {
                      ref.read(postProvider.notifier).getFeeds(context);
                    },
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
