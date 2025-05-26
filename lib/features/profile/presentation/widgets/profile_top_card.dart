// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/profile/presentation/screens/followers_screen.dart';
import 'package:lsm_app/features/profile/presentation/screens/following_screen.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';

class ProfileTopCard extends StatelessWidget {
  const ProfileTopCard({
    super.key,
    this.showGetVerified = false,
    this.isTherapist = false,
    this.isCounsellor = false,
  });
  final bool showGetVerified;
  final bool isTherapist;
  final bool isCounsellor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 6.h,
      children: [
        Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: context.colorScheme.surface,
                  width: 6,
                ),
                shape: BoxShape.circle,
              ),
              child: AppCachedImage(
                imageUrl:
                    'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
                shape: BoxShape.circle,
              ),
            ),
            if (isTherapist || isCounsellor)
              Positioned(
                top: 5,
                right: 5,
                child: SvgPicture.asset(AppSvgs.kVerifyTick, width: 24),
              ),
          ],
        ),
        TextHeader('John Doe', fontWeight: FontWeight.w600),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8.w,
          children: [
            TextRegular(
              '@johndoe',
              fontWeight: FontWeight.w500,
              color: context.colorScheme.primary,
            ),
            if (isCounsellor) ...[
              Icon(
                Icons.circle,
                color: context.colorScheme.primary,
                size: 6.sp,
              ),
              TextRegular(
                'Counsellor',
                fontWeight: FontWeight.w500,
                color: context.colorScheme.primary,
              ),
            ],
            if (isTherapist) ...[
              Icon(
                Icons.circle,
                color: context.colorScheme.primary,
                size: 6.sp,
              ),
              TextRegular(
                'Therapist',
                fontWeight: FontWeight.w500,
                color: context.colorScheme.primary,
              ),
            ],
            if (showGetVerified) ...[
              Icon(
                Icons.circle,
                color: context.colorScheme.primary,
                size: 6.sp,
              ),
              TextRegular(
                'Get Verified',
                fontWeight: FontWeight.w500,
                color: context.colorScheme.primary,
              ),
              Icon(
                Icons.arrow_forward_ios_outlined,
                size: 16.sp,
                color: context.colorScheme.primary,
              ),
            ],
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 12.w,
          children: [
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
                  text: ' Following',
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: context.colorScheme.onSecondary.withOpacity(0.5),
                  ),
                ),
              ],
            ).onTap(
              onTap: () {
                context.push(FollowingScreen.routeName);
              },
            ),
            SizedBox(
              height: 25,
              child: VerticalDivider(
                width: 2.w,
                thickness: 1,
                color: context.colorScheme.secondary.withOpacity(0.6),
              ),
            ),
            AppTextRich(
              spans: [
                TextSpan(
                  text: '12.4k',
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
            ).onTap(
              onTap: () {
                context.push(FollowersScreen.routeName);
              },
            ),
          ],
        ),
      ],
    );
  }
}
