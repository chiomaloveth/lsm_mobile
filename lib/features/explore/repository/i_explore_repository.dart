import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:lsm_app/core/error/failure.dart';
import 'package:lsm_app/core/error/failure_handler.dart';
import 'package:lsm_app/features/explore/client/explore_client.dart';
import 'package:lsm_app/features/explore/model/explore_users.dart';
import 'package:lsm_app/features/explore/model/trending_categories.dart';
import 'package:lsm_app/features/explore/repository/explore_repository.dart';

@LazySingleton(as: ExploreRepository)
class IExploreRepository extends ExploreRepository {
  IExploreRepository(this.dio) {
    _client = ExploreClient(dio);
  }

  final Dio dio;
  late final ExploreClient _client;

  @override
  Future<Either<Failure, TrendingCategoriesResponse>> getTrendingCategories({
    required int limit,
    required int page,
  }) async {
    try {
      final response = await _client.getTrendingCategories(limit, page);
      return Right(TrendingCategoriesResponse.fromJson(response.data));
    } catch (e, stackTrace) {
      Logger().e(e, stackTrace: stackTrace);

      if (e is DioException) {
        return Left(
          Failure.api(
            error: e.response?.data['error'],
            type: e.response?.data['type'],
            message: e.response?.data['message'],
          ),
        );
      }
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, ExploreUsersResponse>> getExploreUsers({
    required String userRole,
  }) async {
    try {
      final response = await _client.getExploreUsers(userRole);
      return Right(ExploreUsersResponse.fromJson(response.data));
    } catch (e, stackTrace) {
      Logger().e(e, stackTrace: stackTrace);

      if (e is DioException) {
        return Left(
          Failure.api(
            error: e.response?.data['error'],
            type: e.response?.data['type'],
            message: e.response?.data['message'],
          ),
        );
      }
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, ExploreUsersResponse>> searchUsers({
    required String userRole,
    required String searchQuery,
  }) async {
    try {
      final response = await _client.searchUsers(userRole, searchQuery);
      return Right(ExploreUsersResponse.fromJson(response.data));
    } catch (e, stackTrace) {
      Logger().e(e, stackTrace: stackTrace);

      if (e is DioException) {
        return Left(
          Failure.api(
            error: e.response?.data['error'],
            type: e.response?.data['type'],
            message: e.response?.data['message'],
          ),
        );
      }
      return FailureHandler.handleException(e);
    }
  }
}
