import 'package:lsm_app/features/profile/models/follow_user.dart';
import 'package:lsm_app/features/profile/models/user_stats.dart';

class ProfileState {
  final UserStats? userStats;
  final UserStats? viewUserStats;
  final FollowResponse? followers;
  final FollowResponse? following;

  ProfileState({
    this.userStats,
    this.viewUserStats,
    this.followers,
    this.following,
  });

  ProfileState copyWith({
    UserStats? userStats,
    UserStats? viewUserStats,
    FollowResponse? followers,
    FollowResponse? following,
  }) {
    return ProfileState(
      userStats: userStats ?? this.userStats,
      viewUserStats: viewUserStats ?? this.viewUserStats,
      followers: followers ?? this.followers,
      following: following ?? this.following,
    );
  }
}
