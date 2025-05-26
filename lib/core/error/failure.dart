import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';
part 'failure.g.dart';

/// Base class for all failures in the application
@freezed
class Failure with _$Failure {
  /// API related failures
  const factory Failure.api({
    required bool error,
    required String type,
    required String message,
  }) = ApiFailure;

  /// Network related failures
  const factory Failure.network({required String message}) = NetworkFailure;

  /// Cache related failures
  const factory Failure.cache({required String message}) = CacheFailure;

  /// Authentication related failures
  const factory Failure.auth({required String message}) = AuthFailure;

  /// Validation related failures
  const factory Failure.validation({required String message}) =
      ValidationFailure;

  /// Unknown failures
  const factory Failure.unknown({required String message}) = UnknownFailure;

  factory Failure.fromJson(Map<String, dynamic> json) =>
      _$FailureFromJson(json);
}

/// Extension to create Failure objects from different error types
extension FailureExtension on Failure {
  /// Creates an API failure from a JSON response
  static Failure fromApiError(Map<String, dynamic> json) {
    return Failure.api(
      error: json['error'] as bool,
      type: json['type'] as String,
      message: json['message'] as String,
    );
  }

  /// Creates a network failure
  static Failure networkError(String message) {
    return Failure.network(message: message);
  }

  /// Creates a cache failure
  static Failure cacheError(String message) {
    return Failure.cache(message: message);
  }

  /// Creates an authentication failure
  static Failure authError(String message) {
    return Failure.auth(message: message);
  }

  /// Creates a validation failure
  static Failure validationError(String message) {
    return Failure.validation(message: message);
  }

  /// Creates an unknown failure
  static Failure unknownError(String message) {
    return Failure.unknown(message: message);
  }
}
