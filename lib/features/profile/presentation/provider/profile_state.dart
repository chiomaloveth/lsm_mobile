import 'package:logger/logger.dart';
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
    bool clearUserStats = false,
    bool clearViewUserStats = false,
    bool clearFollowers = false,
    bool clearFollowing = false,
    bool clearOtherFollowing = false,
    bool clearOtherFollowers = false,
  }) {
    Logger().d("userStats: $userStats");
    Logger().d("viewUserStats: $viewUserStats");
    return ProfileState(
      userStats: clearUserStats ? null : (userStats ?? this.userStats),
      viewUserStats:
          clearViewUserStats ? null : (viewUserStats ?? this.viewUserStats),
      followers: clearFollowers ? null : (followers ?? this.followers),
      following: clearFollowing ? null : (following ?? this.following),
      otherFollowing:
          clearOtherFollowing ? null : (otherFollowing ?? this.otherFollowing),
      otherFollowers:
          clearOtherFollowers ? null : (otherFollowers ?? this.otherFollowers),
    );
  }
}
