import 'package:injectable/injectable.dart';

import '../../../../../../core/constants/api_endpoints.dart';
import '../../../../../../core/network/api_client.dart';
import '../../../../../../core/network/base_response.dart';
import '../models/previous_bookings_response_model/previous_bookings_response_model.dart';

  abstract class PreviousBookingsRemoteDatasource {
  // Future<SuccessMessageModel> setOnlineOfflineEmployee(
  //     int employeeId, int status);
  //
   Future<PreviousBookingsResponseModel> fetchPreviousBookings(int centerId);
  //
  // Future<SetEmployeeScheduleResponseModel> setEmployeeSchedule({
  //   required int centerId,
  //   required int employeeId,
  //   required int shiftId,
  //   required String schedule,
  // });
  //  Future<EmployeeScheduleResponseModel> fetchEmployeeSchedule(int employeeId);
}

@LazySingleton(as: PreviousBookingsRemoteDatasource)
class PreviousBookingsRemoteDatasourceImpl implements PreviousBookingsRemoteDatasource {
  final ApiClient _apiClient;

  PreviousBookingsRemoteDatasourceImpl(this._apiClient);

  @override
  Future<PreviousBookingsResponseModel> fetchPreviousBookings(int centerId) async{
    final response = await _apiClient.request<PreviousBookingsResponseModel>(
          url: ApiEndpoints.getPreviousBookings,
          method: 'GET',
          queryParameters: {'center_id': centerId},
          fromJsonT: PreviousBookingsResponseModel.fromJson,
        );

        return response.dataOrThrow;
  }


}
