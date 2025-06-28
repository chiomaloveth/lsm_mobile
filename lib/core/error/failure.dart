import 'package:json_annotation/json_annotation.dart';

part 'failure.g.dart';

@JsonSerializable()
class Failure {
  final bool error;
  final String type;
  final String message;

  const Failure({
    required this.error,
    required this.type,
    required this.message,
  });

  factory Failure.api({
    required bool error,
    required String type,
    required String message,
  }) {
    return Failure(error: error, type: type, message: message);
  }

  factory Failure.network({required String message}) {
    return Failure(error: true, type: 'NetworkError', message: message);
  }

  factory Failure.cache({required String message}) {
    return Failure(error: true, type: 'CacheError', message: message);
  }

  factory Failure.auth({required String message}) {
    return Failure(error: true, type: 'AuthError', message: message);
  }

  factory Failure.validation({required String message}) {
    return Failure(error: true, type: 'ValidationError', message: message);
  }

  factory Failure.unknown({required String message}) {
    return Failure(error: true, type: 'UnknownError', message: message);
  }

  factory Failure.fromJson(Map<String, dynamic> json) =>
      _$FailureFromJson(json);

  Map<String, dynamic> toJson() => _$FailureToJson(this);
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
