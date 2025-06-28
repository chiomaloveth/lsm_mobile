import 'package:dartz/dartz.dart';
import 'package:lsm_app/core/error/failure.dart';
import 'package:lsm_app/features/auth/models/auth_model.dart';
import 'package:lsm_app/features/auth/models/login_model.dart';

/// Repository interface for handling authentication-related operations.
/// Provides methods for user registration, verification, and password management.
abstract class AuthRepository {
  /// Registers a new user with the provided email address.
  ///
  /// Returns [Either] with success or failure.
  /// [email] is the user's email address for registration.
  Future<Either<Failure, Unit>> registerUser({required String email});

  /// Verifies the OTP (One-Time Password) sent to user's email.
  ///
  /// [email] is the user's email address.
  /// [otp] is the verification code sent to the email.
  Future<Either<Failure, AuthModel>> verifyOtp({
    required String email,
    required String otp,
  });

  /// Sets the user's details after successful OTP verification.
  ///
  /// [firstName] is the user's first name.
  /// [lastName] is the user's last name.
  Future<Either<Failure, Unit>> setUserDetails({
    required String firstName,
    required String lastName,
  });

  /// Sets the user's username after successful OTP verification.
  ///
  /// [username] is the user's username.
  Future<Either<Failure, AuthModel>> setUserName({required String username});

  /// Updates the password for the current user.
  ///
  /// [password] is the new password.
  /// [confirmPassword] must match the password for verification.
  Future<Either<Failure, AuthModel>> updateUserPassword({
    required String password,
    required String confirmPassword,
  });

  /// Initiates the forgot password flow by sending reset email.
  ///
  /// [email] is the user's registered email address.
  Future<Either<Failure, Unit>> forgotPassword({required String email});

  /// Verifies the OTP sent during forgot password flow.
  ///
  /// [email] is the user's email address.
  /// [otp] is the verification code sent to the email.
  Future<Either<Failure, Unit>> verifyForgotPasswordOtp({
    required String email,
    required String otp,
  });

  /// Resets the user's password after successful OTP verification.
  ///
  /// [password] is the new password to set.
  /// [confirmPassword] must match the password for verification.
  Future<Either<Failure, Unit>> resetPassword({
    required String password,
    required String confirmPassword,
  });

  /// Logs in a user with their email and password.
  ///
  /// [email] is the user's registered email address.
  /// [password] is the user's password.
  /// Returns [LoginResponse] on successful login.
  Future<Either<Failure, LoginResponse>> login({
    required String email,
    required String password,
  });
}
