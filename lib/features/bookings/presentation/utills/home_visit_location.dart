import '../../data/models/book_details_response_model/booking_details_response_model.dart';

/// Where a home booking (order_type 'h') takes place.
///
/// The End User app sends the customer's saved address to order_beta as
/// `lat` / `longt`, stored in orders.lat / orders.longt. get_order_details
/// returns them with the keys SWAPPED (spatime-backend 7eeb72d,
/// CashierAPIController::getOrderDetails):
///
///     'lng' => $order->lat,    // the latitude
///     'lat' => $order->longt,  // the longitude
///
/// so the latitude is read from `lng` and the longitude from `lat`. If the
/// backend corrects the keys, [fromOrder] must change in the same release.
class HomeVisitLocation {
  final double latitude;
  final double longitude;

  const HomeVisitLocation({required this.latitude, required this.longitude});

  /// The visit location of [order], or null when it is not a home booking or
  /// no usable coordinates were stored (bookings made before the app sent
  /// them, or by an older app version).
  static HomeVisitLocation? fromOrder(TodayOrder? order) {
    if (!isHomeBooking(order)) return null;
    final latitude = _parse(order?.lng);
    final longitude = _parse(order?.lat);
    if (latitude == null || longitude == null) return null;
    if (latitude.abs() > 90 || longitude.abs() > 180) return null;
    if (latitude == 0 && longitude == 0) return null;
    return HomeVisitLocation(latitude: latitude, longitude: longitude);
  }

  static bool isHomeBooking(TodayOrder? order) =>
      order?.orderType?.trim().toLowerCase() == 'h';

  static double? _parse(String? value) {
    final parsed = double.tryParse(value?.trim() ?? '');
    return parsed != null && parsed.isFinite ? parsed : null;
  }
}
