import 'package:injectable/injectable.dart';

import '../../../../../../core/constants/api_endpoints.dart';
import '../../../../../../core/network/api_client.dart';
import '../../../../../../core/network/base_response.dart';
import '../../../../../../core/localization/l10n.dart';
import '../../../../../../core/network/error/app_exception.dart';
import '../models/quick_requests_response_model/quick_requests_response_model.dart';
import '../models/quick_specialists_response_model/quick_specialists_response_model.dart';
import '../models/quick_request_details_response_model/quick_request_details_response_model.dart';
import '../models/quick_send_offer_response_model/quick_send_offer_response_model.dart';
import '../models/quick_accept_response_model/quick_accept_response_model.dart';
import '../models/quick_reject_response_model/quick_reject_response_model.dart';

abstract class QuickRequestsRemoteDatasource {
  Future<QuickRequestsResponseModel> getQuickRequests(int cashierId);
  Future<QuickRequestDetailsResponseModel> getQuickRequestDetails(
      int requestId, int cashierId);
  Future<QuickSpecialistsResponseModel> getQuickRequestSpecialists(
      int requestId, int cashierId);
  Future<QuickSendOfferResponseModel> sendOffer({
    required int requestId,
    required int cashierId,
    required num price,
    required int employeeId,
    required String startsAt,
  });
  Future<QuickAcceptResponseModel> acceptRequest(int requestId, int cashierId);
  Future<QuickRejectResponseModel> rejectRequest(int requestId, int cashierId,
      {String? reason});

  Future<String> withdrawOffer(int requestId, int cashierId);

  Future<String> ignoreRequest(int requestId, int cashierId);
  // Future<QuickRequestModel> getQuickRequestDetails(int requestId, int cashierId);
  // Future<QuickSpecialistsResponseModel> getQuickRequestSpecialists(
    //  int requestId, int cashierId);
  // Future<String> sendOffer({
  //   required int requestId,
  //   required int cashierId,
  //   required num price,
  //   required int employeeId,
  //   required String startsAt,
  // });
  // Future<String> withdrawOffer(int requestId, int cashierId);
  // Future<String> ignoreRequest(int requestId, int cashierId);
}

@LazySingleton(as: QuickRequestsRemoteDatasource)
class QuickRequestsRemoteDatasourceImpl implements QuickRequestsRemoteDatasource {
  final ApiClient _apiClient;

  QuickRequestsRemoteDatasourceImpl(this._apiClient);

  Future<BaseResponse<R>> _call<R>({
    required String url,
    required String method,
    dynamic data,
    required R Function(Map<String, dynamic> json) parse,
  }) async {
    final raw = await _apiClient.request<dynamic>(
      url: url,
      method: method,
      data: data,
      fromJsonT: (json) => json,
    );
    final payload = raw.data;
    final Map<String, dynamic>? object = payload is Map
        ? Map<String, dynamic>.from(payload)
        : payload is List && payload.isEmpty
            ? <String, dynamic>{}
            : null;
    R? parsed;
    if (object != null) {
      try {
        parsed = parse(object);
      } catch (_) {
        if (raw.success) {
          throw ServerException(
            message: L10n.unexpectedServerError,
            statusCode: raw.code,
            errorCode: raw.errorCode,
          );
        }
      }
    } else if (payload != null && raw.success) {
      throw ServerException(
        message: L10n.unexpectedServerError,
        statusCode: raw.code,
        errorCode: raw.errorCode,
      );
    }
    return BaseResponse<R>(
      code: raw.code,
      success: raw.success,
      message: raw.message,
      errors: raw.errors,
      data: parsed,
      isExplicitFailure: raw.isExplicitFailure,
      errorCode: raw.errorCode,
    );
  }

  @override
  Future<QuickRequestsResponseModel> getQuickRequests(int cashierId) async {
    final response = await _call<QuickRequestsResponseModel>(
      url: ApiEndpoints.quickRequests,
      method: 'GET',
      parse: (json) {
        // `data: []` / `{}` is PHP's empty payload: an empty queue. Any other
        // payload must carry a `requests` list; without one the answer is
        // unreadable, not an empty queue.
        if (json.isNotEmpty && json['requests'] is! List) {
          throw const FormatException('queue payload without a requests list');
        }
        return QuickRequestsResponseModel(
          data: QuickRequestsDataModel.fromJson(json),
        );
      },
    );
    return response.dataOrThrow;
  }

  @override
  Future<QuickRequestDetailsResponseModel> getQuickRequestDetails(
      int requestId, int cashierId) async {
    final response = await _call<QuickRequestDetailsResponseModel>(
      url: ApiEndpoints.quickRequestDetails(requestId),
      method: 'GET',
      parse: (json) => QuickRequestDetailsResponseModel(
        data: json.isEmpty
            ? throw const FormatException('empty request')
            : parseQuickRequest(json),
      ),
    );
    return response.dataOrThrow;
  }

  @override
  Future<QuickSendOfferResponseModel> sendOffer({
    required int requestId,
    required int cashierId,
    required num price,
    required int employeeId,
    required String startsAt,
  }) async {
    final response = await _apiClient.request<dynamic>(
      url: ApiEndpoints.quickRequestOffers(requestId),
      method: 'POST',
      data: {
        'price': price,
        'employee_id': employeeId,
        'starts_at': startsAt,
      },
    );
    if (!response.success) {
      throw ServerException(
        message: response.message.isNotEmpty ? response.message : L10n.unexpectedServerError,
        statusCode: response.code,
        errorCode: response.errorCode,
      );
    }
    return QuickSendOfferResponseModel(message: response.message);
  }

