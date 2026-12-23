// import '../constants/api_response_codes.dart';
//
// class BaseResponse<T> {
//   final int? code;
//   final bool success;
//   final String message;
//   final dynamic errors;
//   final T? data;
//
//   const BaseResponse({
//     this.code,
//     required this.success,
//     required this.message,
//     this.errors,
//     this.data,
//   });
//
//   static const _metaKeys = {'code', 'status', 'success', 'message', 'errors', 'error'};
//
//   /// مصنع ذكي يقوم بتفكيك الـ JSON بشكل موحد ويدعم دالة تحويل البيانات [fromJsonT]
//   factory BaseResponse.fromJson(
//     Map<String, dynamic> json,
//     T Function(Map<String, dynamic> json)? fromJsonT,
//   ) {
//     final int? code = (json['code'] as num?)?.toInt() ?? (json['status'] as num?)?.toInt();
//     final String message = json['message'] as String? ?? '';
//     final dynamic errors = json['errors'] ?? json['error'];
//     final bool success = _resolveSuccess(json, code);
//
//     T? parsedData;
//     if (json.containsKey('data') && json['data'] != null) {
//       parsedData = _parsePayload(json['data'], fromJsonT);
//     } else if (fromJsonT != null && _hasBusinessPayload(json)) {
//       parsedData = fromJsonT(_extractPayload(json));
//     } else if (fromJsonT != null &&
//         code != null &&
//         ApiResponseCodes.isSuccess(code)) {
//       // استجابة ناجحة بدون حقل data — مثل { "message": "...", "code": 801 }
//       parsedData = fromJsonT(Map<String, dynamic>.from(json));
//     }
//
//     return BaseResponse<T>(
//       code: code,
//       success: success,
//       message: message,
//       errors: errors,
//       data: parsedData,
//     );
//   }
//
//   static bool _resolveSuccess(Map<String, dynamic> json, int? code) {
//     if (code != null) {
//       if (ApiResponseCodes.isSuccess(code)) return true;
//       if (ApiResponseCodes.isHttpStyleError(code)) return false;
//     }
//
//     final dynamic successValue = json['success'];
//     if (successValue is bool) return successValue;
//     if (successValue is num) {
//       return successValue == 1 || successValue == 200;
//     }
//     if (successValue is String) {
//       final normalized = successValue.toLowerCase();
//       if (normalized == 'true' || normalized == '1') return true;
//       if (normalized == 'false' || normalized == '0') return false;
//     }
//
//     if (json['error'] != null) {
//       return false;
//     }
//
//     return _hasBusinessPayload(json);
//   }
//
//   static bool _hasBusinessPayload(Map<String, dynamic> json) {
//     return json.keys.any((key) => !_metaKeys.contains(key));
//   }
//
//   static Map<String, dynamic> _extractPayload(Map<String, dynamic> json) {
//     return Map<String, dynamic>.from(json)..removeWhere((key, _) => _metaKeys.contains(key));
//   }
//
//   static T? _parsePayload<T>(
//     dynamic rawData,
//     T Function(Map<String, dynamic> json)? fromJsonT,
//   ) {
//     if (fromJsonT != null && rawData is Map<String, dynamic>) {
//       return fromJsonT(rawData);
//     }
//     if (fromJsonT != null && rawData is Map) {
//       return fromJsonT(Map<String, dynamic>.from(rawData));
//     }
//     return rawData as T?;
//   }
//
//   @override
//   String toString() {
//     return 'BaseResponse(code: $code, success: $success, message: $message, errors: $errors, data: $data)';
//   }
//
//   /// نجاح فعلي: العلم الرسمي أو وجود بيانات parseable (بعض الـ APIs ترجع success:false بالخطأ).
//   bool get isEffectiveSuccess => success || data != null;
// }
import '../constants/api_response_codes.dart';
import '../localization/l10n.dart';
import 'error/app_exception.dart';

class BaseResponse<T> {
  final int? code;
  final bool success;
  final String message;
  final dynamic errors;
  final T? data;

  const BaseResponse({
    this.code,
    required this.success,
    required this.message,
    this.errors,
    this.data,
    this.isExplicitFailure = false,
    this.errorCode,
  });

  final String? errorCode;

  final bool isExplicitFailure;

