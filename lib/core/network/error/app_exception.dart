import 'package:dio/dio.dart';

import '../../localization/l10n.dart';

/// كلاس الاستثناءات الخاص بالتطبيق - يوفر تحويلاً مباشراً من أخطاء Dio إلى استثناءات مفهومة
abstract class AppException implements Exception {
  final String message;
  final int? statusCode;

  AppException({required this.message, this.statusCode});

  @override
  String toString() => 'AppException(message: $message, statusCode: $statusCode)';
}

class ServerException extends AppException {
  ServerException({required super.message, super.statusCode});
}

class BadRequestException extends AppException {
  BadRequestException({required super.message, super.statusCode = 400});
}

class UnauthorizedException extends AppException {
  UnauthorizedException({String? message, super.statusCode = 401})
      : super(message: message ?? L10n.sessionExpired);
}

class ForbiddenException extends AppException {
  ForbiddenException({String? message, super.statusCode = 403})
      : super(message: message ?? L10n.forbiddenAccess);
}

class NotFoundException extends AppException {
  NotFoundException({String? message, super.statusCode = 404})
      : super(message: message ?? L10n.resourceNotFound);
}

class ValidationException extends AppException {
  ValidationException({required super.message, super.statusCode = 422});
}

class InternalServerException extends AppException {
  InternalServerException({String? message, super.statusCode = 500})
      : super(message: message ?? L10n.internalServerError);
}

class NoInternetException extends AppException {
  NoInternetException({String? message, super.statusCode = 0})
      : super(message: message ?? L10n.noInternetCheckNetwork);
}

class TimeoutException extends AppException {
  TimeoutException({String? message, super.statusCode = 408})
      : super(message: message ?? L10n.connectionTimeout);
}

class CacheException extends AppException {
  CacheException({required super.message});
}

/// مساعد تحويل أخطاء Dio إلى استثناءات مخصصة (DioException mapper)
AppException handleDioError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return TimeoutException();
    case DioExceptionType.badResponse:
      final statusCode = error.response?.statusCode;
      final apiMessage = error.response?.data?['message'] as String?;
      final message = (apiMessage != null && apiMessage.isNotEmpty)
          ? apiMessage
          : L10n.unexpectedServerError;

      switch (statusCode) {
        case 400:
          return BadRequestException(message: message);
        case 401:
          return UnauthorizedException(message: apiMessage);
        case 403:
          return ForbiddenException(message: apiMessage);
        case 404:
          return NotFoundException(message: apiMessage);
        case 422:
          return ValidationException(message: message);
        case 500:
        case 502:
        case 503:
        case 504:
          return InternalServerException(message: apiMessage);
        default:
          return ServerException(message: message, statusCode: statusCode);
      }
    case DioExceptionType.connectionError:
      return NoInternetException();
    case DioExceptionType.cancel:
      return ServerException(message: L10n.requestCancelled);
    case DioExceptionType.unknown:
    default:
      if (error.error != null && error.error.toString().contains('SocketException')) {
        return NoInternetException();
      }
      return ServerException(
        message: error.response?.data?['message'] as String? ?? L10n.unknownError,
        statusCode: error.response?.statusCode,
      );
  }
}
