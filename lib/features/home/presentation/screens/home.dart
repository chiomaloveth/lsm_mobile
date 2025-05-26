// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/colors.dart';
import 'package:lsm_app/core/constants/images.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/home/presentation/widgets/thread_card.dart';
import 'package:lsm_app/features/notification/presentation/screens/notification_screen.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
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
