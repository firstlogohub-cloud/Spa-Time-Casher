import 'package:dartz/dartz.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';

import '../../data/models/book_details_response_model/booking_details_response_model.dart';
import '../../data/models/today_order_response_model/today_bookings_response_model.dart';

abstract class BookingsRepository {
  Future<Either<Failure, TodayBookingsResponseModel>> getTodayOrders(int centerId);
  Future<Either<Failure, BookingDetailsResponseModel>> getOrderDetails(int orderId);
  Future<Either<Failure, SuccessMessageModel>> updateOrderStatus(int orderId, int status);
  Future<Either<Failure, SuccessMessageModel>> orderCheckCashierCode(int orderId,String cashierCode, int status);
}
