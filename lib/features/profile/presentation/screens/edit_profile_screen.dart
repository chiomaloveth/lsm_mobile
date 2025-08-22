// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:logger/logger.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/service/provider/upload_provider.dart';
import 'package:lsm_app/core/utils/app_image_picker.dart';
import 'package:lsm_app/core/utils/custom_snack_bar.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/profile/presentation/provider/profile_provider.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  static const String routeName = '/edit-profile';

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final userNameController = TextEditingController();
  final emailController = TextEditingController();
  final countryController = TextEditingController();

  @override
  void initState() {
    firstNameController.text = ref.read(authProvider).userData?.firstName ?? '';
    lastNameController.text = ref.read(authProvider).userData?.lastName ?? '';
    userNameController.text = ref.read(authProvider).userData?.username ?? '';
    emailController.text = ref.read(authProvider).userData?.email ?? '';
    // countryController.text = ref.read(authProvider).userData?.country ?? '';
    super.initState();
  }

  XFile? image;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider);
    // final imageUrl = File(image?.path ?? '');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        forceMaterialTransparency: true,
        titleSpacing: 0,
        leading: Icon(
          CupertinoIcons.back,
          color: context.colorScheme.onSecondary,
        ).onTap(onTap: () => context.pop()),
        title: TextRegular('Edit Profile', fontSize: 18),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Divider(color: context.colorScheme.onSecondary.withOpacity(0.05)),
          Expanded(
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: Column(
                children: [
                  18.verticalSpace,
                  Stack(
                    children: [
                      if (image == null)
                        AppCachedImage(
                          imageUrl: user.userData?.profilePicture ?? '',
                          // 'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
                          shape: BoxShape.circle,
                        )
                      else
                        AppFileImage(imageFile: image!, shape: BoxShape.circle),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: context.colorScheme.primary,
                            shape: BoxShape.circle,
                          ),
                          child: SvgPicture.asset(
                            AppSvgs.kEditIcon,
                            color: Colors.white,
                            width: 16,
                            fit: BoxFit.cover,
                          ),
                        ).onTap(
                          onTap: () async {
                            final XFile val;
                            try {
                              val = await AppImagePicker().pickImage();
                            } on Exception catch (e) {
                              Logger().e(e);
                              showCustomSnackBar(
                                context,
                                message: "Failed to pick image",
                              );
                              return;
                            }
                            setState(() {
                              image = val;
                            });
                            if (image == null) return;
                            await ref
                                .read(uploadProvider.notifier)
                                .uploadImage(image!);
                            final imageUrl = ref.read(uploadProvider);
                            await ref
                                .read(profileProvider.notifier)
                                .updateProfilePicture(context, imageUrl);

                            await ref
                                .read(profileProvider.notifier)
                                .getUserStats(
                                  context,
                                  id: user.userData?.id ?? '',
                                  isCurrentUser: true,
                                );
                          },
                        ),
                      ),
                    ],
                  ),
                  18.verticalSpace,
                  AppField(
                    controller: firstNameController,
                    title: 'Name',
                    hintText: 'Enter name',
                  ),
                  18.verticalSpace,
                  AppField(
                    controller: lastNameController,
                    title: 'Last Name',
                    hintText: 'Enter last name',
                  ),
                  18.verticalSpace,
                  AppField(
                    controller: userNameController,
                    title: 'Username',
                    hintText: 'Enter username',
                  ),
                  18.verticalSpace,
                  AppField(
                    controller: countryController,
                    title: 'Country',
                    hintText: 'Enter country',
                    readOnly: true,
                    suffix: Icon(
                      Icons.keyboard_arrow_down,
                      color: context.colorScheme.onSecondary,
                    ),
                  ),
                  18.verticalSpace,
                  AppField(
                    controller: emailController,
                    title: 'Email',
                    hintText: 'Enter email',
                    suffix: SvgPicture.asset(
                      AppSvgs.kEditIcon,
                      width: 8,
                      fit: BoxFit.contain,
                      colorFilter: ColorFilter.mode(
                        context.colorScheme.onSecondary,
                        BlendMode.srcIn,
                      ),
                    ).pad(15),
                  ),
                  140.verticalSpace,
                  CustomButton(title: 'Save changes', onTap: showSaveDialog),
                ],
              ).padSymmetric(horizontal: 14),
            ),
          ),
        ],
      ),
    );
  }

  void showSaveDialog() {
    showAdaptiveDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: TextRegular(
            'Save changes',
            textAlign: TextAlign.center,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
          content: TextRegular(
            "You've made some edits.\nWould you like to save before leaving?",
            color: context.colorScheme.onSecondary.withOpacity(0.5),
            fontSize: 16,
            textAlign: TextAlign.center,
          ),
          actions: [
            Row(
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
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: TextRegular(
                        "Don't save",
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colorScheme.onSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    onPressed: () {
                      context.pop();
                    },
                  ),
                ),
                10.horizontalSpace,
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: context.colorScheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      minimumSize: Size(0, 40.h),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: TextRegular(
                        'Save changes',
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colorScheme.surface,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    onPressed: () {
                      context.pop();
                      context.pop();
                    },
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
