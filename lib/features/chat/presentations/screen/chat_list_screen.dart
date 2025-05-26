// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/chat/presentations/screen/chat_screen.dart';
import 'package:lsm_app/features/chat/presentations/widget/message_card.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leadingWidth: 0,
        title: TextHeader('Messages', fontWeight: FontWeight.w500),
      ),
      body: Column(
        children: [
          AppField(
            controller: TextEditingController(),
            title: '',
            prefixIcon: SvgPicture.asset(
              AppSvgs.kSearchInactive,
            ).padOnly(left: 8.w),
            hintText: 'Search...',
            showTitle: false,
            onTap: () {
              // selectedName.value = topList[1];
            },
          ).padSymmetric(horizontal: 12.sp).padOnly(bottom: 12.sp),
          Container(
            width: double.infinity,
            height: 1,
            color: context.colorScheme.secondary.withOpacity(0.2),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 6,
              itemBuilder:
                  (context, index) => Column(
                    children: [
                      MessageCard(
                        name: 'John Doe',
                        message:
                            'Thanks for reaching out. Honestly, some days are better than others.',
                        isFollowing: true,
                      ).onTap(
                        onTap: () {
                          context.push(ChatScreen.routeName);
                        },
                      ),
                      Container(
                        width: double.infinity,
                        height: 1,
                        color: context.colorScheme.secondary.withOpacity(0.2),
                      ),
                    ],
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
