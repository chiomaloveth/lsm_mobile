import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:lsm_app/core/error/failure.dart';
import 'package:lsm_app/core/error/failure_handler.dart';
import 'package:lsm_app/core/local_repository/local_storage.dart';
import 'package:lsm_app/core/local_repository/storage_keys.dart';
import 'package:lsm_app/features/profile/client/profile_client.dart';
import 'package:lsm_app/features/profile/models/follow_user.dart';
import 'package:lsm_app/features/profile/models/followers.dart';
import 'package:lsm_app/features/profile/models/user_stats.dart';
import 'package:lsm_app/features/profile/repository/profile_repository.dart';
import 'package:logger/logger.dart';

@LazySingleton(as: ProfileRepository)
class IProfileRepository implements ProfileRepository {
  IProfileRepository({required this.localStorage, required this.dio}) {
    // dio.interceptors.add(
    // LogInterceptor(
    //   logPrint: (message) {
    //     log(message.toString());
    //   },
    // ),
    // );
    profileClient = ProfileClient(dio);
  }

  late final ProfileClient profileClient;
  final LocalStorage localStorage;
  final Dio dio;

  @override
  Future<Either<Failure, UserStats>> getUserStats(String id) async {
    try {
      final token = await localStorage.getString(key: StorageKeys.authToken);
      if (token == null) {
        return Left(Failure.unknown(message: 'Token is null'));
      }
      final response = await profileClient.getUserStats(id: id);
      log(response.data.toString());
      if (response.data['error'] == false) {
        return Right(UserStats.fromJson(response.data));
      }
      return Left(
        Failure.api(
          message: response.data['message'],
          error: response.data['error'],
          type: response.data['error'],
        ),
      );
    } catch (e, stackTrace) {
      Logger().e('Error getting user stats, $e', stackTrace: stackTrace);
      return Left(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, FollowersResponse>> getFollowers(
    int limit,
    int page,
  ) async {
    try {
      final response = await profileClient.getFollowers(
        limit: limit,
        page: page,
      );
      if (response.data['error'] == false) {
        return Right(FollowersResponse.fromJson(response.data));
      }
      return Left(
        Failure.api(
          message: response.data['message'],
          error: response.data['error'],
          type: response.data['error'],
        ),
      );
    } catch (e, stackTrace) {
      Logger().e('Error getting followers, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, FollowResponse>> getFollowing(
    int limit,
    int page,
  ) async {
    try {
      final response = await profileClient.getFollowing(
        limit: limit,
        page: page,
      );
      if (response.data['error'] == false) {
        return Right(FollowResponse.fromJson(response.data));
      }
      return Left(
        Failure.api(
          message: response.data['message'],
          error: response.data['error'],
          type: response.data['error'],
        ),
      );
    } catch (e, stackTrace) {
      Logger().e('Error getting following, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> updateProfilePicture(String imageUrl) async {
    try {
      final response = await profileClient.updateProfilePicture(
        body: {'image': imageUrl},
      );
      if (response.data['error'] == false) {
        return const Right(unit);
      }
      return Left(
        Failure.api(
          message: response.data['message'],
          error: response.data['error'],
          type: response.data['error'],
        ),
      );
    } catch (e, stackTrace) {
      Logger().e('Error updating profile picture, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, List<FollowUser>>> getOtherFollowing(
    int limit,
    int page,
    String userId,
  ) async {
    try {
      final response = await profileClient.getOtherFollowing(
        limit: limit,
        page: page,
        userId: userId,
      );
      final data = response.data["data"]["data"] as List;
      final formattedData =
          data
              .map((e) => FollowUser.fromJson(e as Map<String, dynamic>))
              .toList();
      return Right(formattedData);
    } catch (e, stackTrace) {
      if (e is DioException) {
        return Left(
          Failure.api(
            message: e.response?.data['message'],
            error: e.response?.data['error'],
            type: e.response?.data['error'],
          ),
        );
      }
      Logger().e('Error getting other following, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, List<FollowUser>>> getOtherFollowers(
    int limit,
    int page,
    String userId,
  ) async {
    try {
      final response = await profileClient.getOtherFollowers(
        limit: limit,
        page: page,
        userId: userId,
      );
      final data = response.data;
      final followingList = data["data"]["data"] as List;
      final formattedData =
          followingList
              .map((e) => FollowUser.fromJson(e as Map<String, dynamic>))
              .toList();
      return Right(formattedData);
    } catch (e, stackTrace) {
      if (e is DioException) {
        return Left(
          Failure.api(
            message: e.response?.data['message'],
            error: e.response?.data['error'],
            type: e.response?.data['error'],
          ),
        );
      }
      Logger().e('Error getting other followers, $e', stackTrace: stackTrace);
      return FailureHandler.handleException(e);
    }
  }
}
