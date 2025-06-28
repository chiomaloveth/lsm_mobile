import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:lsm_app/core/local_repository/storage_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lsm_app/core/utils/routers.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_provider.dart';
import 'package:lsm_app/features/onboarding/presentation/splash_screen.dart';

@module
abstract class RegisterModule {
  @preResolve
  Future<String> get token async {
    return await secureStorage.read(key: StorageKeys.authToken) ?? "";
  }

  @lazySingleton
  Dio get dio {
    final dio = Dio(
      BaseOptions(baseUrl: 'https://lsm-api-p7hg.onrender.com/api/v1/'),
    );
    dio
      ..interceptors.add(
        RetryInterceptor(
          dio: Dio(
            BaseOptions(baseUrl: 'https://lsm-api-p7hg.onrender.com/api/v1/'),
          ),
          logPrint: (value) {
            if (kDebugMode) {
              debugPrint(value.toString());
            }
          },
          retries: 3,
          retryDelays: const [
            Duration(seconds: 1),
            Duration(seconds: 2),
            Duration(seconds: 3),
          ],
        ),
      )
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) async {
            final token = await secureStorage.read(key: StorageKeys.authToken);
            log('token: $token');
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
            return handler.next(options);
          },
        ),
      )
      ..interceptors.add(
        LogInterceptor(
          logPrint: (object) => log(object.toString(), name: "Dio Logs"),
          request: true,
          requestHeader: true,
          requestBody: true,
          responseHeader: true,
          responseBody: true,
        ),
      );
    return dio;
  }

  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();
}
