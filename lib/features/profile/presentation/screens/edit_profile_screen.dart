// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  static const String routeName = '/edit-profile';

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final nameController = TextEditingController(text: 'John Doe');
  final userNameController = TextEditingController(text: 'johndoe');
  final emailController = TextEditingController(text: 'nKu3o@example.com');
  final countryController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
                      AppCachedImage(
                        imageUrl:
                            'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
                        shape: BoxShape.circle,
                      ),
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
                        ),
                      ),
                    ],
                  ),
                  18.verticalSpace,
                  AppField(
                    controller: nameController,
                    title: 'Name',
                    hintText: 'Enter name',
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
