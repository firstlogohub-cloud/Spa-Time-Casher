import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/network/error/failure.dart';

import '../../data/models/my_ticket_response_model/my_ticket_response_model.dart';
import '../../data/models/ticket_comments_response_model/ticket_comments_response_model.dart';
import '../repositories/my_ticketing_repository.dart';

@lazySingleton
class GetTicketCommentsUseCase {
  final MyTicketingRepository _myTicketingRepository;

  GetTicketCommentsUseCase(this._myTicketingRepository);

 Future<Either<Failure, TicketCommentsResponseModel>> call(int ticketId) => _myTicketingRepository.getTicketComments(ticketId);
}