  @override
  Future<QuickAcceptResponseModel> acceptRequest(
      int requestId, int cashierId) async {
    final response = await _call<QuickAcceptDataModel>(
      url: ApiEndpoints.quickRequestAccept(requestId),
      method: 'POST',
      parse: QuickAcceptDataModel.fromJson,
    );
    if (!response.success) {
      throw ServerException(
        message: response.message.isNotEmpty ? response.message : L10n.unexpectedServerError,
        statusCode: response.code,
        errorCode: response.errorCode,
      );
    }
    return QuickAcceptResponseModel(
      message: response.message,
      data: response.data,
    );
  }

  @override
  Future<QuickRejectResponseModel> rejectRequest(
      int requestId, int cashierId, {String? reason}) async {
    final trimmed = reason?.trim();
    final response = await _call<QuickRejectDataModel>(
      url: ApiEndpoints.quickRequestReject(requestId),
      method: 'POST',
      data: trimmed == null || trimmed.isEmpty ? null : {'reason': trimmed},
      parse: (json) =>
          QuickRejectDataModel(request: tryParseQuickRequest(json['request'])),
    );
    if (!response.success) {
      throw ServerException(
        message: response.message.isNotEmpty ? response.message : L10n.unexpectedServerError,
        statusCode: response.code,
        errorCode: response.errorCode,
      );
    }
    return QuickRejectResponseModel(
      message: response.message,
      data: response.data,
    );
  }

  @override
  Future<String> withdrawOffer(int requestId, int cashierId) =>
      _messageAction(ApiEndpoints.quickRequestOffers(requestId), 'DELETE', cashierId);

  @override
  Future<String> ignoreRequest(int requestId, int cashierId) =>
      _messageAction(ApiEndpoints.quickRequestIgnore(requestId), 'POST', cashierId);

  Future<String> _messageAction(String url, String method, int cashierId) async {
    final response = await _apiClient.request<dynamic>(
      url: url,
      method: method,
    );
    if (!response.success) {
      throw ServerException(
        message: response.message.isNotEmpty ? response.message : L10n.unexpectedServerError,
        statusCode: response.code,
        errorCode: response.errorCode,
      );
    }
    return response.message;
  }

  @override
  Future<QuickSpecialistsResponseModel> getQuickRequestSpecialists(
      int requestId, int cashierId) async {
    final response = await _call<QuickSpecialistsResponseModel>(
      url: ApiEndpoints.quickRequestSpecialists(requestId),
      method: 'GET',
      parse: (json) => QuickSpecialistsResponseModel(
        data: parseQuickSpecialistsData(json),
      ),
    );
    return response.dataOrThrow;
  }

  // @override
  // Future<QuickRequestModel> getQuickRequestDetails(
  //     int requestId, int cashierId) async {
  //   final response = await _apiClient.request<QuickRequestModel>(
  //     url: ApiEndpoints.quickRequestDetails(requestId),
  //     method: 'GET',
  //     queryParameters: {'cashier_id': cashierId},
  //     fromJsonT: QuickRequestModel.fromJson,
  //   );
  //   return response.dataOrThrow;
  // }
  //
  // @override
  // Future<QuickSpecialistsResponseModel> getQuickRequestSpecialists(
  //     int requestId, int cashierId) async {
  //   final response = await _apiClient.request<QuickSpecialistsResponseModel>(
  //     url: ApiEndpoints.quickRequestSpecialists(requestId),
  //     method: 'GET',
  //     queryParameters: {'cashier_id': cashierId},
  //     fromJsonT: QuickSpecialistsResponseModel.fromJson,
  //   );
  //   return response.dataOrThrow;
  // }
  //
  // @override
  // Future<String> sendOffer({
  //   required int requestId,
  //   required int cashierId,
  //   required num price,
  //   required int employeeId,
  //   required String startsAt,
  // }) async {
  //   final response = await _apiClient.request<dynamic>(
  //     url: ApiEndpoints.quickRequestOffers(requestId),
  //     method: 'POST',
  //     data: {
  //       'cashier_id': cashierId,
  //       'price': price,
  //       'employee_id': employeeId,
  //       'starts_at': startsAt,
  //     },
  //   );
  //   return _messageOrThrow(response);
  // }
  //
  // @override
  // Future<String> withdrawOffer(int requestId, int cashierId) async {
  //   final response = await _apiClient.request<dynamic>(
  //     url: ApiEndpoints.quickRequestOffers(requestId),
  //     method: 'DELETE',
  //     data: {'cashier_id': cashierId},
  //   );
  //   return _messageOrThrow(response);
  // }
  //
  // @override
  // Future<String> ignoreRequest(int requestId, int cashierId) async {
  //   final response = await _apiClient.request<dynamic>(
  //     url: ApiEndpoints.quickRequestIgnore(requestId),
  //     method: 'POST',
  //     data: {'cashier_id': cashierId},
  //   );
  //   return _messageOrThrow(response);
  // }
  //
  // /// Action endpoints may answer without a `data` payload, so success is
  // /// judged by the `status` flag and the server message is returned.
  // String _messageOrThrow(BaseResponse<dynamic> response) {
  //   if (response.success) return response.message;
  //   throw ServerException(
  //     message: response.message.isNotEmpty ? response.message : L10n.unexpectedServerError,
  //     statusCode: response.code,
  //   );
  // }
}