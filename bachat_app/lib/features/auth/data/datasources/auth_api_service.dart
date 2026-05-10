import 'package:bachat_app/core/network/api_client.dart';
import 'package:bachat_app/features/auth/data/models/user_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthApiService {
  AuthApiService(this._apiClient);

  final ApiClient _apiClient;

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    // TODO: Replace the demo response with the real endpoint when available.
    // final response = await _apiClient.dio.post<Map<String, dynamic>>(
    //   '/auth/login',
    //   data: {'email': email, 'password': password},
    // );
    // return UserModel.fromJson(response.data ?? <String, dynamic>{});

    final baseUrl = _apiClient.dio.options.baseUrl;
    await Future<void>.delayed(const Duration(milliseconds: 600));

    if (email.isEmpty || password.isEmpty) {
      throw DioException(
        requestOptions: RequestOptions(path: '/auth/login'),
        message: 'Email and password are required',
      );
    }

    return UserModel(
      id: baseUrl.contains('staging') ? 'staging-demo-user' : 'demo-user',
      name: 'Demo User',
      email: email,
      token: 'demo-token',
    );
  }
}
