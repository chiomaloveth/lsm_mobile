import 'package:lsm_app/features/profile/models/follow_user.dart';
import 'package:lsm_app/features/profile/models/followers.dart';
import 'package:lsm_app/features/profile/models/user_stats.dart';

class ProfileState {
  final UserStats? userStats;
  final UserStats? viewUserStats;
  final FollowersResponse? followers;
  final FollowResponse? following;
  final List<FollowUser>? otherFollowing;
  final List<FollowUser>? otherFollowers;

  ProfileState({
    this.userStats,
    this.viewUserStats,
    this.followers,
    this.following,
    this.otherFollowing,
    this.otherFollowers,
  });

  ProfileState copyWith({
    UserStats? userStats,
    UserStats? viewUserStats,
    FollowersResponse? followers,
    FollowResponse? following,
    List<FollowUser>? otherFollowing,
    List<FollowUser>? otherFollowers,
  }) {
    return ProfileState(
      userStats: userStats ?? this.userStats,
      viewUserStats: viewUserStats ?? this.viewUserStats,
      followers: followers ?? this.followers,
      following: following ?? this.following,
      otherFollowing: otherFollowing ?? this.otherFollowing,
      otherFollowers: otherFollowers ?? this.otherFollowers,
    );
  }
}
