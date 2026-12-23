import '../../../app/router/app_routes.dart';
import 'cashier_push_target.dart';

/// Turns notification taps into navigation, once per notification.
///
/// A tap that arrives while the app is still starting (splash) is held and
/// opened by [openPending] once the home shell is on screen. Taps without a
/// usable cashier session are ignored.
class CashierNotificationTapRouter {
  CashierNotificationTapRouter({
    required this.currentLocation,
    required this.hasSession,
    required this.navigate,
    this.onError,
  });

  final String? Function() currentLocation;
  final Future<bool> Function() hasSession;
  final void Function(CashierPushTarget target) navigate;
  final void Function(Object error, StackTrace stack)? onError;

  final Set<String> _handledIds = {};
  Map<String, dynamic>? _pending;

  Future<void> onTap(String? messageId, Map<String, dynamic> data) async {
    if (messageId != null && messageId.isNotEmpty) {
      if (!_handledIds.add(messageId)) return;
    }
    final location = currentLocation();
    if (location == null || location == AppRoutes.splash) {
      _pending = data;
      return;
    }
    await open(data);
  }

  bool get hasPending => _pending != null;

  Future<void> openPending() async {
    final data = _pending;
    _pending = null;
    if (data != null) await open(data);
  }

  Future<void> open(Map<String, dynamic> data) async {
    try {
      final target = CashierPushTarget.fromData(data);
      if (target == null) return;
      if (!await hasSession()) return;
      final location = currentLocation();
      if (location == null ||
          location == AppRoutes.login ||
          location == AppRoutes.splash) {
        return;
      }
      navigate(target);
    } catch (e, stack) {
      onError?.call(e, stack);
    }
  }
}
