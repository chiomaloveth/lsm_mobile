import 'package:dartz/dartz.dart';
import 'package:lsm_app/core/error/failure.dart';
import 'package:lsm_app/features/explore/model/explore_users.dart';
import 'package:lsm_app/features/explore/model/trending_categories.dart';

abstract class ExploreRepository {
  Future<Either<Failure, TrendingCategoriesResponse>> getTrendingCategories({
    required int limit,
    required int page,
  });

  Future<Either<Failure, ExploreUsersResponse>> getExploreUsers({
    required String userRole,
  });

  Future<Either<Failure, ExploreUsersResponse>> searchUsers({
    required String searchQuery,
    required String userRole,
  });
}
