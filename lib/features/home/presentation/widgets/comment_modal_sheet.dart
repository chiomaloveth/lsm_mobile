// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/home/presentation/widgets/comment_card.dart';
import 'package:lsm_app/features/post/models/post_feeds.dart';
import 'package:lsm_app/features/post/provider/post_provider.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class CommentModalSheet {
  static Future show(
    BuildContext context, {
    String? postId,
    String? username,
    Post? post,
  }) {
    final isAnonymousNotifier = ValueNotifier(false);

    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      scrollControlDisabledMaxHeightRatio: 0.8,
      showDragHandle: false,
      builder: (context) {
        return CommentSheet(
          isAnonymousNotifier: isAnonymousNotifier,
          postId: postId ?? '',
          username: username ?? '',
          post: post,
        );
      },
    );
  }
}

class CommentSheet extends ConsumerStatefulWidget {
  const CommentSheet({
    super.key,
    required this.isAnonymousNotifier,
    required this.postId,
    required this.username,
    required this.post,
  });

  final ValueNotifier<bool> isAnonymousNotifier;
  final String postId;
  final String username;
  final Post? post;
  @override
  ConsumerState<CommentSheet> createState() => _CommentSheetState();
}

class _CommentSheetState extends ConsumerState<CommentSheet> {
  final commentController = TextEditingController();

  @override
  void initState() {
    ref.read(postProvider).comments?.data.clear();
    ref
        .read(postProvider.notifier)
        .getPostComments(context, postId: widget.postId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final comments = ref.watch(postProvider).comments?.data ?? [];
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SizedBox(
        height: 0.8.sh,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(
                  CupertinoIcons.back,
                  color: context.colorScheme.onSecondary,
                ).onTap(onTap: () => context.pop()),
                16.horizontalSpace,
                TextRegular('Replies', fontSize: 18),
              ],
            ).padSymmetric(horizontal: 16, vertical: 8),
            Divider(
              height: 1,
              color: context.colorScheme.secondary.withOpacity(0.2),
            ),
            Expanded(
              child:
                  comments.isEmpty
                      ? const Center(child: TextBold('No comments found'))
                      : ListView.builder(
                        itemCount: comments.length,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              CommentCard(
                                username: comments[index].author.lastName,
                                name: comments[index].author.firstName,
                                content: comments[index].content,
                                post: widget.post,
                                comment: comments[index],
                              ).padSymmetric(horizontal: 16, vertical: 8),
                              Divider(
                                height: 1,
                                color: context.colorScheme.secondary
                                    .withOpacity(0.2),
                              ),
                            ],
                          );
                        },
                      ),
            ),
            Container(
              height: 0.15.sh,
              width: double.infinity,
              color: context.colorScheme.surface,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextRegular('Set to anonymous?'),
                      ValueListenableBuilder(
                        valueListenable: widget.isAnonymousNotifier,
                        builder: (context, value, __) {
                          return Transform.scale(
                            scale: 0.8,
                            child: Switch.adaptive(
                              value: widget.isAnonymousNotifier.value,
                              onChanged: (_) {
                                widget.isAnonymousNotifier.value =
                                    !widget.isAnonymousNotifier.value;
                              },
                              activeColor: context.colorScheme.primary,
                              activeTrackColor: context.colorScheme.primary
                                  .withOpacity(0.2),
                              inactiveTrackColor: context
                                  .colorScheme
                                  .onSecondary
                                  .withOpacity(0.2),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  Row(
                    spacing: 12,
                    children: [
                      Expanded(
                        child: AppField(
                          controller: commentController,
                          title: '',
                          showTitle: false,
                          hintText: 'Reply to ${widget.username}',
                          suffix: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SvgPicture.asset(
                              AppSvgs.kImageIcon,
                              width: 14,
                              height: 14,
                              fit: BoxFit.contain,
                            ),
                          ),
                          onChanged: (value) {
                            setState(() {});
                          },
                        ),
                      ),
                      SvgPicture.asset(
                        AppSvgs.kSend,
                        colorFilter: ColorFilter.mode(
                          commentController.text.isEmpty
                              ? context.colorScheme.onSecondary.withOpacity(0.5)
                              : context.colorScheme.primary,
                          BlendMode.srcIn,
                        ),
                        width: 24,
                        height: 24,
                        fit: BoxFit.cover,
                      ).onTap(
                        onTap: () async {
                          if (commentController.text.isEmpty) {
                            return;
                          }
                          await ref
                              .read(postProvider.notifier)
                              .postComment(
                                context,
                                postId: widget.postId,
                                content: commentController.text,
                                isAnonymous: widget.isAnonymousNotifier.value,
                              );
                          commentController.clear();
                        },
                      ),
                    ],
                  ),
                ],
              ).padSymmetric(horizontal: 16, vertical: 8),
            ),
          ],
        ),
      ),
    );
  }
}