  static const _metaKeys = {'code', 'status', 'success', 'message', 'errors', 'error'};
  factory BaseResponse.fromJson(
      Map<String, dynamic> json,
      T Function(Map<String, dynamic> json)? fromJsonT,
      ) {
    final int? code = _asInt(json['code']) ?? _asInt(json['status']);
    final dynamic rawMessage = json['message'];
    final String message = rawMessage is String ? rawMessage : '';
    final dynamic errors = json['errors'] ?? json['error'];
    final bool success = _resolveSuccess(json, code);

    T? parsedData;

    // ✅ message جت Map → هي الداتا (زي { "message": { "new_ticket": {...} } })
    if (fromJsonT != null && rawMessage is Map<String, dynamic>) {
      parsedData = fromJsonT(rawMessage);
    } else if (json.containsKey('data') && json['data'] != null) {
      parsedData = _parsePayload(json['data'], fromJsonT);
    } else if (fromJsonT != null && _hasBusinessPayload(json)) {
      parsedData = fromJsonT(_extractPayload(json));
    } else if (fromJsonT != null && code != null && ApiResponseCodes.isSuccess(code)) {
      parsedData = fromJsonT(Map<String, dynamic>.from(json));
    }

    return BaseResponse<T>(
      code: code,
      success: success,
      message: message,
      errors: errors,
      data: parsedData,
      isExplicitFailure: _isExplicitFalseStatus(json),
      errorCode: errorCodeOf(json),
    );
  }

  static String? errorCodeOf(Map<String, dynamic> json) {
    for (final key in const ['code', 'error']) {
      final value = json[key];
      if (value is String && value.trim().isNotEmpty) return value.trim();
    }
    return null;
  }
  // factory BaseResponse.fromJson(
  //     Map<String, dynamic> json,
  //     T Function(Map<String, dynamic> json)? fromJsonT,
  //     ) {
  //   final int? code = (json['code'] as num?)?.toInt() ?? (json['status'] as num?)?.toInt();
  //   final String message = json['message'] as String? ?? '';
  //   final dynamic errors = json['errors'] ?? json['error'];
  //   final bool success = _resolveSuccess(json, code);
  //
  //   T? parsedData;
  //   if (json.containsKey('data') && json['data'] != null) {
  //     parsedData = _parsePayload(json['data'], fromJsonT);
  //   } else if (fromJsonT != null && _hasBusinessPayload(json)) {
  //     parsedData = fromJsonT(_extractPayload(json));
  //   } else if (fromJsonT != null && code != null && ApiResponseCodes.isSuccess(code)) {
  //     parsedData = fromJsonT(Map<String, dynamic>.from(json));
  //   }
  //
  //   return BaseResponse<T>(
  //     code: code,
  //     success: success,
  //     message: message,
  //     errors: errors,
  //     data: parsedData,
  //   );
  // }

  static int? _asInt(dynamic value) => value is num ? value.toInt() : null;

  static bool _isExplicitFalseStatus(Map<String, dynamic> json) =>
      json['status'] == false;

  static bool _resolveSuccess(Map<String, dynamic> json, int? code) {
    if (_isExplicitFalseStatus(json)) return false;
    if (code != null) {
      if (ApiResponseCodes.isSuccess(code)) return true;
      if (ApiResponseCodes.isHttpStyleError(code)) return false;
    }

    final dynamic statusValue = json['status'];
    if (statusValue is bool) return statusValue;

    final dynamic successValue = json['success'];
    if (successValue is bool) return successValue;
    if (successValue is num) return successValue == 1 || successValue == 200;
    if (successValue is String) {
      final normalized = successValue.toLowerCase();
      if (normalized == 'true' || normalized == '1') return true;
      if (normalized == 'false' || normalized == '0') return false;
    }

    if (json['error'] != null) return false;

    return _hasBusinessPayload(json);
  }

  static bool _hasBusinessPayload(Map<String, dynamic> json) {
    return json.keys.any((key) => !_metaKeys.contains(key));
  }

  static Map<String, dynamic> _extractPayload(Map<String, dynamic> json) {
    return Map<String, dynamic>.from(json)..removeWhere((key, _) => _metaKeys.contains(key));
  }

  static T? _parsePayload<T>(
      dynamic rawData,
      T Function(Map<String, dynamic> json)? fromJsonT,
      ) {
    if (fromJsonT != null && rawData is Map<String, dynamic>) return fromJsonT(rawData);
    if (fromJsonT != null && rawData is Map) return fromJsonT(Map<String, dynamic>.from(rawData));
    return rawData as T?;
  }

  bool get isEffectiveSuccess =>
      !isExplicitFailure && (success || data != null);

  @override
  String toString() =>
      'BaseResponse(code: $code, success: $success, message: $message, errors: $errors, data: $data)';
}

extension BaseResponseX<T> on BaseResponse<T> {
  T get dataOrThrow {
    if (isEffectiveSuccess && data != null) return data!;
    throw ServerException(
      message: localizedApiMessage(message) ?? L10n.unexpectedServerError,
      statusCode: code,
      errorCode: errorCode,
    );
  }
}