import 'package:flutter/foundation.dart';

import '../../localization/l10n.dart';
import 'app_exception.dart';

/// كلاس الإخفاقات الخاص بطبقة الـ Domain - يتم إرجاعه للـ UI بدلاً من الاستثناءات لتفادي كسر التطبيق
abstract class Failure {
  final String message;
  final int? statusCode;

  final String? errorCode;

  const Failure({required this.message, this.statusCode, this.errorCode});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Failure &&
          runtimeType == other.runtimeType &&
          message == other.message &&
          statusCode == other.statusCode;

  @override
  int get hashCode => message.hashCode ^ statusCode.hashCode;

  @override
  String toString() => 'Failure(message: $message, statusCode: $statusCode)';
}

class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.statusCode, super.errorCode});
}

/// HTTP 429, with the server's `Retry-After` seconds when it sent them.
class TooManyRequestsFailure extends ServerFailure {
  const TooManyRequestsFailure({required super.message, this.retryAfterSeconds})
      : super(statusCode: 429);

  final int? retryAfterSeconds;
}

class BadRequestFailure extends Failure {
  const BadRequestFailure(
      {required super.message, super.statusCode = 400, super.errorCode});
}

class ValidationFailure extends Failure {
  const ValidationFailure(
      {required super.message, super.statusCode = 422, super.errorCode});
}

class NetworkFailure extends Failure {
  NetworkFailure({String? message, super.statusCode = 0})
      : super(message: message ?? L10n.noInternet);
}

class UnauthorizedFailure extends Failure {
  UnauthorizedFailure({String? message, super.statusCode = 401, super.errorCode})
      : super(message: message ?? L10n.unexpectedServerError);
}

class ForbiddenFailure extends Failure {
  ForbiddenFailure({String? message, super.statusCode = 403, super.errorCode})
      : super(message: message ?? L10n.forbiddenAccess);
}

class NotFoundFailure extends Failure {
  NotFoundFailure({String? message, super.statusCode = 404, super.errorCode})
      : super(message: message ?? L10n.resourceNotFound);
}

class InternalServerFailure extends Failure {
  InternalServerFailure({String? message, super.statusCode = 500})
      : super(message: message ?? L10n.internalServerError);
}

class CacheFailure extends Failure {
  const CacheFailure({required super.message});
}

/// مساعد تحويل الاستثناءات إلى إخفاقات (Exception to Failure mapper)
Failure mapExceptionToFailure(Object exception) {
  if (exception is NoInternetException) {
    return NetworkFailure(message: exception.message);
  } else if (exception is UnauthorizedException) {
    return UnauthorizedFailure(
        message: exception.message, errorCode: exception.errorCode);
  } else if (exception is ForbiddenException) {
    return ForbiddenFailure(
        message: exception.message, errorCode: exception.errorCode);
  } else if (exception is NotFoundException) {
    return NotFoundFailure(
        message: exception.message, errorCode: exception.errorCode);
  } else if (exception is BadRequestException) {
    return BadRequestFailure(
        message: exception.message, errorCode: exception.errorCode);
  } else if (exception is ValidationException) {
    return ValidationFailure(
        message: exception.message, errorCode: exception.errorCode);
  } else if (exception is InternalServerException) {
    return InternalServerFailure(message: exception.message);
  } else if (exception is TooManyRequestsException) {
    return TooManyRequestsFailure(
      message: exception.message,
      retryAfterSeconds: exception.retryAfterSeconds,
    );
  } else if (exception is ServerException) {
    return ServerFailure(
      message: exception.message,
      statusCode: exception.statusCode,
      errorCode: exception.errorCode,
    );
  } else if (exception is TimeoutException) {
    return ServerFailure(message: exception.message, statusCode: 408);
  } else if (exception is CacheException) {
    return CacheFailure(message: exception.message);
  } else {
    // Exception text is for developers; it is English and can quote internals.
    if (kDebugMode) debugPrint('Unexpected failure: $exception');
    return ServerFailure(message: L10n.unknownError);
  }
}
