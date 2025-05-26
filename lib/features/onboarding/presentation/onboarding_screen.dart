// ignore_for_file: deprecated_member_use

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/images.dart';
import 'package:lsm_app/core/constants/spacing.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_screen.dart';
import 'package:lsm_app/features/onboarding/model/emotion_model.dart';
import 'package:lsm_app/features/onboarding/presentation/widgets/wrap_button.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  static const String routeName = '/onboarding';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  String selectedEmotion = '';
  bool isSecondView = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: context.deviceHeight,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImage.kOnboardingImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            width: double.infinity,
            height: context.deviceHeight,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                end: Alignment.bottomCenter,
                begin: Alignment.topCenter,
                colors: [
                  Colors.transparent,
                  context.colorScheme.secondary.withOpacity(0.8),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
                child: isSecondView ? secondView(context) : firstView(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  SizedBox firstView(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 0.5.sh,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextRegular(
            'Hi, welcome to life and soul media',
            color: context.colorScheme.surface.withOpacity(0.7),
            fontWeight: FontWeight.w500,
          ),
          TextHeader(
            'How have you been \nfeeling these days',
            color: context.colorScheme.surface,
            fontSize: AppSpacings.k26,
            fontWeight: FontWeight.w500,
          ),
          25.verticalSpace,
          Wrap(
            spacing: AppSpacings.k12,
            runSpacing: AppSpacings.k12,
            children:
                emotions.map((title) {
                  return WrapButton(
                    title: title,
                    isSelected: selectedEmotion.contains(title),
                  ).onTap(
                    onTap: () {
                      setState(() {
                        selectedEmotion = title;
                      });
                    },
                  );
                }).toList(),
          ),
          Spacer(),
          CustomButton(
            title: "Continue",
            bgColor:
                selectedEmotion.isNotEmpty
                    ? context.colorScheme.surface
                    : context.colorScheme.surface.withOpacity(0.7),
            textColor: context.colorScheme.onSecondary,
            onTap:
                selectedEmotion.isEmpty
                    ? () {}
                    : () => setState(() => isSecondView = true),
          ),
          Spacer(),
        ],
      ).padSymmetric(horizontal: AppSpacings.k14),
    );
  }

  SizedBox secondView(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 0.4.sh,
      child: Column(
        spacing: AppSpacings.k12,
        children: [
          Image.asset(AppImage.kWhiteLSMLogo, height: 90.h),
          Spacer(),
          CustomButton(
            title: "Create an account",
            onTap: () {
              context.go(RegisterEmailScreen.routeName);
            },
          ),
          CustomButton(
            title: "Already have an account?, log in",
            bgColor: context.colorScheme.surface,
            onTap: () {
              context.go(LoginScreen.routeName);
            },
            textColor: context.colorScheme.onSecondary,
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpacings.k14,
            children: [
              TextRegular(
                'Privacy policy',
                color: context.colorScheme.surface,
                fontWeight: FontWeight.w500,
                fontSize: AppSpacings.k14,
              ),
              Container(
                width: AppSpacings.k6,
                height: AppSpacings.k6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.colorScheme.surface,
                ),
              ),

              TextRegular(
                'Terms of Service',
                color: context.colorScheme.surface,
                fontWeight: FontWeight.w500,
                fontSize: AppSpacings.k14,
              ),
            ],
          ),
          Spacer(),
        ],
      ),
    );
  }
}
