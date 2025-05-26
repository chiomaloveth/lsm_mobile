// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.username,
    required this.name,
    this.isFollowing = false,
    this.isTherapist = false,
    this.isCounsellor = false,
    required this.notificationContext,
    required this.time,
    required this.content,
  });

  final String username;
  final String name;
  final bool isFollowing;
  final bool isTherapist;
  final bool isCounsellor;
  final String notificationContext;
  final String time;
  final String content;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppCachedImage(
            imageUrl:
                'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
            width: 40.sp,
            height: 40.sp,
            shape: BoxShape.circle,
          ),
          8.horizontalSpace,

          Expanded(
            flex: 8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextRegular(
                          name,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                        Row(
                          children: [
                            TextRegular(
                              username,
                              color: context.colorScheme.primary,
                            ),
                            5.horizontalSpace,
                            TextRegular(
                              notificationContext,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    Icon(
                      Icons.circle,
                      color: context.colorScheme.primary,
                      size: 10.sp,
                    ),
                  ],
                ),
                4.verticalSpace,
                //Time
                TextRegular(
                  time,
                  color: context.colorScheme.onSecondary.withOpacity(0.5),
                ),
                4.verticalSpace,

                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 40.h,
                      child: VerticalDivider(
                        width: 2.w,
                        // height: 40.h,
                        color: context.colorScheme.primary,
                      ),
                    ),
                    8.horizontalSpace,
                    Expanded(
                      // flex: 15,
                      child: TextRegular(
                        content,
                        fontSize: 16,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        fontWeight: FontWeight.w500,
                        color: context.colorScheme.onSecondary.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
                4.verticalSpace,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
