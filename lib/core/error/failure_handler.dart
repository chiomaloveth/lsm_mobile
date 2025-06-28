import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:lsm_app/core/error/failure.dart';

class FailureHandler {
  /// Handles exceptions and converts them to appropriate [Failure] objects
  static Either<Failure, T> handleException<T>(dynamic e) {
    if (e is DioException) {
      return Left(_handleDioException(e));
    }

    if (e is FormatException) {
      return Left(FailureExtension.validationError('Invalid data format'));
    }

    if (e is TypeError) {
      return Left(FailureExtension.validationError('Type mismatch error'));
    }

    // Handle API error response
    if (e is Map<String, dynamic> && e.containsKey('error')) {
      return Left(FailureExtension.fromApiError(e));
    }

    // Default case for unknown errors
    return Left(FailureExtension.unknownError(e.toString()));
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
