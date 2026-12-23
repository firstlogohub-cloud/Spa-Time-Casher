import 'package:spatime_cashier/core/localization/l10n.dart';
import 'dart:async';

import 'package:dartz/dartz.dart' show Either;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/widgets.dart' show AppLifecycleListener, WidgetsBinding;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../../core/auth/session_rejection.dart';
import '../../../../../../core/constants/enums.dart';
import '../../../../../../core/di/providers/core_providers.dart';
import '../../../../../../core/navigation/controller/navigation_controller.dart';
import '../../../../../../core/network/error/failure.dart';
import '../../../../../../core/network/request_pause.dart';
import '../../../../../../generated/locale_keys.g.dart';
import '../../data/models/quick_accept_response_model/quick_accept_response_model.dart';
import '../../data/models/quick_reject_response_model/quick_reject_response_model.dart';
import '../../data/models/quick_requests_response_model/quick_requests_response_model.dart';
import '../providers/quick_requests_providers.dart';
import '../utils/request_time_limit.dart';

part 'quick_requests_state.dart';
part 'quick_requests_controller.freezed.dart';
part 'quick_requests_controller.g.dart';

/// Incoming quick requests queue with auto-polling broadcast capability.
///
/// Polls every [visibleInterval] while the Bookings tab (the queue and its
/// count badge) is on screen, every [hiddenInterval] on the other tabs, and
/// not at all in the background. A push, a return to the Bookings tab and
/// pull-to-refresh fetch at once. A poll is skipped while any queue request
/// is on its way, and after HTTP 429 nothing is polled until the server's
/// wait is over. A load after an action always sends its own request: an
/// answer that was already on its way may predate the action.
@riverpod
class QuickRequestsController extends _$QuickRequestsController {
  static const visibleInterval = Duration(seconds: 10);
  static const hiddenInterval = Duration(seconds: 60);

  Timer? _pollingTimer;
  bool _queueVisible = false;
  int _requestsOnTheirWay = 0;
  bool _isDisposed = false;
  bool _fetching = false;
  int _requestsLoad = 0;
  int _appliedRequestsLoad = 0;

  /// Only a successful answer becomes the newest one. A failed answer never
  /// blocks an older load that is still coming back with data.
  bool _isLatest(int load) {
    if (load <= _appliedRequestsLoad) return false;
    _appliedRequestsLoad = load;
    return true;
  }

  /// A failure is shown only when no newer data has been applied.
  bool _isNewerThanApplied(int load) => load > _appliedRequestsLoad;

  /// Polling that stopped because the app went to the background.
  bool _pausedInBackground = false;
  AppLifecycleListener? _lifecycle;

  @override
  QuickRequestsState build() {
    _isDisposed = false;

    ref.onDispose(() {
      _isDisposed = true;
      _pollingTimer?.cancel();
      _pollingTimer = null;
      _lifecycle?.dispose();
      _lifecycle = null;
    });

    // No requests while the app is in the background. A notification shade
    // only makes the app inactive, so it does not stop polling.
    _lifecycle ??= _listenToLifecycle();

    _queueVisible = ref.read(_bookingsTabShown);
    ref.listen<bool>(_bookingsTabShown, (_, shown) {
      if (shown == _queueVisible) return;
      _queueVisible = shown;
      if (_pollingTimer != null) _startTimer();
    });

    // Auto-start polling after the initial build frame
    Future.microtask(() => _autoStart());

    return const QuickRequestsState();
  }

  AppLifecycleListener? _listenToLifecycle() {
    // Plain Dart tests build this controller without a Flutter binding. The
    // app always has one.
    try {
      WidgetsBinding.instance;
    } catch (_) {
      return null;
    }
    return AppLifecycleListener(
      onHide: () {
        if (_pollingTimer == null) return;
        stopPolling();
        _pausedInBackground = true;
      },
      onShow: () {
        if (!_pausedInBackground || _isDisposed) return;
        _pausedInBackground = false;
        _startTimer();
        _fetchSilently();
      },
    );
  }

  void _autoStart() {
    if (_isDisposed || _pollingTimer != null) return;
    loadRequests(forceRefresh: true);
    _startTimer();
  }

  Duration get pollInterval =>
      _queueVisible ? visibleInterval : hiddenInterval;

  /// One queue request; a 429 starts the shared pause, an answer ends it.
  Future<Either<Failure, QuickRequestsResponseModel>> _fetchQueue(
    int cashierId,
  ) async {
    final pause = ref.read(requestPauseProvider);
    _requestsOnTheirWay++;
    try {
      final result = await withinQuickRequestTimeLimit(
        ref.read(getQuickRequestsUseCaseProvider)(cashierId),
      );
      result.fold(pause.record, (_) => pause.clear());
      return result;
    } finally {
      _requestsOnTheirWay--;
    }
  }

