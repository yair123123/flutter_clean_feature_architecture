import 'package:dio/dio.dart';

import '../error/failure.dart';

Failure mapDioException(DioException exception) {
  switch (exception.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return const NetworkFailure('Request timed out');
    case DioExceptionType.badResponse:
      return NetworkFailure(
        'Received invalid status code: ${exception.response?.statusCode}',
      );
    case DioExceptionType.cancel:
      return const NetworkFailure('Request was cancelled');
    case DioExceptionType.connectionError:
      return const NetworkFailure('No internet connection');
    case DioExceptionType.badCertificate:
    case DioExceptionType.unknown:
      return NetworkFailure(exception.message ?? 'Unknown network error');
  }
}
