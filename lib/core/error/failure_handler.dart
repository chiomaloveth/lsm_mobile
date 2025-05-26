import 'package:dio/dio.dart';
import 'package:lsm_app/core/error/failure.dart';

class FailureHandler {
  /// Handles exceptions and converts them to appropriate [Failure] objects
  static Failure handleException(dynamic error) {
    if (error is DioException) {
      return _handleDioException(error);
    }

    if (error is FormatException) {
      return FailureExtension.validationError('Invalid data format');
    }

    if (error is TypeError) {
      return FailureExtension.validationError('Type mismatch error');
    }

    // Handle API error response
    if (error is Map<String, dynamic> && error.containsKey('error')) {
      return FailureExtension.fromApiError(error);
    }

    // Default case for unknown errors
    return FailureExtension.unknownError(error.toString());
  }

  /// Handles DioException and converts it to appropriate [Failure]
  static Failure _handleDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return FailureExtension.networkError('Connection timeout');

      case DioExceptionType.connectionError:
        return FailureExtension.networkError('No internet connection');

      case DioExceptionType.badResponse:
        return _handleDioResponse(error);

      case DioExceptionType.cancel:
        return FailureExtension.unknownError('Request cancelled');

      case DioExceptionType.unknown:
        return FailureExtension.unknownError('Unknown error occurred');

      case DioExceptionType.badCertificate:
        return FailureExtension.authError('Invalid certificate');
    }
  }

  /// Handles DioException response and converts it to appropriate [Failure]
  static Failure _handleDioResponse(DioException error) {
    final response = error.response;
    if (response == null) {
      return FailureExtension.unknownError('No response from server');
    }

    // Handle API error response
    if (response.data is Map<String, dynamic>) {
      final data = response.data as Map<String, dynamic>;
      if (data.containsKey('error')) {
        return FailureExtension.fromApiError(data);
      }
    }

    // Handle HTTP status codes
    switch (response.statusCode) {
      case 400:
        return FailureExtension.validationError('Bad request');
      case 401:
        return FailureExtension.authError('Unauthorized');
      case 403:
        return FailureExtension.authError('Forbidden');
      case 404:
        return FailureExtension.unknownError('Resource not found');
      case 500:
        return FailureExtension.unknownError('Internal server error');
      default:
        return FailureExtension.unknownError(
          'Error occurred with status code: ${response.statusCode}',
        );
    }
  }
}
