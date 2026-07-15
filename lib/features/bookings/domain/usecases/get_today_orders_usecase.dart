import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/features/bookings/domain/repositories/bookings_repository.dart';

import '../../data/models/today_order_response_model/today_bookings_response_model.dart';

@lazySingleton
class GetTodayOrdersUseCase {
  final BookingsRepository _repository;

  GetTodayOrdersUseCase(this._repository);

  Future<Either<Failure, TodayBookingsResponseModel>> call(int centerId) =>
      _repository.getTodayOrders(centerId);
}