  void _startTimer() {
    _pollingTimer?.cancel();
    _pollingTimer = Timer.periodic(pollInterval, (_) {
      _fetchSilently();
    });
  }

  /// Can still be called manually (e.g. pull-to-refresh).
  void startPolling({Duration? interval}) {
    if (_isDisposed) return;
    _pollingTimer?.cancel();
    loadRequests(forceRefresh: true);
    _pollingTimer = Timer.periodic(interval ?? pollInterval, (_) {
      _fetchSilently();
    });
  }

  /// A push said the queue changed: fetch now instead of waiting for the next
  /// poll. Does nothing while polling is paused (app in the background).
  Future<void> refreshNow() => _fetchSilently();

  void stopPolling() {
    _pausedInBackground = false;
    _pollingTimer?.cancel();
    _pollingTimer = null;
  }

  Future<void> _fetchSilently() async {
    if (_isDisposed || _pollingTimer == null) return;
    // A slow answer is still coming; it will be as fresh as a new one.
    if (_fetching || _requestsOnTheirWay > 0) return;
    // The server asked to wait (HTTP 429): the next poll after the wait asks.
    if (ref.read(requestPauseProvider).active) return;
    final cashierId = ref.read(hiveServiceProvider).readCashierIdAsInt();
    if (cashierId == null) return;

    _fetching = true;
    final load = ++_requestsLoad;
    final Either<Failure, QuickRequestsResponseModel> result;
    try {
      result = await _fetchQueue(cashierId);
    } finally {
      _fetching = false;
    }
    if (_isDisposed || _pollingTimer == null) return;

    result.fold(
      (failure) {
        // The router takes a rejected session to login; no message for it.
        if (sessionRejected || !_isNewerThanApplied(load)) return;
        if (state.status == NetworkState.error &&
            state.errorMessage == failure.message) {
          return;
        }
        // The rows already shown are kept; the error says they may be old.
        state = state.copyWith(
          status: NetworkState.error,
          errorMessage: failure.message,
        );
      },
      (response) {
        if (!_isLatest(load)) return;
        final requests =
            response.data?.requests?.whereType<QuickRequestModel>().toList() ?? [];

        // Nothing changed: no new state, so no rebuild of the list.
        if (state.status == NetworkState.success &&
            listEquals(state.requests, requests)) {
          return;
        }

        state = state.copyWith(
          status: NetworkState.success,
          requests: requests,
          errorMessage: null,
        );
      },
    );
  }

  Future<void> loadRequests({bool forceRefresh = false}) async {
    if (_isDisposed) return;
    if (!forceRefresh && state.status == NetworkState.success) return;

    state = state.copyWith(status: NetworkState.loading, errorMessage: null);

    final cashierId = ref.read(hiveServiceProvider).readCashierIdAsInt();
    if (cashierId == null) {
      if (_isDisposed) return;
      state = state.copyWith(
        status: NetworkState.error,
        errorMessage: L10n.cashierSessionMissing,
      );
      return;
    }

    // The server asked to wait (HTTP 429): say so, send nothing.
    if (ref.read(requestPauseProvider).active) {
      state = state.copyWith(
        status: NetworkState.error,
        errorMessage: L10n.tooManyRequests,
      );
      return;
    }

    final load = ++_requestsLoad;
    final result = await _fetchQueue(cashierId);
    if (_isDisposed) return;

    result.fold(
      (failure) {
        // Newer data already shown: it stays, and the screen is not left
        // waiting for this load.
        if (!_isNewerThanApplied(load)) return;
        state = state.copyWith(
          status: NetworkState.error,
          errorMessage: failure.message,
        );
      },
      (response) {
        if (!_isLatest(load)) return;
        final requests =
            response.data?.requests?.whereType<QuickRequestModel>().toList() ?? [];
        state = state.copyWith(
          status: NetworkState.success,
          requests: requests,
        );
      },
    );
  }

  Future<QuickAcceptResponseModel?> acceptRequest(int requestId) async {
    if (_isDisposed || state.isActionRunning) return null;
    final cashierId = ref.read(hiveServiceProvider).readCashierIdAsInt();
    if (cashierId == null) {
      state = state.copyWith(actionError: L10n.cashierSessionMissing);
      return null;
    }

    state = state.copyWith(acceptingRequestId: requestId, actionError: null);

    final result =
        await ref.read(acceptQuickRequestUseCaseProvider)(requestId, cashierId);
    if (_isDisposed) return null;

    final failure = result.fold<Failure?>((f) => f, (_) => null);
    if (failure != null) {
      final recovered = await _acceptedOnServer(requestId, cashierId);
      if (_isDisposed) return null;
      state = state.copyWith(
        acceptingRequestId: null,
        actionError: recovered == null ? failure.message : null,
      );
      loadRequests(forceRefresh: true);
      return recovered;
    }
    final response = result.getOrElse(() => const QuickAcceptResponseModel());

    final verified = _isConfirmed(response.data?.request, requestId)
        ? response
        : await _verifyAccepted(requestId, cashierId, response);
    if (_isDisposed) return null;

    if (verified == null) {
      state = state.copyWith(
        acceptingRequestId: null,
        actionError: state.actionError ?? LocaleKeys.quick_accept_not_confirmed.tr(),
      );
      loadRequests(forceRefresh: true);
      return null;
    }

    state = state.copyWith(acceptingRequestId: null);
    loadRequests(forceRefresh: true);
    return verified;
  }

