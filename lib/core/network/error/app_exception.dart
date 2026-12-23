import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../auth/bearer_token.dart';
import '../../../generated/locale_keys.g.dart';
import '../../localization/l10n.dart';

/// كلاس الاستثناءات الخاص بالتطبيق - يوفر تحويلاً مباشراً من أخطاء Dio إلى استثناءات مفهومة
abstract class AppException implements Exception {
  final String message;
  final int? statusCode;

  final String? errorCode;

  /// The numeric `code` of the response body, such as 839. A meaning belongs to
  /// the endpoint that sent it, so only that endpoint should act on it.
  final int? apiCode;

  AppException({
    required this.message,
    this.statusCode,
    this.errorCode,
    this.apiCode,
  });

  @override
  String toString() => 'AppException(message: $message, statusCode: $statusCode)';
}

class ServerException extends AppException {
  ServerException({
    required super.message,
    super.statusCode,
    super.errorCode,
    super.apiCode,
  });
}

/// HTTP 429. spatime-backend counts every request from one IP against one
/// limit and says in `Retry-After` how many seconds to wait.
class TooManyRequestsException extends ServerException {
  TooManyRequestsException({this.retryAfterSeconds})
      : super(message: L10n.tooManyRequests, statusCode: 429);

  final int? retryAfterSeconds;
}

class BadRequestException extends AppException {
  BadRequestException({required super.message, super.statusCode = 400, super.errorCode});
}

class UnauthorizedException extends AppException {
  UnauthorizedException({String? message, super.statusCode = 401, super.errorCode})
      : super(message: message ?? L10n.unexpectedServerError);
}

class ForbiddenException extends AppException {
  ForbiddenException({String? message, super.statusCode = 403, super.errorCode})
      : super(message: message ?? L10n.forbiddenAccess);
}

class NotFoundException extends AppException {
  NotFoundException({String? message, super.statusCode = 404, super.errorCode})
      : super(message: message ?? L10n.resourceNotFound);
}

class ValidationException extends AppException {
  ValidationException({required super.message, super.statusCode = 422, super.errorCode});
}

class InternalServerException extends AppException {
  InternalServerException({
    String? message,
    super.statusCode = 500,
    super.errorCode,
    super.apiCode,
  })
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
      final apiMessage = _extractApiMessage(error.response?.data);
      final errorCode = _extractErrorCode(error.response?.data);
      final apiCode = _extractApiCode(error.response?.data);
      final message = (apiMessage != null && apiMessage.isNotEmpty)
          ? apiMessage
          : L10n.unexpectedServerError;

      // 401 token_not_for_user / token_not_for_center: the session is valid
      // but the backend guard of this route rejects the cashier's account
      // type. Report it as a permission error, not as an expired session.
      if (isTokenRoleMismatch(error.response?.data)) {
        return ForbiddenException(
          message: L10n.accountNotAllowedForAction,
          statusCode: statusCode ?? 401,
          errorCode: errorCode,
        );
      }

      switch (statusCode) {
        case 429:
          return TooManyRequestsException(
            retryAfterSeconds: int.tryParse(
              error.response?.headers.value('retry-after')?.trim() ?? '',
            ),
          );
        case 400:
          return BadRequestException(message: message, errorCode: errorCode);
        case 401:
          return UnauthorizedException(message: apiMessage, errorCode: errorCode);
        case 403:
          return ForbiddenException(message: apiMessage, errorCode: errorCode);
        case 404:
          return NotFoundException(message: apiMessage, errorCode: errorCode);
        case 422:
          return ValidationException(message: message, errorCode: errorCode);
        case 500:
        case 502:
        case 503:
        case 504:
          return InternalServerException(
            message: apiMessage,
            errorCode: errorCode,
            apiCode: apiCode,
          );
        default:
          return ServerException(
            message: message,
            statusCode: statusCode,
            errorCode: errorCode,
            apiCode: apiCode,
          );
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
        message: _extractApiMessage(error.response?.data) ?? L10n.unknownError,
        statusCode: error.response?.statusCode,
      );
  }
}

/// Texts the legacy cashier endpoints send, which do not follow the app
/// language. Keys are lower case. Display only: no code branches on them.
final Map<String, String Function()> _knownErrorCodes = {
  'invalid_credentials': () => L10n.invalidCredentials,
  'unauthorized': () => L10n.forbiddenAccess,
  'center_not_found': LocaleKeys.error_center_not_found.tr,
  'employees_not_found': LocaleKeys.error_employee_not_found.tr,
  'employee_not_found': LocaleKeys.error_employee_not_found.tr,
  'employee not found': LocaleKeys.error_employee_not_found.tr,
  'shift_not_found': LocaleKeys.error_shift_not_found.tr,
  'there_is_no_shifts': LocaleKeys.error_shift_not_found.tr,
  'there_is_no_order': LocaleKeys.error_order_not_found.tr,
  'order_not_found': LocaleKeys.error_order_not_found.tr,
  'no order found': LocaleKeys.error_order_not_found.tr,
  'order_have_ticket': LocaleKeys.error_order_has_ticket.tr,
  'order_have_not_ticket': LocaleKeys.error_order_has_no_ticket.tr,
  'please enter cashier code after session':
      LocaleKeys.error_cashier_code_after_session.tr,
};

/// The text to show for a server message: the translation when it is known,
/// the message itself when it is a sentence, and null when it is blank or an
/// unknown token, so the caller can use its generic message.
String? localizedApiMessage(String? message) {
  final text = message?.trim() ?? '';
  if (text.isEmpty) return null;
  final known = _knownErrorCodes[text.toLowerCase()];
  if (known != null) return known();
  return _isUntranslatedKey(text) ? null : toWesternDigits(text);
}

String? _extractErrorCode(dynamic data) {
  if (data is! Map) return null;
  for (final key in const ['code', 'error']) {
    final value = data[key];
    if (value is String && value.trim().isNotEmpty) return value.trim();
  }
  return null;
}

int? _extractApiCode(dynamic data) {
  if (data is! Map) return null;
  final value = data['code'];
  return value is num ? value.toInt() : null;
}

String? _extractApiMessage(dynamic data) {
  if (data is! Map) return null;

  final message = data['message'];
  if (message is String) {
    final text = localizedApiMessage(message);
    if (text != null) return text;
  }

  // Laravel validation: {"errors": {"field": ["first problem", ...]}}.
  final errors = data['errors'];
  if (errors is Map) {
    for (final value in errors.values) {
      for (final item in value is List ? value : [value]) {
        final text = item is String ? localizedApiMessage(item) : null;
        if (text != null) return text;
      }
    }
  }

  final errorCode = data['error'];
  if (errorCode is String) {
    return _knownErrorCodes[errorCode.trim().toLowerCase()]?.call();
  }

  return null;
}

/// Backend words never meant for people: tokens such as `center_not_found` or
/// `Employee_Not_Found`, and translation keys the server did not translate,
/// such as `package_booking.errors.token_not_for_user`.
final _untranslatedKey = RegExp(r'^[A-Za-z][A-Za-z0-9]*(?:[_.][A-Za-z0-9]+)+$');

bool _isUntranslatedKey(String message) =>
    _untranslatedKey.hasMatch(message.trim());
