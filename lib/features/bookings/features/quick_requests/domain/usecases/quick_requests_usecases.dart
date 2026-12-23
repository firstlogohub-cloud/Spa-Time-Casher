import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/network/error/failure.dart';
import '../../data/models/quick_requests_response_model/quick_requests_response_model.dart';
import '../../data/models/quick_specialists_response_model/quick_specialists_response_model.dart';
import '../../data/models/quick_request_details_response_model/quick_request_details_response_model.dart';
import '../../data/models/quick_send_offer_response_model/quick_send_offer_response_model.dart';
import '../../data/models/quick_accept_response_model/quick_accept_response_model.dart';
import '../../data/models/quick_reject_response_model/quick_reject_response_model.dart';
import '../repositories/quick_requests_repository.dart';

@lazySingleton
class GetQuickRequestsUseCase {
  final QuickRequestsRepository _repository;

  GetQuickRequestsUseCase(this._repository);

  Future<Either<Failure, QuickRequestsResponseModel>> call(int cashierId) =>
      _repository.getQuickRequests(cashierId);
}

@lazySingleton
class GetQuickRequestDetailsUseCase {
  final QuickRequestsRepository _repository;

  GetQuickRequestDetailsUseCase(this._repository);

  Future<Either<Failure, QuickRequestDetailsResponseModel>> call(
          int requestId, int cashierId) =>
      _repository.getQuickRequestDetails(requestId, cashierId);
}

@lazySingleton
class SendQuickOfferUseCase {
  final QuickRequestsRepository _repository;

  SendQuickOfferUseCase(this._repository);

  Future<Either<Failure, QuickSendOfferResponseModel>> call({
    required int requestId,
    required int cashierId,
    required num price,
    required int employeeId,
    required String startsAt,
  }) =>
      _repository.sendOffer(
        requestId: requestId,
        cashierId: cashierId,
        price: price,
        employeeId: employeeId,
        startsAt: startsAt,
      );
}

@lazySingleton
class GetQuickRequestSpecialistsUseCase {
  final QuickRequestsRepository _repository;

  GetQuickRequestSpecialistsUseCase(this._repository);

  Future<Either<Failure, QuickSpecialistsResponseModel>> call(
          int requestId, int cashierId) =>
      _repository.getQuickRequestSpecialists(requestId, cashierId);
}

@lazySingleton
class AcceptQuickRequestUseCase {
  final QuickRequestsRepository _repository;

  AcceptQuickRequestUseCase(this._repository);

  Future<Either<Failure, QuickAcceptResponseModel>> call(
          int requestId, int cashierId) =>
      _repository.acceptRequest(requestId, cashierId);
}

@lazySingleton
class RejectQuickRequestUseCase {
  final QuickRequestsRepository _repository;

  RejectQuickRequestUseCase(this._repository);

  Future<Either<Failure, QuickRejectResponseModel>> call(
          int requestId, int cashierId, {String? reason}) =>
      _repository.rejectRequest(requestId, cashierId, reason: reason);
}

@lazySingleton
class WithdrawQuickOfferUseCase {
  final QuickRequestsRepository _repository;

  WithdrawQuickOfferUseCase(this._repository);

  Future<Either<Failure, String>> call(int requestId, int cashierId) =>
      _repository.withdrawOffer(requestId, cashierId);
}

@lazySingleton
class IgnoreQuickRequestUseCase {
  final QuickRequestsRepository _repository;

  IgnoreQuickRequestUseCase(this._repository);

  Future<Either<Failure, String>> call(int requestId, int cashierId) =>
      _repository.ignoreRequest(requestId, cashierId);
}
//
// @lazySingleton
// class GetQuickRequestDetailsUseCase {
//   final QuickRequestsRepository _repository;
//
//   GetQuickRequestDetailsUseCase(this._repository);
//
//   Future<Either<Failure, QuickRequestModel>> call(int requestId, int cashierId) =>
//       _repository.getQuickRequestDetails(requestId, cashierId);
// }
//
// @lazySingleton
// class GetQuickRequestSpecialistsUseCase {
//   final QuickRequestsRepository _repository;
//
//   GetQuickRequestSpecialistsUseCase(this._repository);
//
//   Future<Either<Failure, QuickRequestsResponseModel>> call(
//           int requestId, int cashierId) =>
//       _repository.getQuickRequestSpecialists(requestId, cashierId);
// }
//
// @lazySingleton
// class SendQuickOfferUseCase {
//   final QuickRequestsRepository _repository;
//
//   SendQuickOfferUseCase(this._repository);
//
//   Future<Either<Failure, String>> call({
//     required int requestId,
//     required int cashierId,
//     required num price,
//     required int employeeId,
//     required String startsAt,
//   }) =>
//       _repository.sendOffer(
//         requestId: requestId,
//         cashierId: cashierId,
//         price: price,
//         employeeId: employeeId,
//         startsAt: startsAt,
//       );
// }
//
// @lazySingleton
// class WithdrawQuickOfferUseCase {
//   final QuickRequestsRepository _repository;
//
//   WithdrawQuickOfferUseCase(this._repository);
//
//   Future<Either<Failure, String>> call(int requestId, int cashierId) =>
//       _repository.withdrawOffer(requestId, cashierId);
// }
//
// @lazySingleton
// class IgnoreQuickRequestUseCase {
//   final QuickRequestsRepository _repository;
//
//   IgnoreQuickRequestUseCase(this._repository);
//
//   Future<Either<Failure, String>> call(int requestId, int cashierId) =>
//       _repository.ignoreRequest(requestId, cashierId);
// }