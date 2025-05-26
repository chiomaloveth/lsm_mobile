// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/colors.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/home/presentation/screens/report_screen.dart';
import 'package:lsm_app/features/home/presentation/widgets/thread_buttom_option.dart';
import 'package:lsm_app/features/profile/presentation/screens/others_profile_screen.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';

class ThreadCard extends StatefulWidget {
  const ThreadCard({
    super.key,
    required this.username,
    required this.name,
    required this.content,
    this.imageUrl,
    this.isSaved = false,
  });

  final String username;
  final String name;
  final String content;
  final String? imageUrl;
  final bool isSaved;

  @override
  State<ThreadCard> createState() => _ThreadCardState();
}

class _ThreadCardState extends State<ThreadCard> {
  final GlobalKey _menuKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 1,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              spacing: 2,
              children: [
                AppCachedImage(
                  imageUrl:
                      'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
                  width: 40.sp,
                  height: 40.sp,
                  shape: BoxShape.circle,
                ).onTap(
                  onTap: () {
                    context.push(OthersProfileScreen.routeName, extra: false);
                  },
                ),
                Expanded(
                  child: VerticalDivider(
                    width: 2.w,
                    // height: double.infinity,
                    color: context.colorScheme.onSecondary.withOpacity(0.1),
                  ),
                ),
                SizedBox(
                  width: 70.sp,
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.transparent,
                            width: 2.w,
                          ),
                        ),
                        child: AppCachedImage(
                          imageUrl:
                              'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
                          width: 20.sp,
                          height: 20.sp,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: context.colorScheme.surface,
                              width: 2.w,
                            ),
                          ),
                          child: AppCachedImage(
                            imageUrl:
                                'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
                            width: 20.sp,
                            height: 20.sp,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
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
                          widget.name,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                        Row(
                          children: [
                            TextRegular(
                              widget.username,
                              color: context.colorScheme.primary,
                            ),
                            5.horizontalSpace,
                            CircleAvatar(
                              radius: 2.r,
                              backgroundColor: context.colorScheme.onSecondary
                                  .withOpacity(0.5),
                            ),
                            5.horizontalSpace,
                            TextRegular(
                              '#loneliness',
                              color: context.colorScheme.onSecondary
                                  .withOpacity(0.5),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        TextRegular(
                          '3d',
                          color: context.colorScheme.onSecondary.withOpacity(
                            0.5,
                          ),
                        ),
                        12.horizontalSpace,
                        InkWell(
                          key: _menuKey,
                          onTap: () {
                            final RenderBox renderBox =
                                _menuKey.currentContext!.findRenderObject()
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
                                  icon: Icons.thumb_down_alt_outlined,
                                  label: 'Not interested',
                                  color: context.colorScheme.onSecondary,
                                  onTap: () {},
                                ),
                                _buildMenuItem(
                                  context,
                                  icon: Icons.link,
                                  label: 'Copy link',
                                  color: context.colorScheme.onSecondary,
                                  onTap: () {},
                                ),
                                _buildMenuItem(
                                  context,
                                  icon: Icons.flag_outlined,
                                  label: 'Report post',
                                  color: AppColors.kYellow,
                                  onTap: () {
                                    context.push(ReportScreen.routeName);
                                  },
                                ),
                                _buildMenuItem(
                                  context,
                                  isLast: false,
                                  icon: Icons.block,
                                  label: 'Block user',
                                  color: context.colorScheme.error,
                                  onTap: () {},
                                ),
                              ],
                            );
                          },
                          child: Icon(Icons.more_horiz),
                        ),
                      ],
                    ),
                  ],
                ),
                4.verticalSpace,
                TextRegular(
                  widget.content,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  maxLines: 6,
                  overflow: TextOverflow.ellipsis,
                ),
                4.verticalSpace,
                if (widget.imageUrl != null)
                  AppCachedImage(
                    imageUrl: widget.imageUrl!,
                    width: double.infinity,
                    height: 200.sp,
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                6.verticalSpace,
                ThreadBottomOptions(
                  likesCount: 2,
                  commentsCount: 15,
                  savesCount: 5,
                  isLike: false,
                  isSave: widget.isSaved,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PopupMenuItem _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color? color,
    required VoidCallback onTap,
    bool isLast = true,
  }) {
    return PopupMenuItem(
      onTap: onTap,
      padding: EdgeInsets.symmetric(horizontal: 0, vertical: 10),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              12.horizontalSpace,
              TextRegular(label, style: TextStyle(color: color)),
            ],
          ).padSymmetric(horizontal: 16),
          4.verticalSpace,
          if (isLast)
            Divider(
              color: context.colorScheme.onSecondary.withOpacity(0.05),
              thickness: 1,
            ),
        ],
      ),
    );
  }
}
