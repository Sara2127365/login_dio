import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:login_dio/core/constants/api_constant.dart';

import '../models/login_request_model.dart';
import '../models/user_model.dart';

abstract interface class AuthService {
  Future<UserModel> login(LoginRequestModel request);
}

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

    if (data['status'] == false || data['success'] == false) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        message: data['message']?.toString() ?? 'Login failed.',
      );
    }

    return UserModel.fromJson(_extractUserJson(data));
  }

  Map<String, dynamic> _extractUserJson(Map<String, dynamic> raw) {
    final container = raw['data'] is Map<String, dynamic>
        ? raw['data'] as Map<String, dynamic>
        : raw;

    final userMap = container['user'] is Map<String, dynamic>
        ? container['user'] as Map<String, dynamic>
        : container;

    final rawId = userMap['id'] ?? container['id'] ?? raw['id'];
    final rawEmail = userMap['email'] ?? container['email'];
    final rawName =
        userMap['name'] ??
        userMap['username'] ??
        userMap['full_name'] ??
        container['name'];
    final rawToken =
        container['token'] ??
        container['access_token'] ??
        container['accessToken'] ??
        raw['token'] ??
        raw['access_token'] ??
        raw['accessToken'] ??
        userMap['token'] ??
        userMap['access_token'] ??
        userMap['accessToken'];

    if (rawId == null && rawEmail == null && rawToken == null) {
      throw FormatException(
        'Unexpected login response keys: ${raw.keys.join(', ')}',
      );
    }

    return <String, dynamic>{
      'id': (rawId ?? '').toString(),
      'email': (rawEmail ?? '').toString(),
      'name': (rawName ?? '').toString(),
      'token': (rawToken ?? '').toString(),
    };
  }
}
