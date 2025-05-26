// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/profile/presentation/widgets/post_tabs.dart';
import 'package:lsm_app/features/profile/presentation/widgets/profile_top_card.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class TherapistProfileScreen extends StatelessWidget {
  TherapistProfileScreen({super.key /*required this.isFollowing*/});
  static const String routeName = '/therapist_profile_screen';
  // final bool isFollowing;

  final GlobalKey menuKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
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
              ProfileTopCard(showGetVerified: false, isTherapist: true),
              12.verticalSpace,
              Row(
                spacing: 8.w,
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: context.colorScheme.onSecondary
                            .withOpacity(0.1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        minimumSize: Size(0, 40.h),
                      ),
                      child: TextRegular(
                        'Message',
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colorScheme.onSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onPressed: () {},
                    ),
                  ),
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: context.colorScheme.onSecondary
                            .withOpacity(0.1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        minimumSize: Size(0, 40.h),
                      ),
                      child: TextRegular(
                        'Subscribe',
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colorScheme.onSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onPressed: () {},
                    ),
                  ),
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: context.colorScheme.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        minimumSize: Size(0.45.sw, 40.h),
                      ),
                      child: TextRegular(
                        'Follow',
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colorScheme.surface,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onPressed: () {
                        // context.push(EditProfileScreen.routeName);
                      },
                    ),
                  ),
                ],
              ).padSymmetric(horizontal: 14),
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
              PostsTab(showPadding: true),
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
  }) {
    return PopupMenuItem(
      onTap: onTap,
      padding: EdgeInsets.symmetric(horizontal: 0, vertical: 10),
      child: Column(
        children: [
          Row(
            children: [
              if (icon != null) Icon(icon, color: color, size: 20),
              12.horizontalSpace,
              TextRegular(label, style: TextStyle(color: color)),
            ],
          ).padSymmetric(horizontal: 16),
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
