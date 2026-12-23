import 'package:dartz/dartz.dart';

import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/base_response.dart';
import '../../../core/network/error/failure.dart';
import 'cashier_notification.dart';

/// The cashier's in-app notifications. See cashier_notification.dart for the
/// backend contract.
class CashierNotificationsRepository {
  const CashierNotificationsRepository(this._api);

  final ApiClient _api;

  static const pageSize = 20;

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() call) async {
    try {
      return Right(await call());
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }

  Future<Either<Failure, CashierNotificationsPage>> fetchPage(int page) =>
      _guard(() async {
        final response = await _api.request<CashierNotificationsPage>(
          url: ApiEndpoints.notifications,
          method: 'GET',
          queryParameters: {'per_page': pageSize, 'page': page},
          fromJsonT: CashierNotificationsPage.fromJson,
        );
        return response.dataOrThrow;
      });

  Future<Either<Failure, int>> fetchUnreadCount() => _guard(() async {
        final response = await _api.request<int?>(
          url: ApiEndpoints.notificationsUnreadCount,
          method: 'GET',
          fromJsonT: unreadCountOf,
        );
        return _countOrThrow(response);
      });

  /// Marks [ids] read, or every notification when [ids] is null. Gives the
  /// unread count after it.
  Future<Either<Failure, int>> markRead({List<String>? ids}) =>
      _guard(() async {
        final response = await _api.request<int?>(
          url: ApiEndpoints.notificationsRead,
          method: 'POST',
          data: ids == null ? <String, dynamic>{} : {'ids': ids},
          fromJsonT: unreadCountOf,
        );
        return _countOrThrow(response);
      });

  /// dataOrThrow already refuses a reply without `unread_count`.
  int _countOrThrow(BaseResponse<int?> response) => response.dataOrThrow!;
}
