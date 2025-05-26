import 'package:dartz/dartz.dart';
import 'package:lsm_app/core/error/failure.dart';

/// Repository interface for handling authentication-related operations.
/// Provides methods for user registration, verification, and password management.
abstract class AuthRepository {
  /// Registers a new user with the provided email address.
  ///
  /// Returns [Either] with success or failure.
  /// [email] is the user's email address for registration.
  Future<Either<Failure, void>> registerUser({required String email});

  /// Verifies the OTP (One-Time Password) sent to user's email.
  ///
  /// [email] is the user's email address.
  /// [otp] is the verification code sent to the email.
  Future<void> verifyOtp({required String email, required String otp});

  /// Updates the username for the current user.
  ///
  /// [username] is the new username to set.
  Future<void> updateUserName({required String username});

  /// Updates the password for the current user.
  ///
  /// [password] is the new password.
  /// [confirmPassword] must match the password for verification.
  Future<void> updateUserPassword({
    required String password,
    required String confirmPassword,
  });

  /// Initiates the forgot password flow by sending reset email.
  ///
  /// [email] is the user's registered email address.
  Future<void> forgotPassword({required String email});

  /// Verifies the OTP sent during forgot password flow.
  ///
  /// [email] is the user's email address.
  /// [otp] is the verification code sent to the email.
  Future<void> verifyForgotPasswordOtp({
    required String email,
    required String otp,
  });

  /// Resets the user's password after successful OTP verification.
  ///
  /// [password] is the new password to set.
  /// [confirmPassword] must match the password for verification.
  Future<void> resetPassword({
    required String password,
    required String confirmPassword,
  });
}
