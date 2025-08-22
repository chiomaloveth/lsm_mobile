import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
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
    state = state.copyWith(clearViewUserStats: true);
    Logger().d("state.viewUserStats: ${state.viewUserStats}");
    Logger().d("state.userStats: ${state.userStats}");

    // if (isCurrentUser) {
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
    // }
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

  Future<void> updateProfilePicture(
    BuildContext context,
    String imageUrl,
  ) async {
    final result = await profileRepository.updateProfilePicture(imageUrl);
    result.fold(
      (failure) {
        if (context.mounted) {
          showCustomSnackBar(context, message: failure.message);
        }
      },
      (updatedUser) {
        if (context.mounted) {
          showCustomSnackBar(
            context,
            message: 'Profile picture updated successfully',
          );
        }
      },
    );
  }

  Future<void> getOtherFollowing(
    BuildContext context, {
    required int limit,
    required int page,
    required String userId,
  }) async {
    final result = await profileRepository.getOtherFollowing(
      limit,
      page,
      userId,
    );
    result.fold((failure) {
      if (context.mounted) {
        showCustomSnackBar(context, message: failure.message);
      }
    }, (following) => state = state.copyWith(otherFollowing: following));
  }

  Future<void> getOtherFollowers(
    BuildContext context, {
    required int limit,
    required int page,
    required String userId,
  }) async {
    final result = await profileRepository.getOtherFollowers(
      limit,
      page,
      userId,
    );

    result.fold((failure) {
      if (context.mounted) {
        showCustomSnackBar(context, message: failure.message);
      }
    }, (followers) => state = state.copyWith(otherFollowers: followers));
  }
}