  static bool _isConfirmed(QuickRequestModel? request, int requestId) =>
      request != null &&
      request.id == requestId &&
      request.status?.toLowerCase().trim() == 'confirmed';

  Future<QuickAcceptResponseModel?> _acceptedOnServer(
    int requestId,
    int cashierId,
  ) async {
    final details = await withinQuickRequestTimeLimit(
      ref.read(getQuickRequestDetailsUseCaseProvider)(requestId, cashierId),
    );
    return details.fold(
      (_) => null,
      (fetched) => _isConfirmed(fetched.data, requestId)
          ? QuickAcceptResponseModel(
              data: QuickAcceptDataModel(
                request: fetched.data,
                orderId: fetched.data?.orderId,
              ),
            )
          : null,
    );
  }

  Future<QuickAcceptResponseModel?> _verifyAccepted(
    int requestId,
    int cashierId,
    QuickAcceptResponseModel accepted,
  ) async {
    final details = await withinQuickRequestTimeLimit(
      ref.read(getQuickRequestDetailsUseCaseProvider)(requestId, cashierId),
    );
    return details.fold(
      (failure) {
        state = state.copyWith(actionError: failure.message);
        return null;
      },
      (fetched) => _isConfirmed(fetched.data, requestId)
          ? QuickAcceptResponseModel(
              message: accepted.message,
              data: QuickAcceptDataModel(
                request: fetched.data,
                orderId: accepted.data?.orderId ?? fetched.data?.orderId,
              ),
            )
          : null,
    );
  }

  Future<QuickRejectResponseModel?> rejectRequest(
    int requestId, {
    String? reason,
  }) async {
    if (_isDisposed || state.isActionRunning) return null;
    final cashierId = ref.read(hiveServiceProvider).readCashierIdAsInt();
    if (cashierId == null) {
      state = state.copyWith(actionError: L10n.cashierSessionMissing);
      return null;
    }

    state = state.copyWith(rejectingRequestId: requestId, actionError: null);

    final result =
        await ref.read(rejectQuickRequestUseCaseProvider)(
          requestId,
          cashierId,
          reason: reason,
        );
    if (_isDisposed) return null;

    return result.fold(
      (failure) {
        state = state.copyWith(
          rejectingRequestId: null,
          actionError: failure.message,
        );
        return null;
      },
      (response) {
        state = state.copyWith(rejectingRequestId: null);
        loadRequests(forceRefresh: true);
        return response;
      },
    );
  }

  Future<String?> withdrawOffer(int requestId) => _runAction(
        requestId,
        start: (s) => s.copyWith(withdrawingRequestId: requestId, actionError: null),
        clear: (s) => s.copyWith(withdrawingRequestId: null),
        call: (cashierId) =>
            ref.read(withdrawQuickOfferUseCaseProvider)(requestId, cashierId),
      );

  Future<String?> ignoreRequest(int requestId) => _runAction(
        requestId,
        start: (s) => s.copyWith(ignoringRequestId: requestId, actionError: null),
        clear: (s) => s.copyWith(ignoringRequestId: null),
        call: (cashierId) =>
            ref.read(ignoreQuickRequestUseCaseProvider)(requestId, cashierId),
      );

  Future<String?> _runAction(
    int requestId, {
    required QuickRequestsState Function(QuickRequestsState) start,
    required QuickRequestsState Function(QuickRequestsState) clear,
    required Future<Either<Failure, String>> Function(int cashierId) call,
  }) async {
    if (_isDisposed || state.isActionRunning) return null;
    final cashierId = ref.read(hiveServiceProvider).readCashierIdAsInt();
    if (cashierId == null) {
      state = state.copyWith(actionError: L10n.cashierSessionMissing);
      return null;
    }
    state = start(state);
    final result = await call(cashierId);
    if (_isDisposed) return null;
    final message = result.fold(
      (failure) {
        state = clear(state).copyWith(actionError: failure.message);
        return null;
      },
      (message) {
        state = clear(state);
        return message;
      },
    );
    loadRequests(forceRefresh: true);
    return message;
  }
}

/// Whether the Bookings bottom tab, which shows the queue, is on screen.
final _bookingsTabShown = Provider.autoDispose<bool>(
  (ref) => ref.watch(
    navigationControllerProvider.select(
      (s) => s.activeTab == NavigationTab.bookings,
    ),
  ),
);
