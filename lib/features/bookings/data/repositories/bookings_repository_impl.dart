import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/features/bookings/data/datasources/bookings_remote_datasource.dart';
import 'package:spatime_cashier/features/bookings/domain/repositories/bookings_repository.dart';

import '../models/book_details_response_model/booking_details_response_model.dart';
import '../models/today_order_response_model/today_bookings_response_model.dart';

@LazySingleton(as: BookingsRepository)
class BookingsRepositoryImpl implements BookingsRepository {
  final BookingsRemoteDatasource _datasource;

  BookingsRepositoryImpl(this._datasource);

  @override
  Future<Either<Failure, TodayBookingsResponseModel>> getTodayOrders(
      int centerId) async {
    try {
      final data = await _datasource.getTodayOrders(centerId);
      return Right(data);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, BookingDetailsResponseModel>> getOrderDetails(
      int orderId) async {
    try {
      final data = await _datasource.getOrderDetails(orderId);
      return Right(data);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, SuccessMessageModel>> updateOrderStatus(
      int orderId, int status) async {
    try {
      final data = await _datasource.updateOrderStatus(orderId, status);
      return Right(data);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }
  @override
  Future<Either<Failure, SuccessMessageModel>> orderCheckCashierCode(
      int orderId,String cashierCode, int status) async {
    try {
      final data = await _datasource.orderCheckCashierCode(orderId, cashierCode, status);
      return Right(data);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }
}

