import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:login_dio/core/constants/api_constant.dart';

import '../models/login_request_model.dart';
import '../models/user_model.dart';

/// Network service contract for authentication endpoints.
abstract interface class AuthService {
  Future<UserModel> login(LoginRequestModel request);
}

/// Dio-backed implementation of [AuthService].
@LazySingleton(as: AuthService)
class AuthServiceImpl implements AuthService {
  final Dio _dio;

  const AuthServiceImpl(this._dio);

  @override
  Future<UserModel> login(LoginRequestModel request) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiConstant.loginEndpoint,
      data: request.toJson(),
    );

    final data = response.data;
    if (data == null) {
      throw DioException(
        requestOptions: response.requestOptions,
        message: 'Empty response from server.',
      );
    }

    return UserModel.fromJson(data);
  }
}
