import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/enums.dart';
import '../../../core/di/providers/core_providers.dart';
import '../../../core/localization/l10n.dart';
import '../../../core/network/error/failure.dart';
import '../../../core/service/push/cashier_push_service.dart';
import '../data/cashier_notification.dart';
import '../data/cashier_notifications_repository.dart';

final cashierNotificationsRepositoryProvider =
    Provider<CashierNotificationsRepository>(
  (ref) => CashierNotificationsRepository(ref.read(apiClientProvider)),
);

/// Opens what a notification is about (a booking, the quick requests), the
/// same way a tap on its push does. A provider so tests can replace it.
final notificationTargetOpenerProvider =
    Provider<Future<void> Function(Map<String, dynamic> data)>(
  (ref) => CashierPushService.instance.openNotificationData,
);

String _message(Failure failure) => failure.message.trim().isNotEmpty
    ? failure.message
    : L10n.unexpectedServerError;

// ---------------------------------------------------------------------------
// The bell's count.

/// Unread notifications; null until known (or when the last check failed
/// before any answer).
final cashierUnreadNotificationsProvider =
    NotifierProvider<CashierUnreadNotifications, int?>(
  CashierUnreadNotifications.new,
);

class CashierUnreadNotifications extends Notifier<int?> {
  int _generation = 0;

  @override
  int? build() => null;

  /// Checks the count again. A failure keeps the last count: the badge is a
  /// hint and never shows an error.
  Future<void> refresh() async {
    final generation = ++_generation;
    try {
      final result = await ref
          .read(cashierNotificationsRepositoryProvider)
          .fetchUnreadCount();
      if (generation != _generation) return;
      result.fold((_) {}, (count) => state = count);
    } catch (_) {}
  }

  /// A count the server just gave (after marking read).
  void set(int count) {
    ++_generation;
    state = count < 0 ? 0 : count;
  }

  void decrement() {
    final current = state;
    if (current != null && current > 0) set(current - 1);
  }
}

// ---------------------------------------------------------------------------
// The list.

class CashierNotificationsState {
  const CashierNotificationsState({
    this.items = const [],
    this.status = NetworkState.idle,
    this.error,
    this.page = 0,
    this.lastPage,
    this.loadingMore = false,
    this.loadMoreError,
    this.markingAll = false,
  });

  final List<CashierNotification> items;
  final NetworkState status;
  final String? error;
  final int page;
  final int? lastPage;
  final bool loadingMore;
  final String? loadMoreError;
  final bool markingAll;

  bool get hasMore => lastPage != null && page < lastPage!;
  bool get hasUnread => items.any((n) => n.isUnread);

  CashierNotificationsState copyWith({
    List<CashierNotification>? items,
    NetworkState? status,
    String? Function()? error,
    int? page,
    int? Function()? lastPage,
    bool? loadingMore,
    String? Function()? loadMoreError,
    bool? markingAll,
  }) =>
      CashierNotificationsState(
        items: items ?? this.items,
        status: status ?? this.status,
        error: error != null ? error() : this.error,
        page: page ?? this.page,
        lastPage: lastPage != null ? lastPage() : this.lastPage,
        loadingMore: loadingMore ?? this.loadingMore,
        loadMoreError:
            loadMoreError != null ? loadMoreError() : this.loadMoreError,
        markingAll: markingAll ?? this.markingAll,
      );
}

final cashierNotificationsControllerProvider = NotifierProvider.autoDispose<
    CashierNotificationsController, CashierNotificationsState>(
  CashierNotificationsController.new,
);

class CashierNotificationsController
    extends AutoDisposeNotifier<CashierNotificationsState> {
  /// Bumped on every reload so an older page can't overwrite a newer list.
  int _generation = 0;
  bool _disposed = false;

  @override
  CashierNotificationsState build() {
    ref.onDispose(() => _disposed = true);
    return const CashierNotificationsState();
  }

  CashierNotificationsRepository get _repo =>
      ref.read(cashierNotificationsRepositoryProvider);

  CashierUnreadNotifications get _count =>
      ref.read(cashierUnreadNotificationsProvider.notifier);

  /// The first page. With [keepList] (pull to refresh) the list stays on
  /// screen until the new page arrives.
  Future<void> load({bool keepList = false}) async {
    final generation = ++_generation;
    final keep = keepList && state.status == NetworkState.success;
    state = keep
        ? state.copyWith(loadMoreError: () => null)
        : const CashierNotificationsState(status: NetworkState.loading);

    final result = await _repo.fetchPage(1);
    if (_disposed || generation != _generation) return;
    result.fold(
      (failure) => state = keep
          ? state.copyWith(loadMoreError: () => _message(failure))
          : CashierNotificationsState(
              status: NetworkState.error,
              error: _message(failure),
            ),
      (page) {
        state = CashierNotificationsState(
          status: NetworkState.success,
          items: page.items,
          page: page.page ?? 1,
          lastPage: page.lastPage,
        );
        if (page.unreadCount != null) _count.set(page.unreadCount!);
      },
    );
  }

  /// The next page, appended (rows already shown are skipped).
  Future<void> loadMore() async {
    if (state.status != NetworkState.success ||
        state.loadingMore ||
        !state.hasMore) {
      return;
    }
    final generation = _generation;
    final next = state.page + 1;
    state = state.copyWith(loadingMore: true, loadMoreError: () => null);

    final result = await _repo.fetchPage(next);
    if (_disposed || generation != _generation) return;
    result.fold(
      (failure) => state = state.copyWith(
        loadingMore: false,
        loadMoreError: () => _message(failure),
      ),
      (page) {
        final seen = {for (final n in state.items) n.id};
        state = state.copyWith(
          loadingMore: false,
          items: [
            ...state.items,
            for (final n in page.items)
              if (!seen.contains(n.id)) n,
          ],
          page: page.page ?? next,
          lastPage: () => page.lastPage ?? state.lastPage,
        );
      },
    );
  }

  void _setRead(Set<String> ids, {required bool read}) {
    final at = DateTime.now().toUtc().toIso8601String();
    state = state.copyWith(
      items: [
        for (final n in state.items)
          if (ids.contains(n.id)) read ? n.markedRead(at) : _unread(n) else n,
      ],
    );
  }

  static CashierNotification _unread(CashierNotification n) =>
      CashierNotification(id: n.id, data: n.data, createdAt: n.createdAt);

  /// Marks [notification] read: shown read at once, unread again if the
  /// server refuses. Null on success (or when it was already read), else the
  /// error to show.
  Future<String?> markRead(CashierNotification notification) async {
    if (!notification.isUnread) return null;
    final ids = {notification.id};
    _setRead(ids, read: true);
    _count.decrement();

    final result = await _repo.markRead(ids: ids.toList());
    return result.fold(
      (failure) {
        if (!_disposed) _setRead(ids, read: false);
        _count.refresh();
        return _message(failure);
      },
      (count) {
        _count.set(count);
        return null;
      },
    );
  }

  /// Marks every notification read (the ones on later pages too). Null on
  /// success, else the error to show.
  Future<String?> markAllRead() async {
    if (state.markingAll) return null;
    final ids = {
      for (final n in state.items)
        if (n.isUnread) n.id
    };
    state = state.copyWith(markingAll: true);
    _setRead(ids, read: true);

    final result = await _repo.markRead();
    if (!_disposed) state = state.copyWith(markingAll: false);
    return result.fold(
      (failure) {
        if (!_disposed) _setRead(ids, read: false);
        return _message(failure);
      },
      (count) {
        _count.set(count);
        return null;
      },
    );
  }
}
