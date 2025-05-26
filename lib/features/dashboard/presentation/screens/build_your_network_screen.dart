// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/fonts.dart';
import 'package:lsm_app/core/constants/images.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:lsm_app/features/dashboard/presentation/widget/network_card.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_button.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';

class BuildYourNetworkScreen extends StatelessWidget {
  const BuildYourNetworkScreen({super.key});

  static const String routeName = '/build-your-network';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          40.verticalSpace,
          Container(
            width: context.deviceWidth,
            height: context.deviceHeight * 0.32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              // color: Colors.blue,
              image: DecorationImage(
                image: AssetImage(AppImage.kConfetti),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextRegular(
                  'Start your journey here',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                12.verticalSpace,
                SizedBox(
                  width: double.infinity,
                  height: 100,
                  child: LayoutBuilder(
                    builder:
                        (context, constraints) => Stack(
                          children: [
                            Positioned(
                              left: constraints.maxWidth / 2 - 100,
                              top: constraints.maxHeight / 2 - 40,
                              child: AppCachedImage(
                                width: constraints.maxWidth / 5.5,
                                height: constraints.maxWidth / 5.5,
                                imageUrl:
                                    "https://images.pexels.com/photos/30333759/pexels-photo-30333759/free-photo-of-thoughtful-woman-in-blue-dragons-hoodie-indoors.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load",
                                shape: BoxShape.circle,
                              ),
                            ),
                            Positioned(
                              right: constraints.maxWidth / 2 - 100,
                              top: constraints.maxHeight / 2 - 40,
                              child: AppCachedImage(
                                width: constraints.maxWidth / 5.5,
                                height: constraints.maxWidth / 5.5,
                                imageUrl:
                                    "https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load",
                                shape: BoxShape.circle,
                              ),
                            ),
                            Align(
                              alignment: Alignment.center,
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 4,
                                    color:
                                        context.theme.scaffoldBackgroundColor,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: AppCachedImage(
                                  width: constraints.maxWidth / 5,
                                  height: constraints.maxWidth / 5,
                                  imageUrl:
                                      "https://images.pexels.com/photos/29107893/pexels-photo-29107893/free-photo-of-traditional-berber-man-in-ksar-of-ait-benhaddou.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load",
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
                  ),
                ),
                14.verticalSpace,
                TextHeader('Build your network', fontWeight: FontWeight.w600),
                TextRegularRich(
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontFamily: AppFont.font,
                    color: context.colorScheme.onSecondary.withOpacity(0.5),
                    fontWeight: FontWeight.w500,
                  ),
                  spans: [
                    TextSpan(text: "To make your experience better"),
                    TextSpan(
                      text: " follow people",
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(
                      text:
                          '\nwho share stories that matter to you, build your ',
                    ),
                    TextSpan(
                      text: " support network",
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(text: " today!"),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder:
                  (_, index) => Column(
                    children: [
                      NetworkCard(
                        name: 'John Doe',
                        username: '@johndoe',
                        isFollowing: false,
                      ).padOnly(bottom: 5),
                      Container(
                        width: double.infinity,
                        height: 1,
                        color: context.colorScheme.secondary.withOpacity(0.2),
                      ),
                    ],
                  ),
            ),
          ),
          CustomButton(
            title: 'Continue',
            onTap: () {
              context.pushReplacement(DashboardScreen.routeName);
            },
          ).padOnly(top: 10),
          20.verticalSpace,
        ],
      ),
    );
  }
}
