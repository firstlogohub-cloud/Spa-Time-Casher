import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/models/success_message_model/success_message_model.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/features/bookings/domain/repositories/bookings_repository.dart';

@lazySingleton
  class UpdateOrderCheckCashierUseCase {
  final BookingsRepository _repository;

  UpdateOrderCheckCashierUseCase(this._repository);
  Future<Either<Failure, SuccessMessageModel>> call(int orderId,String cashierCode, int status) async {
    return await _repository.orderCheckCashierCode(orderId, cashierCode, status);
  }


}
