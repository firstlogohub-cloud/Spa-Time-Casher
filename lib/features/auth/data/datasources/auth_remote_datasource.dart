import 'package:injectable/injectable.dart';
import 'package:spatime_cashier/core/network/base_response.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/localization/l10n.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/error/app_exception.dart';
import '../model/login_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponseModel> login({
    required String username,
    required String password,
  });
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSourceImpl(this._apiClient);

  @override
  Future<LoginResponseModel> login({
    required String username,
    required String password,
  }) async {
    final response = await _apiClient.request<LoginResponseModel>(
      url: ApiEndpoints.loginCashier,
      method: 'POST',
      data: {
        'username': username,
        'password': password,
      },
      fromJsonT: LoginResponseModel.fromJson
      //      {
      //   final Map<String, dynamic> mappedJson = Map.from(json);
      //   if (!mappedJson.containsKey('token') && mappedJson.containsKey('access_token')) {
      //     mappedJson['token'] = mappedJson['access_token'];
      //   }
      //   if (!mappedJson.containsKey('username') && mappedJson.containsKey('name')) {
      //     mappedJson['username'] = mappedJson['name'];
      //   }
      //   if (!mappedJson.containsKey('refreshToken') && mappedJson.containsKey('refresh_token')) {
      //     mappedJson['refreshToken'] = mappedJson['refresh_token'];
      //   }
      //   return LoginResponseModel.fromJson(mappedJson);
      // },
    );
    //
    // if (!response.success) {
    //   throw ServerException(message: response.message.isNotEmpty ? response.message : L10n.loginError);
    // }
    //
    // if (response.data == null) {
    //   throw ServerException(message: L10n.userDataNotFound);
    // }

    return response.dataOrThrow;
  }
}
