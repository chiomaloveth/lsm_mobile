// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/models/login_model.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/profile/presentation/screens/others_profile_screen.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';

class NetworkCard extends ConsumerWidget {
  const NetworkCard({
    super.key,
    required this.username,
    required this.name,
    required this.isFollowing,
    this.user,
    this.isTherapist = false,
    this.isCounsellor = false,
    this.photo,
    this.callback,
  });

  final String username;
  final String name;
  final bool isFollowing;
  final bool isTherapist;
  final bool isCounsellor;
  final String? photo;
  final UserData? user;
  final VoidCallback? callback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(authProvider).userData;
    return Row(
      children: [
        AppCachedImage(
          imageUrl:
              photo ??
              "https://images.pexels.com/photos/30333759/pexels-photo-30333759/free-photo-of-thoughtful-woman-in-blue-dragons-hoodie-indoors.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load",
          shape: BoxShape.circle,
          width: 50.sp,
          height: 50.sp,
        ).onTap(
          onTap: () {
            if (user?.id.contains(currentUser?.id ?? '') ?? false) {
              return;
            }
            context.push(
              OthersProfileScreen.routeName,
              extra:
                  // 'isFollowing': widget.post?. ?? false,
                  user?.id ?? '',
            );
          },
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
                if (user?.userType == 'therapist' ||
                    user?.userType == 'counsellor') ...[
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
                      user?.userType == 'therapist'
                          ? "Therapist"
                          : user?.userType == 'counsellor'
                          ? "Counsellor"
                          : "",
                      color: context.colorScheme.primary,
                    ),
                  ),
                ],
              ],
            ),
            TextRegular(
              "@$username",
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSecondary.withOpacity(0.5),
              ),
            ),
          ],
        ).onTap(
          onTap: () {
            if (user?.id.contains(currentUser?.id ?? '') ?? false) {
              return;
            }
            Logger().w('User id: ${user?.id}');
            context.push(
              OthersProfileScreen.routeName,
              extra:
                  // 'isFollowing': widget.post?. ?? false,
                  user?.id ?? '',
            );
          },
        ),
        Spacer(),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor:
                isFollowing
                    ? context.colorScheme.secondary
                    : context.colorScheme.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
          onPressed: callback,
          child: TextRegular(
            isFollowing ? "Following" : "Follow",
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.surface,
            ),
          ),
        ),
      ],
    ).padSymmetric(horizontal: 10.h, vertical: 10.h);
  }
}
