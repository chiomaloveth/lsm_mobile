// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/home/presentation/widgets/comment_card.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class CommentModalSheet {
  static Future show(BuildContext context, {String? postId}) {
    final isAnonymousNotifier = ValueNotifier(false);

    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      scrollControlDisabledMaxHeightRatio: 0.8,
      showDragHandle: false,
      builder: (context) {
        return SizedBox(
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
                child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        CommentCard(
                          username: '@chosenone',
                          name: 'Chosen',
                          content:
                              "I've been battling depression for years. Therapy changed my life. If you're thinking about it, take that step. You’re worth it!",
                        ).padSymmetric(horizontal: 16, vertical: 8),
                        Divider(
                          height: 1,
                          color: context.colorScheme.secondary.withOpacity(0.2),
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
                          valueListenable: isAnonymousNotifier,
                          builder: (context, value, __) {
                            return Switch.adaptive(
                              value: isAnonymousNotifier.value,
                              onChanged: (_) {
                                isAnonymousNotifier.value =
                                    !isAnonymousNotifier.value;
                              },
                              activeColor: context.colorScheme.primary,
                              activeTrackColor: context.colorScheme.primary
                                  .withOpacity(0.2),
                              inactiveTrackColor: context
                                  .colorScheme
                                  .onSecondary
                                  .withOpacity(0.2),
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
                            controller: TextEditingController(),
                            title: '',
                            showTitle: false,
                            hintText: 'Reply to @healthmatters',
                            suffix: SvgPicture.asset(
                              AppSvgs.kImageIcon,
                              width: 18.sp,
                              height: 18.sp,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SvgPicture.asset(
                          AppSvgs.kSend,
                          width: 24.sp,
                          height: 24.sp,
                          fit: BoxFit.cover,
                        ).onTap(onTap: () => context.pop()),
                      ],
                    ),
                  ],
                ).padSymmetric(horizontal: 16, vertical: 8),
              ),
            ],
          ),
        );
      },
    );
  }
}
