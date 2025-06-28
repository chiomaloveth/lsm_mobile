import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:injectable/injectable.dart';
import 'package:lsm_app/core/injection/injection.dart';
import 'package:lsm_app/core/utils/custom_snack_bar.dart';
import 'package:lsm_app/features/profile/presentation/provider/profile_state.dart';
import 'package:lsm_app/features/profile/repository/profile_repository.dart';

final profileProvider = StateNotifierProvider<ProfileProvider, ProfileState>(
  (ref) => sl<ProfileProvider>(),
);

@injectable
class ProfileProvider extends StateNotifier<ProfileState> {
  ProfileProvider({required this.profileRepository}) : super(ProfileState());

  final ProfileRepository profileRepository;

  Future<void> getUserStats(
    BuildContext context, {
    required String id,
    required bool isCurrentUser,
  }) async {
    final result = await profileRepository.getUserStats(id);
    result.fold(
      (failure) {
        if (context.mounted) {
          showCustomSnackBar(context, message: failure.message);
        }
      },
      (userStats) {
        if (isCurrentUser) {
          state = state.copyWith(userStats: userStats);
        } else {
          state = state.copyWith(viewUserStats: userStats);
        }
      },
    );
  }

  Future<void> getFollowers(
    BuildContext context, {
    required int limit,
    required int page,
  }) async {
    EasyLoading.show(status: 'Loading...');

    final result = await profileRepository.getFollowers(limit, page);
    EasyLoading.dismiss();
    result.fold((failure) {
      if (context.mounted) {
        showCustomSnackBar(context, message: failure.message);
      }
    }, (followers) => state = state.copyWith(followers: followers));
  }

  Future<void> getFollowing(
    BuildContext context, {
    required int limit,
    required int page,
  }) async {
    EasyLoading.show(status: 'Loading...');

    final result = await profileRepository.getFollowing(limit, page);
    EasyLoading.dismiss();
    result.fold((failure) {
      if (context.mounted) {
        showCustomSnackBar(context, message: failure.message);
      }
    }, (following) => state = state.copyWith(following: following));
  }
}
