import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_client.g.dart';

/// A REST client for handling authentication-related API requests.
/// This client provides methods for user registration, OTP verification, and login.
@RestApi()
abstract class AuthClient {
  /// Creates a new instance of [AuthClient].
  ///
  /// [dio] is the Dio instance used for making HTTP requests.
  /// [baseUrl] is an optional base URL for the API endpoints.
  factory AuthClient(Dio dio, {String? baseUrl}) = _AuthClient;

  /// Registers a new user with the provided email.
  ///
  /// [body] should contain the user's email address.
  /// Returns a [Future] with [HttpResponse] containing void.
  @POST("/auth/register")
  Future<HttpResponse<void>> register(
    @Body() Map<String, dynamic> body, //user email
  );

  /// Verifies the OTP (One-Time Password) sent to the user's email.
  ///
  /// [body] should contain the user's email and the OTP code.
  /// Returns a [Future] with [HttpResponse] containing void.
  @POST("/auth/verify-otp")
  Future<HttpResponse<void>> verifyOtp(
    @Body() Map<String, dynamic> body, //user email, otp
  );

  /// Sets the user's details after successful OTP verification.
  ///
  /// [body] should contain the user's first name and last name.
  /// Returns a [Future] with [HttpResponse] containing void.
  @PUT("/auth/set-user-details")
  Future<HttpResponse<void>> setUserDetails(
    @Body() Map<String, dynamic> body, //first name, last name,
  );

  /// Sets the user's password after successful OTP verification.
  ///
  /// [body] should contain the user's password and confirm password.
  /// Returns a [Future] with [HttpResponse] containing void.
  @PUT("/auth/set-password")
  Future<HttpResponse<void>> setPassword(
    @Body() Map<String, dynamic> body, //password, confirm password
  );

  /// Sets the user's username after successful OTP verification.
  ///
  /// [body] should contain the user's username.
  /// Returns a [Future] with [HttpResponse] containing void.
  @PUT("/auth/set-username")
  Future<HttpResponse<void>> setUsername(
    @Body() Map<String, dynamic> body, //username
  );

  /// Authenticates a user with their email and password.
  ///
  /// [body] should contain the user's email and password.
  /// Returns a [Future] with [HttpResponse] containing void.
  @POST("/auth/login")
  Future<HttpResponse<void>> login(
    @Body() Map<String, dynamic> body, //user email, password
  );

  /// Sends a request to reset the user's password.
  ///
  /// [body] should contain the user's email address.
  /// Returns a [Future] with [HttpResponse] containing void.
  @POST("/auth/forgot-password")
  Future<HttpResponse<void>> forgotPassword(
    @Body() Map<String, dynamic> body, //user email
  );

  /// Verifies the OTP (One-Time Password) sent to the user's email for password reset.
  ///
  /// [body] should contain the user's email and the OTP code.
  /// Returns a [Future] with [HttpResponse] containing void.
  @POST("/auth/verify-forgot-password-otp")
  Future<HttpResponse<void>> verifyForgotPasswordOtp(
    @Body() Map<String, dynamic> body, //user email, otp
  );

  /// Resets the user's password after successful OTP verification.
  ///
  /// [body] should contain the user's new password and confirm password.
  /// Returns a [Future] with [HttpResponse] containing void.
  @POST("/auth/reset-password")
  Future<HttpResponse<void>> resetPassword(
    @Body() Map<String, dynamic> body, //password, confirm password
  );
}
