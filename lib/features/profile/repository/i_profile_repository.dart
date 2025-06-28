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
import 'package:lsm_app/features/profile/models/user_stats.dart';
import 'package:lsm_app/features/profile/repository/profile_repository.dart';
import 'package:talker/talker.dart';

@LazySingleton(as: ProfileRepository)
class IProfileRepository implements ProfileRepository {
  IProfileRepository({required this.localStorage, required this.dio}) {
    dio.interceptors.add(
      // InterceptorsWrapper(
      //   onRequest: (options, handler) {
      //     options.headers['Authorization'] = 'Bearer $token';
      //     return handler.next(options);
      //   },
      // ),
      LogInterceptor(
        logPrint: (message) {
          log(message.toString());
        },
      ),
    );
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
      Talker().error(e.toString(), stackTrace);
      return Left(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, FollowResponse>> getFollowers(
    int limit,
    int page,
  ) async {
    try {
      final response = await profileClient.getFollowers(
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
      Talker().error('Error getting followers', e, stackTrace);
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
      Talker().error('Error getting following', e, stackTrace);
      return FailureHandler.handleException(e);
    }
  }
}
