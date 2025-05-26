import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:lsm_app/features/auth/clients/auth_client.dart';
import 'package:lsm_app/features/auth/repository/auth_repository.dart';
import 'package:talker/talker.dart';

@LazySingleton(as: AuthRepository)
class IAuthRepository implements AuthRepository {
  IAuthRepository(this._dio) {
    _dio.interceptors.add(
      LogInterceptor(logPrint: (object) => Talker().info(object)),
    );
    _client = AuthClient(_dio);
  }

  final Dio _dio;
  late AuthClient _client;

  @override
  Future<Either<void, void>> registerUser() {
    // TODO: implement registerUser
    throw UnimplementedError();
  }

  @override
  Future<void> updateUserName() {
    // TODO: implement updateUserName
    throw UnimplementedError();
  }

  @override
  Future<void> verifyOtp() {
    // TODO: implement verifyOtp
    throw UnimplementedError();
  }
}
