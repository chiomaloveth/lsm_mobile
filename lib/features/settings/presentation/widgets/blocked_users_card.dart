// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';

class BlockedUserCard extends StatelessWidget {
  const BlockedUserCard({
    super.key,
    required this.username,
    required this.name,
    required this.isBlocked,
    this.isTherapist = false,
    this.isCounsellor = false,
  });

  final String username;
  final String name;
  final bool isBlocked;
  final bool isTherapist;
  final bool isCounsellor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppCachedImage(
          imageUrl:
              "https://images.pexels.com/photos/30333759/pexels-photo-30333759/free-photo-of-thoughtful-woman-in-blue-dragons-hoodie-indoors.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load",
          shape: BoxShape.circle,
          width: 50.sp,
          height: 50.sp,
        ),
        12.horizontalSpace,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                TextRegular(
                  name,
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: context.colorScheme.onSecondary,
                  ),
                ),
                if (isTherapist || isCounsellor) ...[
                  8.horizontalSpace,
                  SvgPicture.asset(AppSvgs.kVerifyTick),
                  4.horizontalSpace,
                  Container(
                    padding: EdgeInsets.all(4.sp),
                    decoration: BoxDecoration(
                      color: context.colorScheme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: TextRegular(
                      isTherapist
                          ? "Therapist"
                          : isCounsellor
                          ? "Counsellor"
                          : "",
                      color: context.colorScheme.primary,
                    ),
                  ),
                ],
              ],
            ),
            TextRegular(
              username,
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSecondary.withOpacity(0.5),
              ),
            ),
          ],
        ),
        Spacer(),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor:
                // isFollowing
                //     ? context.colorScheme.secondary
                // :
                context.colorScheme.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
          child: TextRegular(
            // isFollowing ? "Following" : "Follow",
            "Unblock",
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.surface,
            ),
          ),
          onPressed: () {},
        ),
      ],
    ).padSymmetric(horizontal: 10.h, vertical: 10.h);
  }
}
