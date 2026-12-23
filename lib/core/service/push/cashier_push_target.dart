/// Where a cashier push notification leads, read from its data payload.
///
/// Backend payloads (backend 47ea913):
/// * new booking (`order_beta`) and package checkout: `{order_id, message}`.
///   On Android the new-booking push is data-only.
/// * quick requests: `{type: quick_request_new | quick_request_paid |
///   quick_request_lost | quick_request_canceled, quick_request_id, ...}`.
sealed class CashierPushTarget {
  const CashierPushTarget();

  /// Null when the payload names nothing the app can open.
  static CashierPushTarget? fromData(Map<String, dynamic> data) {
    final type = data['type']?.toString().trim() ?? '';
    if (type.startsWith('quick_request')) return const QuickRequestsTarget();
    final orderId = int.tryParse(data['order_id']?.toString().trim() ?? '');
    if (orderId != null && orderId > 0) return BookingTarget(orderId);
    return null;
  }

  bool get refreshesBookings;
  bool get refreshesQuickRequests;
}

/// Opens the booking details screen for [orderId].
final class BookingTarget extends CashierPushTarget {
  const BookingTarget(this.orderId);

  final int orderId;

  @override
  bool get refreshesBookings => true;

  @override
  bool get refreshesQuickRequests => false;

  @override
  bool operator ==(Object other) =>
      other is BookingTarget && other.orderId == orderId;

  @override
  int get hashCode => orderId.hashCode;

  @override
  String toString() => 'BookingTarget($orderId)';
}

/// Opens Home on the tab that lists quick requests. The quick-request details
/// route needs the full request object, which a push does not carry.
final class QuickRequestsTarget extends CashierPushTarget {
  const QuickRequestsTarget();

  @override
  bool get refreshesBookings => false;

  @override
  bool get refreshesQuickRequests => true;

  @override
  bool operator ==(Object other) => other is QuickRequestsTarget;

  @override
  int get hashCode => (QuickRequestsTarget).hashCode;

  @override
  String toString() => 'QuickRequestsTarget()';
}

/// Whether the app has to draw this message itself.
///
/// * Android, app in foreground: FCM never shows anything, so always.
/// * Android, background or terminated: the system shows messages that have a
///   notification block; data-only messages (new bookings) must be drawn.
/// * iOS: the system shows visible pushes, in the foreground too through the
///   presentation options, so never (drawing would duplicate them).
bool shouldShowLocally({
  required bool isAndroid,
  required bool hasNotification,
  required bool inForeground,
}) {
  if (!isAndroid) return false;
  if (inForeground) return true;
  return !hasNotification;
}

/// Title and body for a notification the app draws itself, or null when the
/// message has no text to show.
({String title, String body})? notificationText({
  String? title,
  String? body,
  required Map<String, dynamic> data,
  String fallbackTitle = 'SpaTime',
}) {
  String? clean(Object? value) {
    final text = value?.toString().trim();
    return (text == null || text.isEmpty) ? null : text;
  }

  final resolvedBody = clean(body) ?? clean(data['message']) ?? clean(data['body']);
  if (resolvedBody == null) return null;
  final resolvedTitle = clean(title) ?? clean(data['title']) ?? fallbackTitle;
  return (title: resolvedTitle, body: resolvedBody);
}

/// For logs: never the full FCM token.
String maskPushToken(String? token) {
  if (token == null || token.isEmpty) return '<none>';
  if (token.length <= 6) return '…';
  return '…${token.substring(token.length - 6)}';
}
