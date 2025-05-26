// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glassmorphism_widgets/glassmorphism_widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';
import 'package:flutter/cupertino.dart';

class TopBar extends StatelessWidget {
  const TopBar({
    super.key,
    required this.username,
    required this.name,
    required this.isFollowing,
    required this.menuKey,
    this.isTherapist = false,
    this.isCounsellor = false,
  });

  final String username;
  final String name;
  final bool isFollowing;
  final bool isTherapist;
  final bool isCounsellor;
  final GlobalKey menuKey;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      width: double.infinity,
      blur: 6,
      border: 0,
      borderRadius: BorderRadius.circular(0),
      height: 0.12.sh,
      alignment: Alignment.bottomCenter,

      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Icon(CupertinoIcons.back, size: 24.sp)
              .onTap(onTap: () => context.pop())
              .padSymmetric(vertical: 10.sp)
              .padOnly(right: 8),

          AppCachedImage(
            imageUrl:
                "https://images.pexels.com/photos/30333759/pexels-photo-30333759/free-photo-of-thoughtful-woman-in-blue-dragons-hoodie-indoors.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load",
            shape: BoxShape.circle,
            width: 45.sp,
            height: 45.sp,
          ),
          12.horizontalSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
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
          InkWell(
            key: menuKey,
            onTap: () {
              final RenderBox renderBox =
                  menuKey.currentContext!.findRenderObject() as RenderBox;
              final Offset offset = renderBox.localToGlobal(Offset.zero);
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
                    icon: Icons.person_outline_rounded,
                    label: 'Profile',
                    color: context.colorScheme.onSecondary,
                    onTap: () {},
                  ),
                  _buildMenuItem(
                    context,
                    icon: Icons.block,
                    label: 'Logout',
                    color: context.colorScheme.error,
                    onTap: () {},
                    isLast: true,
                  ),
                ],
              );
            },
            child: const Icon(Icons.more_horiz),
          ),
        ],
      ).padSymmetric(horizontal: 14).padOnly(bottom: 6),
    );
  }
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
