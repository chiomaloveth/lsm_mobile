import 'package:dartz/dartz.dart';
import 'package:lsm_app/core/error/failure.dart';
import 'package:lsm_app/features/profile/models/follow_user.dart';
import 'package:lsm_app/features/profile/models/user_stats.dart';

abstract class ProfileRepository {
  Future<Either<Failure, UserStats>> getUserStats(String id);
  Future<Either<Failure, FollowResponse>> getFollowers(int limit, int page);

  Future<Either<Failure, FollowResponse>> getFollowing(int limit, int page);
}
