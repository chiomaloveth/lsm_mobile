// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/home/presentation/widgets/comment_modal_sheet.dart';
import 'package:lsm_app/features/post/models/comments.dart';
import 'package:lsm_app/features/post/models/post_feeds.dart';
import 'package:lsm_app/features/post/provider/post_provider.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class ThreadBottomOptions extends ConsumerStatefulWidget {
  const ThreadBottomOptions({
    super.key,
    // required this.likesCount,
    // required this.commentsCount,
    // required this.savesCount,
    this.isLike = false,
    this.isSave = false,
    this.isComment = false,
    this.post,
    this.comment,
  });

  // final int likesCount;
  // final int commentsCount;
  // final int savesCount;
  final bool isLike;
  final bool isSave;
  final bool isComment;
  final Post? post;
  final Comment? comment;

  @override
  ConsumerState<ThreadBottomOptions> createState() =>
      _ThreadBottomOptionsState();
}

class _ThreadBottomOptionsState extends ConsumerState<ThreadBottomOptions> {
  // final isLike = ValueNotifier<bool>(false);
  // final isSave = ValueNotifier<bool>(false);
  // int likesCount = 0;
  // int commentsCount = 0;
  // int savesCount = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      spacing: 12.w,
      children: [
        if (!widget.isComment)
          Row(
            children: [
              SvgPicture.asset(AppSvgs.kComments),
              4.horizontalSpace,
              TextRegular(
                '${widget.post?.commentsCount ?? 0} replies',
                color: context.colorScheme.onSecondary.withOpacity(0.5),
              ),
            ],
          ).onTap(
            onTap: () {
              CommentModalSheet.show(
                context,
                postId: widget.post?.id ?? '',
                username: widget.post?.author?.lastName ?? '',
                post: widget.post,
              );
            },
          ),
        Row(
          children: [
            SvgPicture.asset(
              widget.isComment
                  ? widget.comment?.isLiked ?? false
                      ? AppSvgs.kLikeFilled
                      : AppSvgs.kLike
                  : widget.post?.isLiked ?? false
                  ? AppSvgs.kLikeFilled
                  : AppSvgs.kLike,
            ),
            4.horizontalSpace,
            TextRegular(
              widget.isComment
                  ? '${widget.comment?.likesCount ?? 0} Likes'
                  : '${widget.post?.likesCount ?? 0} Likes',
              color: context.colorScheme.onSecondary.withOpacity(0.5),
            ),
          ],
        ).onTap(
          onTap: () async {
            if (!widget.isComment) {
              final isLiked = widget.post?.isLiked ?? false;
              // if (!isLiked) return;
              setState(() {
                widget.post!.isLiked = !widget.post!.isLiked!;
                widget.post!.likesCount =
                    widget.post!.isLiked!
                        ? widget.post!.likesCount! + 1
                        : widget.post!.likesCount! - 1;
              });
              final result = await ref
                  .read(postProvider.notifier)
                  .likeUnlikePost(context, widget.post?.id ?? '');
              if (!result) {
                setState(() {
                  if (isLiked) {
                    widget.post!.isLiked = false;
                    widget.post!.likesCount = widget.post!.likesCount! - 1;
                  } else {
                    widget.post!.isLiked = true;
                    widget.post!.likesCount = widget.post!.likesCount! + 1;
                  }
                });
              }
            } else {
              final isLiked = widget.comment?.isLiked ?? false;
              setState(() {
                widget.comment!.isLiked = !widget.comment!.isLiked;
                widget.comment!.likesCount =
                    widget.comment!.isLiked
                        ? widget.comment!.likesCount + 1
                        : widget.comment!.likesCount - 1;
              });
              final result = await ref
                  .read(postProvider.notifier)
                  .likeUnlikeComment(context, widget.comment?.id ?? '');
              if (!result) {
                setState(() {
                  if (isLiked) {
                    widget.comment!.isLiked = false;
                    widget.comment!.likesCount = widget.comment!.likesCount - 1;
                  } else {
                    widget.comment!.isLiked = true;
                    widget.comment!.likesCount = widget.comment!.likesCount + 1;
                  }
                });
              }
            }
          },
        ),
        Row(
          children: [
            SvgPicture.asset(
              widget.isSave
                  ? AppSvgs.kBookmarkFilled
                  : widget.isComment
                  ? widget.comment?.isSaved ?? false
                      ? AppSvgs.kBookmarkFilled
                      : AppSvgs.kBookMark
                  : widget.post?.isSaved ?? false
                  ? AppSvgs.kBookmarkFilled
                  : AppSvgs.kBookMark,
            ),
            4.horizontalSpace,
            TextRegular(
              widget.isComment
                  ? '${widget.comment?.savesCount ?? 0} saves'
                  : '${widget.post?.savesCount ?? 0} saves',
              color: context.colorScheme.onSecondary.withOpacity(0.5),
            ),
          ],
        ).onTap(
          onTap: () async {
            if (!widget.isComment) {
              final isSaved = widget.post?.isSaved ?? false;
              setState(() {
                widget.post!.isSaved = !widget.post!.isSaved!;
                widget.post!.savesCount =
                    widget.post!.isSaved!
                        ? widget.post!.savesCount! + 1
                        : widget.post!.savesCount! - 1;
              });
              final result = await ref
                  .read(postProvider.notifier)
                  .saveUnsavePost(context, widget.post?.id ?? '');
              if (!result) {
                setState(() {
                  if (isSaved) {
                    widget.post!.isSaved = false;
                    widget.post!.savesCount = widget.post!.savesCount! - 1;
                  } else {
                    widget.post!.isSaved = true;
                    widget.post!.savesCount = widget.post!.savesCount! + 1;
                  }
                });
              }
            } else {
              final isSaved = widget.comment?.isSaved ?? false;
              setState(() {
                widget.comment!.isSaved = !widget.comment!.isSaved;
                widget.comment!.savesCount =
                    widget.comment!.isSaved
                        ? widget.comment!.savesCount + 1
                        : widget.comment!.savesCount - 1;
              });
              final result = await ref
                  .read(postProvider.notifier)
                  .saveUnsaveComment(context, widget.comment?.id ?? '');
              if (!result) {
                setState(() {
                  if (isSaved) {
                    widget.comment!.isSaved = false;
                    widget.comment!.savesCount = widget.comment!.savesCount - 1;
                  } else {
                    widget.comment!.isSaved = true;
                    widget.comment!.savesCount = widget.comment!.savesCount + 1;
                  }
                });
              }
            }
          },
        ),
      ],
    );
  }
}
