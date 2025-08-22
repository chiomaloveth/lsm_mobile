import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glassmorphism_widgets/glassmorphism_widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/constants/colors.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/chat/presentations/screen/chat_list_screen.dart';
import 'package:lsm_app/features/dashboard/presentation/widget/custom_bottom_nav_bar.dart';
import 'package:lsm_app/features/dashboard/presentation/provider/dashboard_provider.dart';
import 'package:lsm_app/features/explore/presentation/screens/explore_screen.dart';
import 'package:lsm_app/features/home/presentation/screens/home.dart';
import 'package:lsm_app/features/post/presentation/screens/create_post_screen.dart';
import 'package:lsm_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  static const String routeName = "/dashboard-screen";

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  // final pageController = PageController(initialPage: 0);

  // @override
  // void dispose() {
  //   pageController.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // PageView.builder(
          //   controller: pageController,
          //   physics: NeverScrollableScrollPhysics(),
          //   itemBuilder:
          //       (context, index) =>
          IndexedStack(
            index: ref.watch(dashboardProvider),
            children: pages.map((e) => e.padOnly(bottom: 60.h)).toList(),
          ),
          // itemCount: pages.length,
          // ),

          // ).padOnly(bottom: 60.h),
          Align(
            alignment: Alignment.bottomCenter,
            child: GlassContainer(
              blur: 6,
              border: 0,
              borderRadius: BorderRadius.circular(0),
              child: CustomNavigationBar(
                currentIndex: ref.watch(dashboardProvider),
                onTap: (index) {
                  ref.read(dashboardProvider.notifier).changeIndex(index);
                  // pageController.jumpToPage(ref.watch(dashboardProvider));
                  setState(() {});
                },
                items: [
                  BottomButton(
                    icon: SvgPicture.asset(
                      AppSvgs.kHomeActive,
                      colorFilter: ColorFilter.mode(
                        ref.watch(dashboardProvider) == 0
                            ? context.colorScheme.primary
                            : AppColors.kDasboardInactiveIcon,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  BottomButton(
                    icon: SvgPicture.asset(
                      AppSvgs.kSearchInactive,
                      colorFilter: ColorFilter.mode(
                        ref.watch(dashboardProvider) == 1
                            ? context.colorScheme.primary
                            : AppColors.kDasboardInactiveIcon,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  BottomButton(
                    icon: SvgPicture.asset(
                      AppSvgs.kPostInactive,
                      colorFilter: ColorFilter.mode(
                        ref.watch(dashboardProvider) == 2
                            ? context.colorScheme.primary
                            : AppColors.kDasboardInactiveIcon,
                        BlendMode.srcIn,
                      ),
                    ),
                    onTap: () async {
                      context.push(CreatePostScreen.routeName);
                      // await Future.delayed(Duration(minutes: 1), () {});
                      ref.read(dashboardProvider.notifier).changeIndex(0);
                      // pageController.jumpToPage(
                      // ref.watch(dashboardProvider),
                      // duration: Duration(milliseconds: 500),
                      // curve: Curves.easeIn,
                      // );
                    },
                  ),
                  BottomButton(
                    icon: SvgPicture.asset(
                      AppSvgs.kMessage,
                      colorFilter: ColorFilter.mode(
                        ref.watch(dashboardProvider) == 3
                            ? context.colorScheme.primary
                            : AppColors.kDasboardInactiveIcon,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  AppCachedImage(
                    imageUrl:
                        ref.read(authProvider).userData?.profilePicture ??
                        'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
                    width: 50.sp,
                    height: 50.sp,
                    shape: BoxShape.circle,
                    fit: BoxFit.scaleDown,
                  ),
                  // .onTap(
                  //   onTap: () {
                  //     ref.read(dashboardProvider.notifier).changeIndex(4);
                  //     pageController.animateToPage(
                  //       ref.watch(dashboardProvider),
                  //       duration: Duration(milliseconds: 500),
                  //       curve: Curves.easeIn,
                  //     );
                  //     setState(() {});
                  //     Talker().info(
                  //       'Navigated to: ${ref.watch(dashboardProvider)}',
                  //     );
                  //   },
                  // ),
                ],
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   items: [
      //     BottomNavigationBarItem(icon: SvgPicture.asset(AppSvgs.kHomeActive)),
      //   ],
      // ),
    );
  }
}

final List<Widget> pages = [
  HomeScreen(),
  ExploreScreen(),
  Container(),
  ChatListScreen(),
  ProfileScreen(),
];
