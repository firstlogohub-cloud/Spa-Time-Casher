import '../../../../data/models/quick_requests_response_model/quick_requests_response_model.dart';

class QuickRequestResult {
  final bool accepted;

  final String message;

  final QuickRequestModel request;

  final QuickRequestModel? previous;

  final int? orderId;

  const QuickRequestResult({
    required this.accepted,
    required this.message,
    required this.request,
    this.previous,
    this.orderId,
  });

  int? get bookingOrderId => orderId ?? request.orderId;
}
