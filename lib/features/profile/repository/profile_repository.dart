import 'package:dartz/dartz.dart';
import 'package:lsm_app/core/error/failure.dart';
import 'package:lsm_app/features/profile/models/follow_user.dart';
import 'package:lsm_app/features/profile/models/followers.dart';
import 'package:lsm_app/features/profile/models/user_stats.dart';

abstract class ProfileRepository {
  Future<Either<Failure, UserStats>> getUserStats(String id);
  Future<Either<Failure, FollowersResponse>> getFollowers(int limit, int page);

  Future<Either<Failure, FollowResponse>> getFollowing(int limit, int page);
  Future<Either<Failure, Unit>> updateProfilePicture(String imageUrl);
  Future<Either<Failure, List<FollowUser>>> getOtherFollowing(
    int limit,
    int page,
    String userId,
  );

  Future<Either<Failure, List<FollowUser>>> getOtherFollowers(
    int limit,
    int page,
    String userId,
  );
}
