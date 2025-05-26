// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/app_image_picker.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/post/presentation/widgets/create_post_app_bar.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  static const String routeName = '/create-post-screen';

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final GlobalKey _menuKey = GlobalKey();

  final isAnonymousNotifier = ValueNotifier(false);

  File? images;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: createPostAppBar(context, _menuKey),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Divider(
              height: 1,
              color: context.colorScheme.onSecondary.withOpacity(0.1),
            ),
            12.verticalSpace,
            IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppCachedImage(
                    imageUrl:
                        'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
                    width: 40.sp,
                    height: 40.sp,
                    shape: BoxShape.circle,
                  ),
                  14.horizontalSpace,
                  ValueListenableBuilder(
                    valueListenable: isAnonymousNotifier,
                    builder: (context, value, __) {
                      return Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextRegular(
                              isAnonymousNotifier.value
                                  ? 'Anonymous'
                                  : "Chosen", // TODO change to live data
                              //Change the name to anonymous when anonymous is selected
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                            TextRegular(
                              isAnonymousNotifier.value
                                  ? '@anonymous'
                                  : '@username', // TODO change to live data
                              //Change the user name to anonymous when anonymous is selected
                              color: context.colorScheme.primary,
                            ),
                            12.verticalSpace,
                            Expanded(
                              child: AppField(
                                controller: TextEditingController(),
                                title: '',
                                showTitle: false,
                                maxLines: 10,
                                minLines: 1,
                                hintText: "Tell us, what's going on?",
                                background: Colors.transparent,
                              ),
                            ),
                            14.verticalSpace,
                            if (images != null)
                              AppFileImage(
                                imageFile: images!,
                                width: double.infinity,
                                height: 200.sp,
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  AppSvgs.kImageIcon,
                                  width: 24.sp,
                                  height: 24.sp,
                                  colorFilter: ColorFilter.mode(
                                    context.colorScheme.onSecondary,
                                    BlendMode.srcIn,
                                  ),
                                ).onTap(
                                  onTap: () async {
                                    final image =
                                        await AppImagePicker().pickImage();
                                    setState(() {
                                      images = image;
                                    });
                                  },
                                ),
                                8.horizontalSpace,
                                SvgPicture.asset(
                                  AppSvgs.kVideoIcon,
                                  width: 15.sp,
                                  height: 15.sp,
                                  colorFilter: ColorFilter.mode(
                                    context.colorScheme.onSecondary,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                Spacer(),
                                TextRegular('Set to anonymous?'),
                                8.horizontalSpace,
                                Switch.adaptive(
                                  value: isAnonymousNotifier.value,
                                  onChanged: (_) {
                                    isAnonymousNotifier.value =
                                        !isAnonymousNotifier.value;
                                  },
                                  activeColor: context.colorScheme.primary,
                                  activeTrackColor: context.colorScheme.primary
                                      .withOpacity(0.5),
                                  inactiveTrackColor: context
                                      .colorScheme
                                      .onSecondary
                                      .withOpacity(0.2),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ).padSymmetric(horizontal: 14.w),
            ),
            Divider(
              height: 1,
              color: context.colorScheme.onSecondary.withOpacity(0.1),
            ),
            SizedBox(height: 0.6.sh),
            CustomButton(
              title: 'Send post',
              onTap: () {
                context.pop();
              },
            ),
            60.verticalSpace,
          ],
        ),
      ),
    );
  }
}
