// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/home/presentation/widgets/thread_buttom_option.dart';
import 'package:lsm_app/features/post/models/comments.dart';
import 'package:lsm_app/features/post/models/post_feeds.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';

class CommentCard extends ConsumerStatefulWidget {
  const CommentCard({
    super.key,
    required this.username,
    required this.name,
    required this.content,
    this.imageUrl,
    required this.post,
    required this.comment,
  });

  final String username;
  final String name;
  final String content;
  final String? imageUrl;
  final Post? post;
  final Comment comment;
  @override
  ConsumerState<CommentCard> createState() => _CommentCardState();
}

class _CommentCardState extends ConsumerState<CommentCard> {
  final GlobalKey _menuKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(authProvider).userData;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppCachedImage(
              imageUrl:
                  'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
              width: 40.sp,
              height: 40.sp,
              shape: BoxShape.circle,
            ),
            8.horizontalSpace,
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
                    // TextRegular(
                    //   '#loneliness',
                    //   color: context.colorScheme.onSecondary.withOpacity(0.5),
                    // ),
                  ],
                ),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                TextRegular(
                  '3d',
                  color: context.colorScheme.onSecondary.withOpacity(0.5),
                ),
                12.horizontalSpace,
                InkWell(
                  key: _menuKey,
                  onTap: () {
                    final RenderBox renderBox =
                        _menuKey.currentContext!.findRenderObject()
                            as RenderBox;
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
                          icon: Icons.link,
                          label: 'Copy link',
                          color: context.colorScheme.onSecondary,
                          onTap: () {},
                        ),
                        if ((currentUser?.id.contains(
                              widget.post?.author?.id ?? '',
                            ) ??
                            false))
                          _buildMenuItem(
                            icon: Icons.delete_outlined,
                            label: 'Delete reply',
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
          // likesCount: widget.comment.likesCount,
          // commentsCount: 0,
          // savesCount: widget.comment.savesCount,
          isLike: widget.comment.isLiked,
          isSave: widget.comment.isSaved,
          isComment: true,
          comment: widget.comment,
        ),
      ],
    );
  }

  PopupMenuItem _buildMenuItem({
    required IconData icon,
    required String label,
    required Color? color,
    required VoidCallback onTap,
  }) {
    return PopupMenuItem(
      onTap: onTap,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          12.horizontalSpace,
          TextRegular(label, style: TextStyle(color: color)),
        ],
      ),
    );
  }
}
