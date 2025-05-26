// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/home/presentation/widgets/comment_modal_sheet.dart';
import 'package:lsm_app/features/notification/presentation/widgets/notification_card.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/custom_appbar.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  static const String routeName = '/notification_screen';

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, title: 'Notifications'),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 1,
            color: context.colorScheme.secondary.withOpacity(0.2),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextRegular(
                  'Today',
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                ).padSymmetric(horizontal: 10.sp, vertical: 6.sp),

                Expanded(
                  child: ListView.builder(
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          NotificationCard(
                                name: 'John Doe',
                                time: '2 hours ago',
                                content:
                                    'Feeling lonely can trick you into thinking that nobody is there for you. The reality is, someone is always ready to listen.',
                                username: '@johndoe',
                                notificationContext: 'liked your post',
                              )
                              .onTap(
                                onTap: () {
                                  CommentModalSheet.show(context);
                                },
                              )
                              .padSymmetric(horizontal: 10.sp, vertical: 10.sp),
                          Container(
                            width: double.infinity,
                            height: 1,
                            color: context.colorScheme.secondary.withOpacity(
                              0.2,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
