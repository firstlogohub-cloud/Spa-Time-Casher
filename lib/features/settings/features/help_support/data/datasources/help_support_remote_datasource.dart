import 'package:injectable/injectable.dart';
import '../../../../../../core/constants/api_endpoints.dart';
import '../../../../../../core/network/api_client.dart';
import '../../../../../../core/network/base_response.dart';
import '../../../../../../core/models/success_message_model/success_message_model.dart';

abstract class HelpSupportRemoteDatasource {
  Future<SuccessMessageModel> deleteAccount(int cashierId);
}

@LazySingleton(as: HelpSupportRemoteDatasource)
class HelpSupportRemoteDatasourceImpl implements HelpSupportRemoteDatasource {
  final ApiClient _apiClient;

  HelpSupportRemoteDatasourceImpl(this._apiClient);

  @override
  Future<SuccessMessageModel> deleteAccount(int cashierId) async {
    final response = await _apiClient.request<SuccessMessageModel>(
      url: ApiEndpoints.deleteCashierAccount,
      method: 'POST',
      data: {'cashier_id': cashierId},
      fromJsonT: SuccessMessageModel.fromJson,
    );
    return response.dataOrThrow;
  }
}
