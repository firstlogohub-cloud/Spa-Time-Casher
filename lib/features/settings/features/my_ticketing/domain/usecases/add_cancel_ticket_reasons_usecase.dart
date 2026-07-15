import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/cancel_ticket_reasons_response_model/cancel_ticket_reasons_response_model.dart';

import '../../../../../../core/network/error/failure.dart';

import '../../data/models/add_ticket_response_model/add_ticket_response_model.dart';
import '../../data/models/my_ticket_response_model/my_ticket_response_model.dart';
import '../repositories/my_ticketing_repository.dart';

@lazySingleton
class AddCancelTicketReasonsUseCase {
  final MyTicketingRepository _myTicketingRepository;

  AddCancelTicketReasonsUseCase(this._myTicketingRepository);

 Future<Either<Failure, void>> call(
     {required int orderId,
          required int userId,
          required int reasonId,
          required String ticketTitle,
          }) => _myTicketingRepository.addCancelTicketReasons(orderId: orderId, userId: userId, reasonId:reasonId, ticketTitle: ticketTitle,);

}
