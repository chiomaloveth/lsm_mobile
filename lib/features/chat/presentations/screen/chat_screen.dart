// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/app_image_picker.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/chat/presentations/widget/chat_card.dart';
import 'package:lsm_app/features/chat/presentations/widget/chat_top_bar.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  static const String routeName = '/chat-screen';

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final GlobalKey _menuKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.primaryContainer,
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        if (index == 0) SizedBox(height: 0.08.sh),
                        ChatCard(
                          name: 'John Doe',
                          isTherapist: false,
                          isCounsellor: false,
                          isFollowing: false,
                          message:
                              'Hello, how are you? I am fine, how about you? Thanks for reaching out. Honestly, some days are better than others. Thanks for reaching out. Honestly, some days are better than others.',
                        ),
                      ],
                    );
                  },
                ),
              ),
              ColoredBox(
                color: context.colorScheme.surface,
                child: Row(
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
                        ).onTap(
                          onTap: () {
                            final image = AppImagePicker().pickImage();
                          },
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
                ).padSymmetric(horizontal: 16, vertical: 12),
              ),
            ],
          ),

          // ).padOnly(top: 0.12.sh),
          Positioned(
            // top: 0,
            child: TopBar(
              username: '@emilythompson',
              name: 'Emily Thompson',
              isFollowing: true,
              isCounsellor: true,
              menuKey: _menuKey,
            ),
          ),
        ],
      ),
    );
  }
}
