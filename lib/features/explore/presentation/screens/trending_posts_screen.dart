// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/colors.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/home/presentation/widgets/thread_card.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class TrendingPostsScreen extends StatelessWidget {
  const TrendingPostsScreen({super.key, required this.model});

  static const String routeName = '/trending_posts_screen';

  final TrendingPostScreenModel model;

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
            TextRegular(model.title, fontSize: 18),
            TextRegular(
              "${model.numberOfPosts} posts",
              color: context.colorScheme.onSecondary.withOpacity(0.5),
            ),
          ],
        ),
        centerTitle: false,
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
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder:
                  (context, index) => Column(
                    children: [
                      ThreadCard(
                        username: '@chosenone',
                        name: 'Chosen',
                        content:
                            "I've been battling depression for years. Therapy changed my life. If you're thinking about it, take that step. You’re worth it!",
                        imageUrl:
                            'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
                      ).padSymmetric(horizontal: 10.sp, vertical: 10.sp),
                      Container(
                        width: double.infinity,
                        height: 1,
                        color: context.colorScheme.secondary.withOpacity(0.2),
                      ),
                      ThreadCard(
                        username: '@chosenone',
                        name: 'Chosen',
                        content:
                            "I've been battling depression for years. Therapy changed my life. If you're thinking about it, take that step. You’re worth it!",
                      ).padSymmetric(horizontal: 10.sp, vertical: 10.sp),
                      Container(
                        width: double.infinity,
                        height: 1,
                        color: context.colorScheme.secondary.withOpacity(0.2),
                      ),
                      if (4 < 5) ...[
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 8.h,
                          ),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.kGreyContainer,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextRegular(
                                  'Thank you for your feedback! We’ll review this post to keep LSM a safe space',
                                ),
                              ),
                              12.horizontalSpace,
                              TextRegular(
                                'Undo',
                                color: context.colorScheme.primary,
                              ),
                            ],
                          ),
                        ).padSymmetric(horizontal: 10.w, vertical: 8.h),
                        Container(
                          width: double.infinity,
                          height: 1,
                          color: context.colorScheme.secondary.withOpacity(0.2),
                        ),
                      ],
                    ],
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class TrendingPostScreenModel {
  final String title;
  final String numberOfPosts;

  TrendingPostScreenModel({required this.title, required this.numberOfPosts});
}
