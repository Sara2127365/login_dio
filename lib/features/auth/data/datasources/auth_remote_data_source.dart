import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:login_dio/features/auth/data/services/auth_services.dart';

import '../../../../core/error/exceptions.dart';
import '../models/login_request_model.dart';
import '../models/user_model.dart';

/// Contract for remote authentication data operations.
abstract interface class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});
}

/// Delegates API calls to [AuthService] and translates [DioException] to [ServerException].
@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthService _authService;

  const AuthRemoteDataSourceImpl(this._authService);

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      return await _authService.login(
        LoginRequestModel(email: email, password: password),
      );
    } on DioException catch (e) {
      final responseData = e.response?.data;
      final serverMessage = responseData is Map<String, dynamic>
          ? responseData['message'] as String?
          : null;

      throw ServerException(
        serverMessage ?? e.message ?? 'Network request failed.',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
