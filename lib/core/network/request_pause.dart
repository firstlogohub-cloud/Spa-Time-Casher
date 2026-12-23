import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'error/failure.dart';

/// Background refreshes (quick request polling, the today orders refresh)
/// stop after HTTP 429 until the server's wait is over.
///
/// spatime-backend (read 2026-11-25) counts every /mdq request from one IP
/// against one `throttle:60,1` bucket (its default guard is the session one,
/// so a cashier token does not get its own bucket), and routes with their own
/// throttle, such as v2/center/quick-requests, count twice. A 429 on one
/// endpoint therefore means every endpoint is out of requests.
class RequestPause {
  RequestPause({DateTime Function()? now}) : _now = now ?? DateTime.now;

  final DateTime Function() _now;
  DateTime? _until;
  int _inARow = 0;

  /// 5 s, 10 s, 20 s, 40 s, then 60 s for the [attempt]th 429 in a row that
  /// came without `Retry-After`.
  static Duration backoff(int attempt) => Duration(
        seconds:
            math.min(60, 5 * math.pow(2, math.max(0, attempt - 1)).toInt()),
      );

  bool get active => _until != null && _now().isBefore(_until!);

  /// Records [failure] if it is a 429. Returns whether it was one.
  bool record(Failure failure) {
    if (failure is! TooManyRequestsFailure) return false;
    _inARow++;
    final seconds = failure.retryAfterSeconds;
    _until = _now().add(
      seconds != null && seconds > 0
          ? Duration(seconds: seconds)
          : backoff(_inARow),
    );
    return true;
  }

  /// A request went through: the next 429 starts the backoff again.
  void clear() {
    _inARow = 0;
    _until = null;
  }
}

final requestPauseProvider = Provider<RequestPause>((ref) => RequestPause());
