import '../../localization/l10n.dart';
import 'app_exception.dart';

/// كلاس الإخفاقات الخاص بطبقة الـ Domain - يتم إرجاعه للـ UI بدلاً من الاستثناءات لتفادي كسر التطبيق
abstract class Failure {
  final String message;
  final int? statusCode;

  const Failure({required this.message, this.statusCode});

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
  const ServerFailure({required super.message, super.statusCode});
}

class BadRequestFailure extends Failure {
  const BadRequestFailure({required super.message, super.statusCode = 400});
}

class ValidationFailure extends Failure {
  const ValidationFailure({required super.message, super.statusCode = 422});
}

class NetworkFailure extends Failure {
  NetworkFailure({String? message, super.statusCode = 0})
      : super(message: message ?? L10n.noInternet);
}

class UnauthorizedFailure extends Failure {
  UnauthorizedFailure({String? message, super.statusCode = 401})
      : super(message: message ?? L10n.sessionExpired);
}

class ForbiddenFailure extends Failure {
  ForbiddenFailure({String? message, super.statusCode = 403})
      : super(message: message ?? L10n.forbiddenAccess);
}

class NotFoundFailure extends Failure {
  NotFoundFailure({String? message, super.statusCode = 404})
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
    return UnauthorizedFailure(message: exception.message);
  } else if (exception is ForbiddenException) {
    return ForbiddenFailure(message: exception.message);
  } else if (exception is NotFoundException) {
    return NotFoundFailure(message: exception.message);
  } else if (exception is BadRequestException) {
    return BadRequestFailure(message: exception.message);
  } else if (exception is ValidationException) {
    return ValidationFailure(message: exception.message);
  } else if (exception is InternalServerException) {
    return InternalServerFailure(message: exception.message);
  } else if (exception is ServerException) {
    return ServerFailure(message: exception.message, statusCode: exception.statusCode);
  } else if (exception is TimeoutException) {
    return ServerFailure(message: exception.message, statusCode: 408);
  } else if (exception is CacheException) {
    return CacheFailure(message: exception.message);
  } else if (exception is Exception) {
    return ServerFailure(message: exception.toString().replaceAll('Exception: ', ''));
  } else {
    return ServerFailure(message: exception.toString());
  }
}
