import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Accept'] = 'application/json';
    options.headers['Content-Type'] = 'application/json';

    if (kDebugMode) {
      log(
        'baseUrl: ${options.baseUrl}\n'
        'url: ${options.method} ${options.uri}\n'
        'body: ${_formatBody(options.data)}',
        name: 'DIO REQUEST',
      );
    }

    super.onRequest(options, handler);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (kDebugMode) {
      log(
        'baseUrl: ${response.requestOptions.baseUrl}\n'
        'url: ${response.statusCode} ${response.requestOptions.uri}\n'
        'response: ${_formatBody(response.data)}',
        name: 'DIO RESPONSE',
      );
    }

    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      log(
        'baseUrl: ${err.requestOptions.baseUrl}\n'
        'url: ${err.response?.statusCode} ${err.requestOptions.uri}\n'
        'error: ${err.message}\n'
        'response: ${_formatBody(err.response?.data)}',
        name: 'DIO ERROR',
      );
    }

    super.onError(err, handler);
  }

  String _formatBody(dynamic data) {
    if (data == null) return 'null';
    if (data is String) return data;
    try {
      return const JsonEncoder.withIndent('  ').convert(data);
    } catch (_) {
      return data.toString();
    }
  }
}
