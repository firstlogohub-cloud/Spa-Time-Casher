import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/network/error/failure.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/add_ticket_response_model/add_ticket_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/cancel_ticket_reasons_response_model/cancel_ticket_reasons_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/my_ticket_response_model/my_ticket_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/ticket_comments_response_model/ticket_comments_response_model.dart';

import '../../domain/repositories/my_ticketing_repository.dart';
import '../datasources/my_ticketing_remote_datasource.dart';


@LazySingleton(as: MyTicketingRepository)
class MyTicketingRepositoryImpl implements MyTicketingRepository {
  final MyTicketingRemoteDatasource _myTicketingRemoteDatasource;
  MyTicketingRepositoryImpl(this._myTicketingRemoteDatasource);

  @override
  Future<Either<Failure, MyTicketResponseModel>> getMyTicket(int userId) async{
    try {
      final response = await _myTicketingRemoteDatasource.fetchMyTicket(userId);
      return Right(response);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }

  }

  @override
  Future<Either<Failure, CancelTicketReasonsResponseModel>> getCancelTicketReasons() async{
    try {
      final response = await _myTicketingRemoteDatasource.fetchCancelTicketReasons();
      return Right(response);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, void>> addCancelTicketReasons({required int orderId,
  required int userId,
  required int reasonId,
  required String ticketTitle,
  }) async{
    try {
      await _myTicketingRemoteDatasource.addCancelTicketReasons(orderId: orderId, userId: userId, reasonId:reasonId, ticketTitle: ticketTitle, );
      return Right(null);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }

  }

  @override
  Future<Either<Failure, TicketCommentsResponseModel>> getTicketComments(int ticketId) async{
    try {
      final response = await _myTicketingRemoteDatasource.fetchTicketComments(ticketId);
      return Right(response);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }

  }

  @override
  Future<Either<Failure, void>> sendComment({required int userId, required int ticketId, required String content})async {
    try {
      await _myTicketingRemoteDatasource.sendComment(userId: userId, ticketId: ticketId, content: content);
      return const Right(null);
    } on Failure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }

  }


}
