import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/network/error/failure.dart';

import '../../data/models/my_ticket_response_model/my_ticket_response_model.dart';
import '../repositories/my_ticketing_repository.dart';

@lazySingleton
class GetMyTicketingUseCase {
  final MyTicketingRepository _myTicketingRepository;

  GetMyTicketingUseCase(this._myTicketingRepository);

 Future<Either<Failure, MyTicketResponseModel>> call(int userId) => _myTicketingRepository.getMyTicket(userId);
}
