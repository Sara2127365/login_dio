// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:login_dio/core/network/api_interceptor.dart' as _i605;
import 'package:login_dio/core/network/dio_module.dart' as _i37;
import 'package:login_dio/features/auth/data/datasources/auth_remote_data_source.dart'
    as _i684;
import 'package:login_dio/features/auth/data/mappers/user_mapper.dart' as _i384;
import 'package:login_dio/features/auth/data/repositories/auth_repository_impl.dart'
    as _i415;
import 'package:login_dio/features/auth/data/services/auth_services.dart'
    as _i221;
import 'package:login_dio/features/auth/domain/repositories/auth_repository.dart'
    as _i46;
import 'package:login_dio/features/auth/domain/usecases/login_usecase.dart'
    as _i241;
import 'package:login_dio/features/auth/presentation/cubit/login_cubit.dart'
    as _i825;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final networkModule = _$NetworkModule();
    gh.lazySingleton<_i605.ApiInterceptor>(() => _i605.ApiInterceptor());
    gh.lazySingleton<_i384.UserMapper>(() => const _i384.UserMapper());
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dio(gh<_i605.ApiInterceptor>()),
    );
    gh.lazySingleton<_i221.AuthService>(
      () => _i221.AuthServiceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i684.AuthRemoteDataSource>(
      () => _i684.AuthRemoteDataSourceImpl(gh<_i221.AuthService>()),
    );
    gh.lazySingleton<_i46.AuthRepository>(
      () => _i415.AuthRepositoryImpl(
        gh<_i684.AuthRemoteDataSource>(),
        gh<_i384.UserMapper>(),
      ),
    );
    gh.factory<_i241.LoginUseCase>(
      () => _i241.LoginUseCase(gh<_i46.AuthRepository>()),
    );
    gh.factory<_i825.LoginCubit>(
      () => _i825.LoginCubit(gh<_i241.LoginUseCase>()),
    );
    return this;
  }
}

class _$NetworkModule extends _i37.NetworkModule {}
