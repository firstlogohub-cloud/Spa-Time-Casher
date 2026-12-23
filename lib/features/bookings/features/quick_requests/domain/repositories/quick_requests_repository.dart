import 'package:dartz/dartz.dart';

import '../../../../../../core/network/error/failure.dart';
import '../../data/models/quick_requests_response_model/quick_requests_response_model.dart';
import '../../data/models/quick_specialists_response_model/quick_specialists_response_model.dart';
import '../../data/models/quick_request_details_response_model/quick_request_details_response_model.dart';
import '../../data/models/quick_send_offer_response_model/quick_send_offer_response_model.dart';
import '../../data/models/quick_accept_response_model/quick_accept_response_model.dart';
import '../../data/models/quick_reject_response_model/quick_reject_response_model.dart';

abstract class QuickRequestsRepository {
  Future<Either<Failure, QuickRequestsResponseModel>> getQuickRequests(int cashierId);
  Future<Either<Failure, QuickRequestDetailsResponseModel>> getQuickRequestDetails(
      int requestId, int cashierId);
  Future<Either<Failure, QuickSpecialistsResponseModel>> getQuickRequestSpecialists(
      int requestId, int cashierId);
  Future<Either<Failure, QuickSendOfferResponseModel>> sendOffer({
    required int requestId,
    required int cashierId,
    required num price,
    required int employeeId,
    required String startsAt,
  });
  Future<Either<Failure, QuickAcceptResponseModel>> acceptRequest(
      int requestId, int cashierId);
  Future<Either<Failure, QuickRejectResponseModel>> rejectRequest(
      int requestId, int cashierId, {String? reason});
  Future<Either<Failure, String>> withdrawOffer(int requestId, int cashierId);
  Future<Either<Failure, String>> ignoreRequest(int requestId, int cashierId);
  // Future<Either<Failure, QuickRequestModel>> getQuickRequestDetails(
  //     int requestId, int cashierId);
  // Future<Either<Failure, QuickSpecialistsResponseModel>> getQuickRequestSpecialists(
  //     int requestId, int cashierId);
  // Future<Either<Failure, String>> sendOffer({
  //   required int requestId,
  //   required int cashierId,
  //   required num price,
  //   required int employeeId,
  //   required String startsAt,
  // });
  // Future<Either<Failure, String>> withdrawOffer(int requestId, int cashierId);
  // Future<Either<Failure, String>> ignoreRequest(int requestId, int cashierId);
}