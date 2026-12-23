/// أكواد الاستجابة من backend (spa-time).
abstract class ApiResponseCodes {
  /// نجاح مع بيانات — مثال: `get_all_employees` يرجع `"code": 803`.
  static const int successWithData = 803;
  static const int successOffline = 800;
  static const int successOnline = 801;
  static const int successBookingConfirm = 625;
  static const int successCashierCode = 840;

  /// `check_cashier_code` only: the code does not match the booking.
  static const int wrongCashierCode = 839;
  static const int successPreviousBooking = 813;
  static const int successPreviousBookingDetails = 812;
  static const int successMyTicket = 633;
  static const int successEmptyMyTicket = 632;
  static const int successEmptyMyTicket2 = 634;
    static const int successCancelReasons = 638;

  static const int successAddReasons = 636;

  static const Set<int> _successCodes = {0, 1, successWithData,successOffline,successOnline,successBookingConfirm,successCashierCode,successPreviousBooking,successPreviousBookingDetails,successMyTicket,successCancelReasons
    ,successEmptyMyTicket,successEmptyMyTicket2,successAddReasons
  };

  static bool isSuccess(int? code) {
    if (code == null) return false;
    if (_successCodes.contains(code)) return true;
    return code >= 200 && code < 300;
  }

  /// أخطاء HTTP التقليدية (لا تشمل أكواد النجاح المخصصة مثل 803).
  static bool isHttpStyleError(int code) {
    if (isSuccess(code)) return false;
    return code >= 400 && code < 800;
  }
}
