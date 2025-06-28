// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/service/provider/upload_provider.dart';
import 'package:lsm_app/core/utils/app_image_picker.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/post/presentation/widgets/create_post_app_bar.dart';
import 'package:lsm_app/features/post/provider/post_provider.dart';
import 'package:lsm_app/features/post/provider/post_state.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class CreatePostScreen extends ConsumerStatefulWidget {
  const CreatePostScreen({super.key});

  static const String routeName = '/create-post-screen';

  @override
  ConsumerState<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends ConsumerState<CreatePostScreen> {
  final GlobalKey _menuKey = GlobalKey();

  bool isAnonymous = false;

  final postController = TextEditingController();
  // String? category;
  String? imageUrl;

  XFile? images;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.read(postProvider.notifier).getCategories(context);
      ref.read(uploadProvider.notifier).getImageFromLocalStorage();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).userData;
    return Scaffold(
      appBar: createPostAppBar(context, _menuKey, ref),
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

                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextRegular(
                          isAnonymous
                              ? 'Anonymous'
                              : user?.firstName ??
                                  '', // TODO change to live data
                          //Change the name to anonymous when anonymous is selected
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                        TextRegular(
                          isAnonymous
                              ? '@anonymous'
                              : '@${user?.username ?? ''}', // TODO change to live data
                          //Change the user name to anonymous when anonymous is selected
                          color: context.colorScheme.primary,
                        ),
                        12.verticalSpace,
                        Expanded(
                          child: AppField(
                            controller: postController,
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
                          )
                        else if (ref.watch(uploadProvider).isNotEmpty &&
                            imageUrl != null)
                          AppCachedImage(
                            imageUrl: ref.watch(uploadProvider),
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
                                await ref
                                    .read(uploadProvider.notifier)
                                    .uploadImage(image);
                                setState(() {
                                  imageUrl = ref.watch(uploadProvider);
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
                            Transform.scale(
                              scale: 0.8,
                              child: Switch.adaptive(
                                value: isAnonymous,
                                onChanged: (_) {
                                  setState(() {
                                    isAnonymous = !isAnonymous;
                                  });
                                },
                                activeColor: context.colorScheme.primary,
                                activeTrackColor: context.colorScheme.primary
                                    .withOpacity(0.5),
                                inactiveTrackColor: context
                                    .colorScheme
                                    .onSecondary
                                    .withOpacity(0.2),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ).padSymmetric(horizontal: 14.w),
            ),
            Divider(
              height: 1,
              color: context.colorScheme.onSecondary.withOpacity(0.1),
            ),
            SizedBox(height: 0.4.sh),
            CustomButton(
              title: 'Send post',
              onTap: () {
                final category = ref.watch(postProvider).category;
                ref
                    .read(postProvider.notifier)
                    .createPost(
                      context,
                      request: CreatePostRequest(
                        title: postController.text,
                        content: postController.text,
                        categoryId: category?.id ?? '',
                        imageUrl: imageUrl ?? '',
                        isAnonymous: isAnonymous,
                      ),
                    );
              },
            ),
            60.verticalSpace,
          ],
        ),
      ),
    );
  }
}
