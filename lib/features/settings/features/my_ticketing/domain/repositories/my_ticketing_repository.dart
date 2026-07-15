import 'package:dartz/dartz.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/add_ticket_response_model/add_ticket_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/ticket_comments_response_model/ticket_comments_response_model.dart';
import '../../../../../../core/network/error/failure.dart';
import '../../data/models/cancel_ticket_reasons_response_model/cancel_ticket_reasons_response_model.dart';
import '../../data/models/my_ticket_response_model/my_ticket_response_model.dart';

abstract class MyTicketingRepository {
  Future<Either<Failure,MyTicketResponseModel>> getMyTicket(int userId);
  Future<Either<Failure,CancelTicketReasonsResponseModel>> getCancelTicketReasons();
  Future<Either<Failure,void>> addCancelTicketReasons({required int orderId,
  required int userId,
  required int reasonId,
  required String ticketTitle,
  });
  Future<Either<Failure,TicketCommentsResponseModel>> getTicketComments(int ticketId);
  Future<Either<Failure,void>> sendComment({required int userId, required int ticketId, required String content});


}
