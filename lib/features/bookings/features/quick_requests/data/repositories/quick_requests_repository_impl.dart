import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/network/error/failure.dart';
import '../../domain/repositories/quick_requests_repository.dart';
import '../datasources/quick_requests_remote_datasource.dart';
import '../models/quick_requests_response_model/quick_requests_response_model.dart';
import '../models/quick_specialists_response_model/quick_specialists_response_model.dart';
import '../models/quick_request_details_response_model/quick_request_details_response_model.dart';
import '../models/quick_send_offer_response_model/quick_send_offer_response_model.dart';
import '../models/quick_accept_response_model/quick_accept_response_model.dart';
import '../models/quick_reject_response_model/quick_reject_response_model.dart';


@LazySingleton(as: QuickRequestsRepository)
class QuickRequestsRepositoryImpl implements QuickRequestsRepository {
  final QuickRequestsRemoteDatasource _datasource;

  QuickRequestsRepositoryImpl(this._datasource);

  @override
  Future<Either<Failure, QuickRequestsResponseModel>> getQuickRequests(
      int cashierId) async{
      return _guard(() =>  _datasource.getQuickRequests(cashierId));
  }

  @override
  Future<Either<Failure, QuickRequestDetailsResponseModel>> getQuickRequestDetails(
      int requestId, int cashierId) {
    return _guard(() => _datasource.getQuickRequestDetails(requestId, cashierId));
  }

  @override
  Future<Either<Failure, QuickSpecialistsResponseModel>> getQuickRequestSpecialists(
      int requestId, int cashierId) {
    return _guard(
        () => _datasource.getQuickRequestSpecialists(requestId, cashierId));
  }

  // @override
  // Future<Either<Failure, QuickRequestModel>> getQuickRequestDetails(
  //     int requestId, int cashierId) {
  //   return _guard(() => _datasource.getQuickRequestDetails(requestId, cashierId));
  // }
  //
  // @override
  // Future<Either<Failure, QuickSpecialistsResponseModel>> getQuickRequestSpecialists(
  //     int requestId, int cashierId) {
  //   return _guard(
  //       () => _datasource.getQuickRequestSpecialists(requestId, cashierId));
  // }
  //
  // @override
  // Future<Either<Failure, String>> sendOffer({
  //   required int requestId,
  //   required int cashierId,
  //   required num price,
  //   required int employeeId,
  //   required String startsAt,
  // }) {
  //   return _guard(() => _datasource.sendOffer(
  //         requestId: requestId,
  //         cashierId: cashierId,
  //         price: price,
  //         employeeId: employeeId,
  //         startsAt: startsAt,
  //       ));
  // }
  //
  // @override
  // Future<Either<Failure, String>> withdrawOffer(int requestId, int cashierId) {
  //   return _guard(() => _datasource.withdrawOffer(requestId, cashierId));
  // }
  //
  // @override
  // Future<Either<Failure, String>> ignoreRequest(int requestId, int cashierId) {
  //   return _guard(() => _datasource.ignoreRequest(requestId, cashierId));
  // }
  //
  @override
  Future<Either<Failure, QuickSendOfferResponseModel>> sendOffer({
    required int requestId,
    required int cashierId,
    required num price,
    required int employeeId,
    required String startsAt,
  }) {
    return _guard(() => _datasource.sendOffer(
          requestId: requestId,
          cashierId: cashierId,
          price: price,
          employeeId: employeeId,
          startsAt: startsAt,
        ));
  }

  @override
  Future<Either<Failure, QuickAcceptResponseModel>> acceptRequest(
      int requestId, int cashierId) {
    return _guard(() => _datasource.acceptRequest(requestId, cashierId));
  }

  @override
  Future<Either<Failure, QuickRejectResponseModel>> rejectRequest(
      int requestId, int cashierId, {String? reason}) {
    return _guard(
        () => _datasource.rejectRequest(requestId, cashierId, reason: reason));
  }

  @override
  Future<Either<Failure, String>> withdrawOffer(int requestId, int cashierId) {
    return _guard(() => _datasource.withdrawOffer(requestId, cashierId));
  }

  @override
  Future<Either<Failure, String>> ignoreRequest(int requestId, int cashierId) {
    return _guard(() => _datasource.ignoreRequest(requestId, cashierId));
  }

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() call) async {
    try {
      return Right(await call());
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }
}