// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/home/presentation/widgets/thread_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lsm_app/features/post/presentation/screens/create_post_screen.dart';
import 'package:lsm_app/features/post/provider/post_provider.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:logger/logger.dart';

class PostsTab extends ConsumerStatefulWidget {
  const PostsTab({
    super.key,
    this.showPadding = false,
    this.userId,
    this.isOtherUser = false,
  });
  final bool showPadding;
  final String? userId;
  final bool isOtherUser;

  @override
  ConsumerState<PostsTab> createState() => _PostsTabState();
}

class _PostsTabState extends ConsumerState<PostsTab> {
  @override
  void initState() {
    super.initState();
    Logger().i('Getting current user posts ${widget.userId} value');
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      if (widget.userId == null) {
        await ref
            .read(postProvider.notifier)
            .getCurrentUserPosts(context, limit: 10, page: 1);
      } else {
        if (widget.userId != null) {
          Logger().i('Getting other user posts');
          await ref
              .read(postProvider.notifier)
              .getOtherUserPosts(
                context,
                limit: 10,
                page: 1,
                userId: widget.userId!,
              );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final posts =
        widget.userId == null
            ? ref.watch(postProvider).currentUserPosts?.data ?? []
            : ref.watch(postProvider).otherUserPosts?.data ?? [];
    return Expanded(
      child:
          posts.isEmpty
              ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextHeader(
                    'Oops!, nothing here',
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  if (!widget.isOtherUser)
                    TextRegular(
                      'There’s nothing to see here at the moment, \ncreate a post to get started',
                      textAlign: TextAlign.center,
                      color: context.colorScheme.onSecondary.withOpacity(0.5),
                    )
                  else
                    TextRegular(
                      'There’s nothing to see here at the moment.',
                      textAlign: TextAlign.center,
                      color: context.colorScheme.onSecondary.withOpacity(0.5),
                    ),
                  SizedBox(width: double.infinity),
                  SizedBox(height: 20.sp),
                  if (!widget.isOtherUser)
                    CustomButton(
                      title: 'Create Post',
                      width: 150.sp,
                      onTap: () {
                        context.push(CreatePostScreen.routeName);
                      },
                    ),
                ],
              )
              : RefreshIndicator(
                onRefresh: () async {
                  if (widget.userId == null) {
                    ref
                        .read(postProvider.notifier)
                        .getCurrentUserPosts(context, limit: 10, page: 1);
                  } else {
                    ref
                        .read(postProvider.notifier)
                        .getOtherUserPosts(
                          context,
                          limit: 10,
                          page: 1,
                          userId: widget.userId!,
                        );
                  }
                },
                child: ListView.builder(
                  padding: EdgeInsets.only(top: 0),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        ThreadCard(
                          username: posts[index].author?.firstName ?? '',
                          name: posts[index].author?.firstName ?? '',
                          content: posts[index].content ?? '',
                          post: posts[index],
                        ),
                        Divider(
                          color: context.colorScheme.onSecondary.withOpacity(
                            0.05,
                          ),
                        ),
                      ],
                    ).padSymmetric(horizontal: widget.showPadding ? 14 : 0);
                  },
                ),
              ),
    );
  }
}
