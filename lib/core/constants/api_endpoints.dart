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
  static const String setOnlineOfflineCenter = '/end-user/offline_online_employee';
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
  static const String deleteCashierAccount = '/ennd-user/delete-cashier-account';
   // static const String refreshToken = '/auth/refresh';
}