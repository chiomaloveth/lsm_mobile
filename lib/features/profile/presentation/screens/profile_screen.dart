// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:lsm_app/features/profile/presentation/widgets/post_tabs.dart';
import 'package:lsm_app/features/profile/presentation/widgets/profile_top_card.dart';
import 'package:lsm_app/features/profile/presentation/widgets/save_tab.dart';
import 'package:lsm_app/features/profile/presentation/widgets/settings_tab.dart';
import 'package:lsm_app/features/profile/presentation/widgets/settings_top_bar.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:talker/talker.dart';

// ignore: must_be_immutable
class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  ValueNotifier<int> currentIndex = ValueNotifier(0);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 0.2.sh,
            decoration: BoxDecoration(
              // color: context.colorScheme.primary,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  context.colorScheme.primary.withOpacity(0.5),
                  context.colorScheme.surface,
                ],
              ),
            ),
          ),

          ValueListenableBuilder(
            valueListenable: currentIndex,
            builder: (context, value, child) {
              return Column(
                children: [
                  ProfileTopCard(),
                  8.verticalSpace,
                  Row(
                    spacing: 12.w,
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            backgroundColor: context.colorScheme.onSecondary
                                .withOpacity(0.1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            minimumSize: Size(0, 40.h),
                          ),
                          child: TextRegular(
                            'Share profile',
                            style: context.textTheme.bodyLarge?.copyWith(
                              color: context.colorScheme.onSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          onPressed: () {},
                        ),
                      ),

                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            backgroundColor: context.colorScheme.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            minimumSize: Size(0.45.sw, 40.h),
                          ),
                          child: TextRegular(
                            'Edit profile',
                            style: context.textTheme.bodyLarge?.copyWith(
                              color: context.colorScheme.surface,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          onPressed: () {
                            context.push(EditProfileScreen.routeName);
                          },
                        ),
                      ),
                    ],
                  ),
                  //Settings tab with settings posts and saved posts
                  12.verticalSpace,
                  SettingTopBar(
                    onTap: (index) {
                      Talker().info(index);
                      currentIndex.value = index;
                      // setState(() {});
                    },
                  ),
                  16.verticalSpace,
                  if (currentIndex.value == 0)
                    SettingsTab()
                  else if (currentIndex.value == 1)
                    PostsTab()
                  else if (currentIndex.value == 2)
                    SavedTab(),
                ],
              ).padOnly(top: 0.06.sh).padSymmetric(horizontal: 14);
            },
          ),
        ],
      ),
    );
  }
}
