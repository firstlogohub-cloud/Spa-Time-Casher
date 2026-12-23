// The cashier's in-app notifications (backend NotificationAPIController,
// read 2026-11-25; cashier.jwt):
//   GET  emp/notifications?per_page=&page=
//        {notifications: [...], unread_count, meta: {current_page, last_page,
//        per_page, total}}
//   GET  emp/notifications/unread-count   {unread_count}
//   POST emp/notifications/read {id} | {ids: [...]} | {} (all)
//        {updated, unread_count}
// A notification is a Laravel database notification:
//   {id: uuid, type, data: {...}, read_at: null | date, created_at}.
// `data` depends on who sent it. Seen live: order_canceled / new_order
// {order_id, order_status, message_ar, message_en}; quick_request_new /
// quick_request_paid {quick_request_id, offer_id?, expires_at, message_ar,
// message_en}. Admin broadcasts use {title, message, body}.

int? _int(Object? value) => switch (value) {
      int() => value,
      num() => value.toInt(),
      String() => int.tryParse(value.trim()),
      _ => null,
    };

String? _text(Object? value) {
  if (value is! String && value is! num) return null;
  final text = '$value'.trim();
  return text.isEmpty ? null : text;
}

class CashierNotification {
  const CashierNotification({
    required this.id,
    this.data = const {},
    this.readAt,
    this.createdAt,
  });

  /// Null when the row has no id (nothing to mark read).
  static CashierNotification? fromJson(Map<String, dynamic> json) {
    final id = _text(json['id']);
    if (id == null) return null;
    final data = json['data'];
    return CashierNotification(
      id: id,
      data: data is Map ? Map<String, dynamic>.from(data) : const {},
      readAt: _text(json['read_at']),
      createdAt: _text(json['created_at']),
    );
  }

  final String id;
  final Map<String, dynamic> data;
  final String? readAt;
  final String? createdAt;

  bool get isUnread => readAt == null;

  String? get type => _text(data['type']);

  int? get orderId {
    final id = _int(data['order_id']);
    return id != null && id > 0 ? id : null;
  }

  /// The text in [language] ('ar' or 'en'): message_<language>, then the
  /// other language, then message, body and title. Null when there is none.
  String? text(String language) {
    final other = language == 'ar' ? 'en' : 'ar';
    return _text(data['message_$language']) ??
        _text(data['message_$other']) ??
        _text(data['message']) ??
        _text(data['body']) ??
        _localized(data['title'], language, other);
  }

  /// A broadcast's own title, when it has one besides the message.
  String? title(String language) {
    final other = language == 'ar' ? 'en' : 'ar';
    final title = _localized(data['title'], language, other);
    return title == text(language) ? null : title;
  }

  static String? _localized(Object? value, String language, String other) {
    if (value is Map) return _text(value[language]) ?? _text(value[other]);
    return _text(value);
  }

  CashierNotification markedRead(String at) => CashierNotification(
        id: id,
        data: data,
        readAt: at,
        createdAt: createdAt,
      );
}

class CashierNotificationsPage {
  const CashierNotificationsPage({
    this.items = const [],
    this.unreadCount,
    this.page,
    this.lastPage,
  });

  factory CashierNotificationsPage.fromJson(Map<String, dynamic> json) {
    final rows = json['notifications'];
    final meta = json['meta'];
    return CashierNotificationsPage(
      items: [
        if (rows is List)
          for (final row in rows)
            if (row is Map)
              if (CashierNotification.fromJson(Map<String, dynamic>.from(row))
                  case final notification?)
                notification,
      ],
      unreadCount: _int(json['unread_count']),
      page: meta is Map ? _int(meta['current_page']) : null,
      lastPage: meta is Map ? _int(meta['last_page']) : null,
    );
  }

  final List<CashierNotification> items;
  final int? unreadCount;
  final int? page;
  final int? lastPage;
}

/// The `unread_count` of unread-count and read replies.
int? unreadCountOf(Map<String, dynamic> json) => _int(json['unread_count']);
