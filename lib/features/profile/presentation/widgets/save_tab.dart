// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/home/presentation/widgets/thread_card.dart';
import 'package:lsm_app/features/post/provider/post_provider.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:talker/talker.dart';

class SavedTab extends ConsumerStatefulWidget {
  const SavedTab({super.key});

  @override
  ConsumerState<SavedTab> createState() => _SavedTabState();
}

class _SavedTabState extends ConsumerState<SavedTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref
          .read(postProvider.notifier)
          .getCurrentUserSavedPosts(context, limit: 10, page: 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final savedPosts = ref.watch(postProvider).savedPosts;
    return Expanded(
      child:
          savedPosts?.data.isEmpty ?? true
              ? Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    TextHeader(
                      'Oops!, nothing here',
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    TextRegular(
                      'There’s nothing to see here at the moment.',
                      textAlign: TextAlign.center,
                      color: context.colorScheme.onSecondary.withOpacity(0.5),
                    ),
                    SizedBox(width: double.infinity),
                  ],
                ),
              )
              : ListView.builder(
                itemCount: savedPosts?.data.length ?? 0,
                itemBuilder: (context, index) {
                  log(savedPosts?.data[index].toJson().toString() ?? '');
                  return Column(
                    children: [
                      ThreadCard(
                        // TODO: Add author username in place of last name
                        username:
                            savedPosts?.data[index].author?.lastName ?? '',
                        name: savedPosts?.data[index].author?.firstName ?? '',
                        content: savedPosts?.data[index].content ?? '',
                        isSaved: true,
                        post: savedPosts?.data[index],
                      ),
                      Divider(
                        color: context.colorScheme.onSecondary.withOpacity(
                          0.05,
                        ),
                      ),
                    ],
                  );
                },
              ),
    );
  }
}
