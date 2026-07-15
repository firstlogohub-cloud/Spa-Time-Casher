import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/features/bookings/domain/repositories/bookings_repository.dart';

import '../../data/models/book_details_response_model/booking_details_response_model.dart';

@lazySingleton
class GetOrderDetailsUseCase {
  final BookingsRepository _repository;

  GetOrderDetailsUseCase(this._repository);

  Future<Either<Failure, BookingDetailsResponseModel>> call(int orderId) =>
      _repository.getOrderDetails(orderId);
}
