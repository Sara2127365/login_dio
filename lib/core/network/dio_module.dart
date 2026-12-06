import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:login_dio/core/constants/api_constant.dart';

import 'api_interceptor.dart';

/// Injectable module providing configured network dependencies.
@module
abstract class NetworkModule {
  @lazySingleton
  Dio dio(ApiInterceptor apiInterceptor) {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstant.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );
    dio.interceptors.add(apiInterceptor);

    return dio;
  }
}
