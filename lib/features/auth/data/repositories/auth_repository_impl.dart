import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:login_dio/features/auth/domain/repositories/auth_repository.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/user_entity.dart';

import '../datasources/auth_remote_data_source.dart';
import '../mappers/user_mapper.dart';

/// Concrete [AuthRepository] bridging [AuthRemoteDataSource] and domain entities via [UserMapper].
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final UserMapper _userMapper;

  const AuthRepositoryImpl(this._remoteDataSource, this._userMapper);

  @override
  Future<Result<UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final userModel = await _remoteDataSource.login(
        email: email,
        password: password,
      );
      return Success(_userMapper.toEntity(userModel));
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message));
    } catch (e, stackTrace) {
      if (kDebugMode) {
        log(
          'Unexpected login error: $e',
          name: 'AUTH REPO',
          error: e,
          stackTrace: stackTrace,
        );
      }
      return Error(ServerFailure('Unexpected error: $e'));
    }
  }
}
