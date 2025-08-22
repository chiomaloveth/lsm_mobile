// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:lsm_app/core/constants/svgs.dart';
import 'package:lsm_app/core/utils/extensions.dart';
import 'package:lsm_app/features/explore/model/explore_users.dart';
import 'package:lsm_app/features/explore/model/trending_categories.dart';
import 'package:lsm_app/features/explore/presentation/provider/explore_provider.dart';
import 'package:lsm_app/features/explore/presentation/screens/trending_posts_screen.dart';
import 'package:lsm_app/features/explore/presentation/screens/widgets/people_view.dart';
import 'package:lsm_app/features/profile/presentation/screens/counsellors_profile_screen.dart';
import 'package:lsm_app/features/profile/presentation/screens/therapist_profile_screen.dart';
import 'package:lsm_app/shared/styles/text_style.dart';
import 'package:lsm_app/shared/widgets/app_image.dart';
import 'package:lsm_app/shared/widgets/app_input_field.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  List<String> topList = ['Trending', 'People', 'Therapists', 'Counsellors'];

  ValueNotifier<String> selectedName = ValueNotifier('Trending');

  List<TrendingCategory> trendingList = [];
  List<ExploreUser> searchResult = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.read(exploreProvider.notifier).getTrendingCategories(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(exploreProvider, (previous, next) {
      if (next.exploreCategories.isNotEmpty) {
        setState(() {
          trendingList = next.exploreCategories;
        });
      }
    });
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leadingWidth: 0,
        title: TextHeader('Explore', fontWeight: FontWeight.w500),
      ),

      body: ValueListenableBuilder<String>(
        valueListenable: selectedName,
        builder: (context, value, _) {
          return Column(
            children: [
              Row(
                children: [
                  AppCachedImage(
                    imageUrl:
                        'https://images.pexels.com/photos/31517134/pexels-photo-31517134/free-photo-of-black-and-white-portrait-with-shadow-pattern.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load',
                    width: 40.sp,
                    height: 40.sp,
                    shape: BoxShape.circle,
                  ),
                  8.horizontalSpace,
                  Expanded(
                    child: AppField(
                      controller: TextEditingController(),
                      title: '',
                      prefixIcon: SvgPicture.asset(
                        AppSvgs.kSearchInactive,
                      ).padOnly(left: 8.w),
                      hintText: 'Search...',
                      showTitle: false,
                      onChanged: (searchQuery) {
                        final searchType =
                            selectedName.value == 'Therapists'
                                ? 'therapist'
                                : selectedName.value == 'Counsellors'
                                ? 'counsellor'
                                : 'users';
                        if (searchQuery.isEmpty) {
                          return;
                        }
                        if (searchQuery.length < 3) {
                          return;
                        }
                        ref
                            .read(exploreProvider.notifier)
                            .searchUsers(
                              context,
                              userRole: searchType,
                              query: searchQuery,
                            );
                      },
                      onTap: () async {
                        selectedName.value = topList[1];
                        await ref
                            .read(exploreProvider.notifier)
                            .getExploreUsers(context, "users");
                      },
                    ),
                  ),
                ],
              ).padSymmetric(horizontal: 12.sp),
              12.verticalSpace,
              SizedBox(
                height: 30.sp,
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: topList.length,
                  itemBuilder: (context, index) {
                    bool isSelected = selectedName.value == topList[index];
                    return Container(
                          // height: 30.sp,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color:
                                isSelected
                                    ? context.colorScheme.primary
                                    : context.colorScheme.onSecondary
                                        .withOpacity(0.05),
                          ),
                          child: TextRegular(
                            topList[index],
                            fontWeight: FontWeight.w500,
                            textAlign: TextAlign.center,
                            color:
                                isSelected
                                    ? context.colorScheme.surface
                                    : context.colorScheme.onSecondary,
                          ).padSymmetric(horizontal: 16.sp),
                        )
                        .onTap(
                          onTap: () async {
                            selectedName.value = topList[index];
                            Logger().d(
                              "selectedName.value: ${selectedName.value}",
                            );
                            if (selectedName.value.contains('Trending')) {
                              return;
                            }
                            await ref
                                .read(exploreProvider.notifier)
                                .getExploreUsers(
                                  context,
                                  selectedName.value == 'Therapists'
                                      ? 'therapist'
                                      : selectedName.value == 'Counsellors'
                                      ? 'counsellor'
                                      : 'users',
                                );
                          },
                        )
                        .padOnly(right: 12.w);
                  },
                ),
              ).padSymmetric(horizontal: 12.sp),
              8.verticalSpace,
              Divider(
                height: 1,
                color: context.colorScheme.onSecondary.withOpacity(0.05),
              ),
              if (selectedName.value == 'Trending')
                TrendingView(trendingList: trendingList)
              else if (selectedName.value == 'People')
                PeopleView(
                  isTherapist: false,
                  isCounsellor: false,
                  // onTap: () {
                  //   context.push(OthersProfileScreen.routeName, extra: );
                  // },
                )
              else if (selectedName.value == 'Therapists')
                PeopleView(
                  isTherapist: true,
                  onTap: () {
                    context.push(TherapistProfileScreen.routeName);
                  },
                )
              else if (selectedName.value == 'Counsellors')
                PeopleView(
                  isCounsellor: true,
                  onTap: () {
                    context.push(CounsellorsProfileScreen.routeName);
                  },
                ),
            ],
          );
        },
      ),
    );
  }
}

class TrendingView extends StatelessWidget {
  const TrendingView({super.key, required this.trendingList});

  final List<TrendingCategory> trendingList;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: trendingList.length,
        itemBuilder: (context, index) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextRegular(
                    "#${capitalizeFirstLetter(trendingList[index].title)}",
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                  TextRegular(
                    '${trendingList[index].postCount} posts',
                    color: context.colorScheme.onSecondary.withOpacity(0.5),
                  ),
                ],
              ).padSymmetric(horizontal: 12.sp, vertical: 12.sp),
              Divider(
                height: 1,
                color: context.colorScheme.onSecondary.withOpacity(0.05),
              ),
            ],
          ).onTap(
            onTap: () {
              context.push(
                TrendingPostsScreen.routeName,
                extra: TrendingPostScreenModel(
                  title: capitalizeFirstLetter(trendingList[index].title),
                  numberOfPosts: trendingList[index].postCount.toString(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

String capitalizeFirstLetter(String text) {
  return text
      .split(' ')
      .map((e) => e.isNotEmpty ? e[0].toUpperCase() + e.substring(1) : '')
      .join(' ');
}
