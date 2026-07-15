import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/add_ticket_response_model/add_ticket_response_model.dart';
import 'package:spatime_cashier/features/settings/features/my_ticketing/data/models/cancel_ticket_reasons_response_model/cancel_ticket_reasons_response_model.dart';

import '../../../../../../core/constants/api_endpoints.dart';
import '../../../../../../core/network/api_client.dart';
import '../../../../../../core/network/base_response.dart';
import '../models/my_ticket_response_model/my_ticket_response_model.dart';
import '../models/ticket_comments_response_model/ticket_comments_response_model.dart';

  abstract class MyTicketingRemoteDatasource {
Future<MyTicketResponseModel> fetchMyTicket(int userId);
Future<CancelTicketReasonsResponseModel> fetchCancelTicketReasons();

Future<void> addCancelTicketReasons({required int orderId,
required int userId,
required int reasonId,
required String ticketTitle,
});
Future<TicketCommentsResponseModel>fetchTicketComments( int ticketId,

);
Future<void> sendComment({
  required int userId,
  required int ticketId,
  required String content,
});
}

@LazySingleton(as: MyTicketingRemoteDatasource)
class MyTicketingRemoteDatasourceImpl implements MyTicketingRemoteDatasource {
  final ApiClient _apiClient;

  MyTicketingRemoteDatasourceImpl(this._apiClient);

  @override
  Future<MyTicketResponseModel> fetchMyTicket(int userId)async {
    final response = await _apiClient.request<MyTicketResponseModel>(
      url: ApiEndpoints.getMyTicket,
      method: 'GET',
      data: {'user_id': userId},
      fromJsonT: MyTicketResponseModel.fromJson,
    );
    return response.dataOrThrow;

  }

  @override
  Future<CancelTicketReasonsResponseModel> fetchCancelTicketReasons() async{
    final response = await _apiClient.request<CancelTicketReasonsResponseModel>(
      url: ApiEndpoints.cancelTicketReasons,
      method: 'GET',
      data: {'app_type': 'c'},
      fromJsonT: CancelTicketReasonsResponseModel.fromJson,
    );
    return response.dataOrThrow;

  }

  @override
  Future<void> addCancelTicketReasons({required int orderId,
  required int userId,
  required int reasonId,
  required String ticketTitle,
  }) async{
     await _apiClient.request<void>(
      url: ApiEndpoints.addCancelTicketReasons,
      method: 'POST',
      data: {'app_source': 'c','order_id':orderId,'user_id':userId,'reason_id':reasonId,'ticket_title':ticketTitle},
      fromJsonT: (_) {},
    );
   // return response.dataOrThrow;


  }

  @override
  fetchTicketComments(int ticketId) async{
    final response = await _apiClient.request<TicketCommentsResponseModel>(
      url: ApiEndpoints.ticketComments,
      method: 'GET',
      queryParameters: {'ticket_id': ticketId},
      fromJsonT: TicketCommentsResponseModel.fromJson,
    );
    return response.dataOrThrow;

  }

  @override
  Future<void> sendComment({required int userId, required int ticketId, required String content})async {


    await _apiClient.request<void>(
      url: ApiEndpoints.addComment,
      method: 'POST',
      data: {'ticket_id':ticketId,'user_id':userId,'content':content},
      fromJsonT: (_) {},
    );

  }




}
