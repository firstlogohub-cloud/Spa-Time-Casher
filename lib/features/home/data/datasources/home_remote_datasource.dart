// import 'package:injectable/injectable.dart';
//
// import '../../../../core/constants/api_endpoints.dart';
// import '../../../../core/models/success_message_model/success_message_model.dart';
// import '../../../../core/network/api_client.dart';
// import '../../../../core/network/base_response.dart';
// import '../../../../core/network/error/app_exception.dart';
// import '../models/home_data_model.dart';
//
// abstract class HomeRemoteDataSource {
//   Future<HomeDataModel> getHomeData(int centerId);
//   Future<SuccessMessageModel> setOnlineCenter(int centerId);
//   Future<SuccessMessageModel> setOfflineCenter(int centerId);
// }
//
// @LazySingleton(as: HomeRemoteDataSource)
// class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
//   final ApiClient _apiClient;
//
//   HomeRemoteDataSourceImpl(this._apiClient);
//
//   @override
//   Future<HomeDataModel> getHomeData(int centerId) async {
//     final response = await _apiClient.request<HomeDataModel>(
//       url: ApiEndpoints.getHomeData,
//       method: 'GET',
//       queryParameters: {'center_id': centerId},
//       fromJsonT: HomeDataModel.fromJson,
//     );
//
//     if (!response.isEffectiveSuccess) {
//       throw ServerException(
//         message: response.message.isNotEmpty
//             ? response.message
//             : 'Failed to load home data',
//       );
//     }
//
//     return
//       // response.data;
//       // //HomeDataModel.fromJson(Map<String, dynamic>.from(response.data));
//       //
//       _mapHomeResponseToModel(response.data);
//   }
//
//
//
//   @override
//   Future<SuccessMessageModel> setOfflineCenter(int centerId) async {
//     final response = await _apiClient.request<SuccessMessageModel>(
//       url: ApiEndpoints.setOfflineCenter,
//       method: 'POST',
//       data: {'center_id': centerId},
//       fromJsonT: SuccessMessageModel.fromJson,
//     );
//
//     if (!response.isEffectiveSuccess) {
//       throw ServerException(
//         message: response.message.isNotEmpty
//             ? response.message
//             : 'Failed to set offline center',
//       );
//     }
//
//     return _mapSuccessMessageResponse(response);
//   }
//
//   @override
//   Future<SuccessMessageModel> setOnlineCenter(int centerId) async {
//     final response = await _apiClient.request<SuccessMessageModel>(
//       url: ApiEndpoints.setOnlineCenter,
//       method: 'POST',
//       data: {'center_id': centerId},
//       fromJsonT: SuccessMessageModel.fromJson,
//     );
//
//     if (!response.isEffectiveSuccess) {
//       throw ServerException(
//         message: response.message.isNotEmpty
//             ? response.message
//             : 'Failed to set online center',
//       );
//     }
//
//     return _mapSuccessMessageResponse(response);
//   }
// }
// HomeDataModel _mapHomeResponseToModel(dynamic raw) {
//   if (raw == null) {
//     throw ServerException(message: 'No home data received');
//   }
//
//   if (raw is HomeDataModel) {
//     return raw;
//   }
//
//   if (raw is Map) {
//     return HomeDataModel.fromJson(Map<String, dynamic>.from(raw));
//   }
//
//   throw ServerException(message: 'Unexpected home data format');
// }
//
// SuccessMessageModel _mapSuccessMessageResponse(
//   BaseResponse<SuccessMessageModel> response,
// ) {
//   final data = response.data;
//   if (data != null) return data;
//
//   if (response.message.isNotEmpty || response.code != null) {
//     return SuccessMessageModel(
//       message: response.message,
//       code: response.code,
//     );
//   }
//
//   throw ServerException(message: 'No response received');
// }
import 'package:injectable/injectable.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/models/success_message_model/success_message_model.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/base_response.dart';
import '../models/home_data_model.dart';

abstract class HomeRemoteDataSource {
  Future<HomeDataModel> getHomeData(int centerId);
  Future<SuccessMessageModel> setOnlineCenter(int centerId);
  Future<SuccessMessageModel> setOfflineCenter(int centerId);
}

@LazySingleton(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final ApiClient _apiClient;

  HomeRemoteDataSourceImpl(this._apiClient);

  @override
  Future<HomeDataModel> getHomeData(int centerId) async {
    final response = await _apiClient.request<HomeDataModel>(
      url: ApiEndpoints.getHomeData,
      method: 'GET',
      queryParameters: {'center_id': centerId},
      fromJsonT: HomeDataModel.fromJson,
    );
    return response.dataOrThrow;
  }

  @override
  Future<SuccessMessageModel> setOnlineCenter(int centerId) async {
    final response = await _apiClient.request<SuccessMessageModel>(
      url: ApiEndpoints.setOnlineCenter,
      method: 'POST',
      data: {'center_id': centerId},
      fromJsonT: SuccessMessageModel.fromJson,
    );
    return response.dataOrThrow;
  }

  @override
  Future<SuccessMessageModel> setOfflineCenter(int centerId) async {
    final response = await _apiClient.request<SuccessMessageModel>(
      url: ApiEndpoints.setOfflineCenter,
      method: 'POST',
      data: {'center_id': centerId},
      fromJsonT: SuccessMessageModel.fromJson,
    );
    return response.dataOrThrow;
  }
}