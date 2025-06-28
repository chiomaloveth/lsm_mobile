import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:lsm_app/core/error/failure.dart';
import 'package:lsm_app/core/error/failure_handler.dart';
import 'package:lsm_app/core/local_repository/local_storage.dart';
import 'package:lsm_app/core/local_repository/storage_keys.dart';
import 'package:lsm_app/features/auth/clients/auth_client.dart';
import 'package:lsm_app/features/auth/models/auth_model.dart';
import 'package:lsm_app/features/auth/models/login_model.dart';
import 'package:lsm_app/features/auth/repository/auth_repository.dart';
import 'package:talker/talker.dart';

@LazySingleton(as: AuthRepository)
class IAuthRepository implements AuthRepository {
  IAuthRepository(this._dio, this._localStorage) {
    // _dio.interceptors.add(
    //   LogInterceptor(logPrint: (object) => log(object.toString())),
    // );
    _client = AuthClient(_dio);
  }

  final Dio _dio;
  final LocalStorage _localStorage;
  late AuthClient _client;

  @override
  Future<Either<Failure, Unit>> registerUser({required String email}) async {
    try {
      final response = await _client.register({'email': email});
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            error: response.data['error'],
            type: response.data['type'],
            message: response.data['message'],
          ),
        );
      }
      Talker().info('User registered successfully', response);
      return const Right(unit);
    } catch (e, stackTrace) {
      Talker().error('Error registering user', e, stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, AuthModel>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final response = await _client.verifyOtp({'email': email, 'otp': otp});
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            error: response.data['error'],
            type: response.data['type'],
            message: response.data['message'],
          ),
        );
      }
      Talker().info('OTP verified successfully', response);
      final authModel = AuthModel.fromJson(response.data);
      if (authModel.token == null) {
        return Left(FailureExtension.unknownError('Token is empty'));
      }
      await _localStorage.setString(
        key: StorageKeys.authToken,
        value: authModel.token ?? '',
      );
      return Right(authModel);
    } catch (e, stackTrace) {
      Talker().error('Error verifying OTP', e, stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> setUserDetails({
    required String firstName,
    required String lastName,
  }) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);

      if (token == null) {
        return Left(FailureExtension.unknownError('Token is empty'));
      }
      final response = await _client.setUserDetails({
        'firstName': firstName,
        'lastName': lastName,
      });
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            error: response.data['error'],
            type: response.data['type'],
            message: response.data['message'],
          ),
        );
      }
      Talker().info('User details set successfully', response);
      return const Right(unit);
    } catch (e, stackTrace) {
      Talker().error('Error setting user details', e, stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, AuthModel>> setUserName({
    required String username,
  }) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);

      if (token == null) {
        return Left(FailureExtension.unknownError('Token is empty'));
      }
      final response = await _client.setUsername({'username': username.trim()});
      log(response.data.toString(), name: 'response');
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            error: response.data['error'],
            type: response.data['type'],
            message: response.data['message'],
          ),
        );
      }

      Talker().info('Username set successfully', response);
      final authModel = AuthModel.fromJson(response.data);
      return Right(authModel);
    } catch (e, stackTrace) {
      Talker().error('Error setting username', e, stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, LoginResponse>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.login({
        'email': email,
        'password': password,
      });
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            error: response.data['error'],
            type: response.data['type'],
            message: response.data['message'],
          ),
        );
      }
      Talker().info('Login successful', response);
      final loginResponse = LoginResponse.fromJson(response.data);
      return Right(loginResponse);
    } catch (e, stackTrace) {
      Talker().error('Error logging in', e, stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, AuthModel>> updateUserPassword({
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final token = await _localStorage.getString(key: StorageKeys.authToken);

      if (token == null) {
        return Left(FailureExtension.unknownError('Token is empty'));
      }

      final response = await _client.setPassword({
        'password': password,
        'confirmPassword': confirmPassword,
      });
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            error: response.data['error'],
            type: response.data['type'],
            message: response.data['message'],
          ),
        );
      }
      Talker().info('Password updated successfully', response);
      final authModel = AuthModel.fromJson(response.data);
      await _localStorage.setObject(
        key: StorageKeys.userDetails,
        value: authModel.data?.toJson() ?? '',
      );
      return Right(authModel);
    } catch (e, stackTrace) {
      Talker().error('Error updating password', e, stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> resetPassword({
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await _client.resetPassword({
        'password': password,
        'confirmPassword': confirmPassword,
      });
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            error: response.data['error'],
            type: response.data['type'],
            message: response.data['message'],
          ),
        );
      }
      Talker().info('Password reset successfully', response);
      return const Right(unit);
    } catch (e, stackTrace) {
      Talker().error('Error resetting password', e, stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> forgotPassword({required String email}) async {
    try {
      final response = await _client.forgotPassword({'email': email});
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            error: response.data['error'],
            type: response.data['type'],
            message: response.data['message'],
          ),
        );
      }
      Talker().info('Forgot password email sent successfully', response);
      return const Right(unit);
    } catch (e, stackTrace) {
      Talker().error('Error sending forgot password email', e, stackTrace);
      return FailureHandler.handleException(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> verifyForgotPasswordOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final response = await _client.verifyForgotPasswordOtp({
        'email': email,
        'otp': otp,
      });
      if (response.data['error'] == true) {
        return Left(
          Failure.api(
            error: response.data['error'],
            type: response.data['type'],
            message: response.data['message'],
          ),
        );
      }
      Talker().info('Forgot password OTP verified successfully', response);
      final token = response.data['data']['loginToken'];
      await _localStorage.setString(key: StorageKeys.authToken, value: token);
      return const Right(unit);
    } catch (e, stackTrace) {
      Talker().error('Error verifying forgot password OTP', e, stackTrace);
      return FailureHandler.handleException(e);
    }
  }
}
