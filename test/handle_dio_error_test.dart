import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/core/localization/l10n.dart';
import 'package:spatime_cashier/core/network/error/app_exception.dart';

DioException _badResponse(int statusCode, dynamic data) {
  final options = RequestOptions(path: '/end-user/login_cashier');
  return DioException(
    requestOptions: options,
    type: DioExceptionType.badResponse,
    response: Response(
      requestOptions: options,
      statusCode: statusCode,
      data: data,
    ),
  );
}

void main() {
  group('handleDioError', () {
    test('maps 400 {"error":"invalid_credentials"} to the credentials message', () {
      final exception =
          handleDioError(_badResponse(400, {'error': 'invalid_credentials'}));

      expect(exception, isA<BadRequestException>());
      expect(exception.statusCode, 400);
      expect(exception.message, L10n.invalidCredentials);
      expect(exception.message, isNot(L10n.unexpectedServerError));
    });

    test('prefers a server `message` over the `error` code', () {
      final exception = handleDioError(_badResponse(
        400,
        {'message': 'Wrong password', 'error': 'invalid_credentials'},
      ));

      expect(exception.message, 'Wrong password');
    });

    test('falls back to the generic message for an unknown `error` code', () {
      final exception =
          handleDioError(_badResponse(400, {'error': 'something_else'}));

      expect(exception, isA<BadRequestException>());
      expect(exception.message, L10n.unexpectedServerError);
    });

    test('does not throw when the error body is not a JSON object', () {
      final exception = handleDioError(_badResponse(400, '<html>Bad</html>'));

      expect(exception, isA<BadRequestException>());
      expect(exception.message, L10n.unexpectedServerError);
    });
  });
}
