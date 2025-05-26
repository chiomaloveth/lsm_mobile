// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/home/presentation/widgets/comment_modal_sheet.dart';
import 'package:lsm_app/shared/styles/text_style.dart';

class ThreadBottomOptions extends StatefulWidget {
  const ThreadBottomOptions({
    super.key,
    required this.likesCount,
    required this.commentsCount,
    required this.savesCount,
    this.isLike = false,
    this.isSave = false,
    this.isComment = false,
  });

  final int likesCount;
  final int commentsCount;
  final int savesCount;
  final bool isLike;
  final bool isSave;
  final bool isComment;

  @override
  State<ThreadBottomOptions> createState() => _ThreadBottomOptionsState();
}

class _ThreadBottomOptionsState extends State<ThreadBottomOptions> {
  final isLike = ValueNotifier<bool>(false);
  final isSave = ValueNotifier<bool>(false);

  @override
  void initState() {
    isLike.value = widget.isLike;
    isSave.value = widget.isSave;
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
                '${widget.commentsCount} replies',
                color: context.colorScheme.onSecondary.withOpacity(0.5),
              ),
            ],
          ).onTap(
            onTap: () {
              CommentModalSheet.show(context);
            },
          ),
        Row(
          children: [
            SvgPicture.asset(
              isLike.value ? AppSvgs.kLikeFilled : AppSvgs.kLike,
            ),
            4.horizontalSpace,
            TextRegular(
              '${widget.likesCount} Likes',
              color: context.colorScheme.onSecondary.withOpacity(0.5),
            ),
          ],
        ).onTap(
          onTap: () {
            isLike.value = !isLike.value;
            setState(() {});
          },
        ),
        Row(
          children: [
            SvgPicture.asset(
              isSave.value ? AppSvgs.kBookmarkFilled : AppSvgs.kBookMark,
            ),
            4.horizontalSpace,
            TextRegular(
              '${widget.savesCount} saves',
              color: context.colorScheme.onSecondary.withOpacity(0.5),
            ),
          ],
        ).onTap(
          onTap: () {
            isSave.value = !isSave.value;
            setState(() {});
          },
        ),
      ],
    );
  }
}
