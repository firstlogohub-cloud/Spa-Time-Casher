import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/features/bookings/domain/repositories/bookings_repository.dart';

@lazySingleton
class UpdateOrderStatusUseCase {
  final BookingsRepository _repository;

  UpdateOrderStatusUseCase(this._repository);

  Future<Either<Failure, SuccessMessageModel>> call(int orderId, int status) =>
      _repository.updateOrderStatus(orderId, status);
}
