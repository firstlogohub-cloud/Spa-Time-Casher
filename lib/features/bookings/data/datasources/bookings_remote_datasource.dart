import 'package:easy_localization/easy_localization.dart';
import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/features/bookings/presentation/widgets/order_card.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/api_response_codes.dart';
import '../../../../core/models/success_message_model/success_message_model.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/base_response.dart';
import '../../../../core/network/error/app_exception.dart';
import '../../../../generated/locale_keys.g.dart';
import '../models/book_details_response_model/booking_details_response_model.dart';
import '../models/today_order_response_model/today_bookings_response_model.dart';

abstract class BookingsRemoteDatasource {
  Future<TodayBookingsResponseModel> getTodayOrders(int centerId);
  Future<BookingDetailsResponseModel> getOrderDetails(int orderId);
  Future<SuccessMessageModel> updateOrderStatus(int orderId, int status);
  Future<SuccessMessageModel> orderCheckCashierCode(int orderId,String cashierCode, int status);
}

@LazySingleton(as: BookingsRemoteDatasource)
class BookingsRemoteDatasourceImpl implements BookingsRemoteDatasource {
  final ApiClient _apiClient;

  BookingsRemoteDatasourceImpl(this._apiClient);

  @override
  Future<TodayBookingsResponseModel> getTodayOrders(int centerId) async {
    final response = await _apiClient.request<TodayBookingsResponseModel>(
      url: ApiEndpoints.getTodayOrder,
      method: 'GET',
      queryParameters: {'center_id': centerId},
      fromJsonT: TodayBookingsResponseModel.fromJson,
    );
    return response.dataOrThrow;
  }

  @override
  Future<BookingDetailsResponseModel> getOrderDetails(int orderId) async {
    final response = await _apiClient.request<BookingDetailsResponseModel>(
      url: ApiEndpoints.getOrderDetails,
      method: 'GET',
      queryParameters: {'order_id': orderId},
      fromJsonT: BookingDetailsResponseModel.fromJson,
    );
    return response.dataOrThrow;
  }

  @override
  Future<SuccessMessageModel> updateOrderStatus(int orderId, int status) async {
    final response = await _apiClient.request<SuccessMessageModel>(
      url: ApiEndpoints.updateOrderStatus,
      method: 'POST',
      data: {'order_id': orderId, 'status': status},
      fromJsonT: SuccessMessageModel.fromJson,
    );
    return response.dataOrThrow;
  }

  @override
  Future<SuccessMessageModel> orderCheckCashierCode(int orderId, String cashierCode, int status) async{
    try {
      final response = await _apiClient.request<SuccessMessageModel>(
        url: ApiEndpoints.updateOrderCashierCode,
        method: 'GET',
        queryParameters: {'order_id': orderId, 'cashier_code': cashierCode, 'status': status},
        fromJsonT: SuccessMessageModel.fromJson,
      );
      return response.dataOrThrow;
    } on AppException catch (e) {
      // The backend sends the word "failed" here. Other endpoints use that word
      // for other errors, so only code 839 from this request means a wrong code.
      // dataOrThrow reports the body's code as the status code.
      final wrongCode = e.apiCode == ApiResponseCodes.wrongCashierCode ||
          e.statusCode == ApiResponseCodes.wrongCashierCode;
      if (!wrongCode) rethrow;
      throw ServerException(
        message: LocaleKeys.error_cashier_code_incorrect.tr(),
        statusCode: e.statusCode,
        errorCode: e.errorCode,
        apiCode: e.apiCode,
      );
    }
  }
}

