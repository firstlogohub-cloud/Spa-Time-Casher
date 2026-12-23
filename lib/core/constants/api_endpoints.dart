import '../config/app_config.dart';

abstract class ApiEndpoints {
  static String get baseUrl => AppConfig.baseUrl;

  // Specialists
  static const String getHomeData = '/end-user/get_all_employees';
  // static const String getSpecialistById = '/specialists/{id}';
  // static const String getWorkingHours = '/specialists/{id}/hours';

  // Auth
  // static const String login = '/auth/login';
  static const String loginCashier = '/end-user/login_cashier';
  static const String setOnlineCenter = '/end-user/set_online_center';
  static const String setOfflineCenter = '/end-user/set_offline_center';
  static const String setOnlineOfflineCenter =
      '/end-user/offline_online_employee';
  static const String fetchEmployeesShifts = '/end-user/get_shifts';
  static const String setEmployeeSchedule = '/end-user/set_employee_schedule';
  static const String getTodayOrder = '/end-user/get_today_order';
  static const String getOrderDetails = '/end-user/get_order_details';
  static const String updateOrderStatus = '/end-user/update_order_status';
  static const String updateOrderCashierCode = '/end-user/check_cashier_code';
  static const String getEmployeeSchedule = '/end-user/get_employee_schedule';
  static const String getPreviousBookings = '/end-user/get_history_order';
  static const String getMyTicket = '/end-user/get_my_ticket_cashier';
  static const String cancelTicketReasons = '/end-user/get_refund_reason';
  static const String addCancelTicketReasons = '/end-user/create_new_ticket';
  static const String ticketComments = '/end-user/get_ticket_comment';
  static const String addComment = '/end-user/send_comment';

  /// cashier.jwt: does the booking have a ticket the cashier opened
  /// (app_source c)? 880 yes, 890 no.
  static const String hasTicket = '/end-user/hasTicket';
  // Push notifications: links this device's FCM token to the cashier.
  static const String setCashierToken = '/end-user/set_cashier_token';
  static const String removeCashierToken = '/end-user/remove_cashier_token';
  // In-app notifications (cashier.jwt). The v1 paths: the v2/center ones
  // add throttle:120 on top of the per-IP limit.
  static const String notifications = '/end-user/emp/notifications';
  static const String notificationsUnreadCount =
      '/end-user/emp/notifications/unread-count';
  static const String notificationsRead = '/end-user/emp/notifications/read';
  static const String deleteCashierAccount =
      '/ennd-user/delete-cashier-account';

  static const String quickRequests = '/end-user/v2/center/quick-requests';
  static String quickRequestDetails(int id) => '$quickRequests/$id';
  static String quickRequestSpecialists(int id) =>
      '$quickRequests/$id/specialists';
  static String quickRequestOffers(int id) => '$quickRequests/$id/offers';
  static String quickRequestAccept(int id) => '$quickRequests/$id/accept';
  static String quickRequestReject(int id) => '$quickRequests/$id/reject';
  static String quickRequestIgnore(int id) => '$quickRequests/$id/ignore';
  // static const String refreshToken = '/auth/refresh';
}
