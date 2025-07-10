// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:lsm_app/core/injection/injection.dart';
import 'package:lsm_app/core/local_repository/local_storage.dart';
import 'package:lsm_app/core/local_repository/storage_keys.dart';
import 'package:lsm_app/core/service/provider/upload_provider.dart';
import 'package:lsm_app/core/utils/custom_snack_bar.dart';
import 'package:lsm_app/features/auth/models/login_model.dart';
import 'package:lsm_app/features/auth/presentation/provider/auth_state.dart';
import 'package:lsm_app/features/auth/presentation/screens/forget_password/confirmation_code_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/forget_password/reset_password_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/login_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_name_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_password_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_second_screen.dart';
import 'package:lsm_app/features/auth/presentation/screens/register_username_screen.dart';
import 'package:lsm_app/features/auth/repository/auth_repository.dart';
import 'package:lsm_app/features/dashboard/presentation/screens/build_your_network_screen.dart';
import 'package:lsm_app/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:lsm_app/features/onboarding/presentation/splash_screen.dart';
import 'package:lsm_app/features/post/provider/post_provider.dart';
import 'package:lsm_app/features/post/provider/post_state.dart';
import 'package:logger/logger.dart';

final authProvider = StateNotifierProvider<AuthProvider, AuthState>(
  (ref) => sl<AuthProvider>(),
);

@injectable
class AuthProvider extends StateNotifier<AuthState> {
  AuthProvider(this._authRepository, this._localStorage) : super(AuthState());

  final AuthRepository _authRepository;
  final LocalStorage _localStorage;

  Timer? _resendTimer;
  int _remainingSeconds = 60;

  Future<void> registerUser(
    BuildContext context, {
    required String email,
    bool resend = false,
  }) async {
    // state = state.copyWith(loadingState: LoadingState.loading);

    EasyLoading.show(status: 'Loading...');
    Logger().d(email);
    final result = await _authRepository.registerUser(email: email);
    EasyLoading.dismiss();
    // state = state.copyWith(loadingState: LoadingState.loaded);

    result.fold(
      (failure) {
        state = state.copyWith(errorMessage: failure.message);
        showCustomSnackBar(
          context,
          message: failure.message,
          type: SnackBarType.error,
        );
      },
      (success) {
        _startResendTimer();
        if (resend) {
          showCustomSnackBar(context, message: 'Code resent successfully');
        } else {
          context.push(RegisterConfirmationScreen.routeName, extra: email);
        }
      },
    );
  }

  Future<void> verifyEmail(
    BuildContext context, {
    required String code,
    required String email,
  }) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _authRepository.verifyOtp(otp: code, email: email);
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        state = state.copyWith(errorMessage: failure.message);
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        context.push(RegisterNameScreen.routeName);
      },
    );
  }

  Future<void> updateUserDetails(
    BuildContext context, {
    required String firstName,
    required String lastName,
  }) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _authRepository.setUserDetails(
      firstName: firstName,
      lastName: lastName,
    );
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        state = state.copyWith(errorMessage: failure.message);
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        context.push(RegisterPasswordScreen.routeName);
      },
    );
  }

  Future<void> updatePassword(
    BuildContext context, {
    required String password,
  }) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _authRepository.updateUserPassword(
      password: password,
      confirmPassword: password,
    );
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        state = state.copyWith(errorMessage: failure.message);
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        context.push(RegisterUsernameScreen.routeName);
      },
    );
  }

  Future<void> updateUsername(
    BuildContext context, {
    required String username,
  }) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _authRepository.setUserName(username: username);
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        state = state.copyWith(errorMessage: failure.message);
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        state = state.copyWith(userData: success.data);
        context.push(BuildYourNetworkScreen.routeName);
      },
    );
  }

  Future<void> login(
    BuildContext context, {
    required String email,
    required String password,
  }) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _authRepository.login(
      email: email,
      password: password,
    );

    result.fold(
      (failure) {
        state = state.copyWith(errorMessage: failure.message);
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        Logger().w('Setting token: ${success.data.token}');
        _localStorage.setString(
          key: StorageKeys.authToken,
          value: success.data.token,
        );
        _localStorage.setObject(
          key: StorageKeys.userDetails,
          value: jsonEncode(success.data.data),
        );
        state = state.copyWith(
          userData: success.data.data,
          token: success.data.token,
        );
        context.push(DashboardScreen.routeName);
      },
    );

    EasyLoading.dismiss();
  }

  Future<void> forgotPassword(
    BuildContext context, {
    required String email,
    bool resend = false,
  }) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _authRepository.forgotPassword(email: email);
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        state = state.copyWith(errorMessage: failure.message);
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        _startResendTimer();
        if (resend) {
          showCustomSnackBar(
            context,
            message: 'Code resent successfully',
            type: SnackBarType.success,
          );
        } else {
          context.push(
            ForgotPasswordConfirmationScreen.routeName,
            extra: email,
          );
        }
      },
    );
  }

  Future<void> verifyForgotPasswordOtp(
    BuildContext context, {
    required String email,
    required String otp,
  }) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _authRepository.verifyForgotPasswordOtp(
      email: email,
      otp: otp,
    );
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        state = state.copyWith(errorMessage: failure.message);
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        context.push(ForgotPasswordResetPasswordScreen.routeName);
      },
    );
  }

  Future<void> resetPassword(
    BuildContext context, {
    required String password,
    required String confirmPassword,
  }) async {
    EasyLoading.show(status: 'Loading...');
    final result = await _authRepository.resetPassword(
      password: password,
      confirmPassword: confirmPassword,
    );
    EasyLoading.dismiss();

    result.fold(
      (failure) {
        state = state.copyWith(errorMessage: failure.message);
        showCustomSnackBar(context, message: failure.message);
      },
      (success) {
        context.push(LoginScreen.routeName);
      },
    );
  }

  Future<void> getUserData() async {
    try {
      final userData = await _localStorage.getObject(
        key: StorageKeys.userDetails,
      );
      final token = await _localStorage.getString(key: StorageKeys.authToken);
      if (userData == null && token == null) return;
      Logger().w('User data: ${userData.runtimeType}');
      state = state.copyWith(
        userData: UserData.fromJson(json.decode(userData)),
        token: token,
      );
      Logger().w('User data: $userData');
    } catch (e) {
      Logger().e(e.toString());
    }
  }

  Future<void> logout(BuildContext context, WidgetRef ref) async {
    ref.read(authProvider.notifier).state = AuthState();
    ref.read(postProvider.notifier).state = PostState();
    ref.read(uploadProvider.notifier).state = '';

    await _localStorage.remove(key: StorageKeys.authToken);
    await _localStorage.remove(key: StorageKeys.userDetails);
    await _localStorage.clear();
    await Future.delayed(Duration(seconds: 1));

    context.go(SplashScreen.routeName);
  }

  void _startResendTimer() {
    _remainingSeconds = 60;
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        _remainingSeconds--;
        final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
        final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
        state = state.copyWith(resendTime: '$minutes:$seconds');
      } else {
        _resendTimer?.cancel();
        state = state.copyWith(resendTime: '00:00');
      }
    });
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    super.dispose();
  }
}
