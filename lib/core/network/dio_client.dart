import 'dart:developer' as developer;

import 'package:dio/dio.dart';

import 'api_endpoints.dart';

class DioClient {
  DioClient._internal() : _dio = _create();

  static final DioClient instance = DioClient._internal();

  final Dio _dio;

  Dio get client => _dio;

  static Dio _create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Content-Type': 'application/json'},
        responseType: ResponseType.json,
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          developer.log(
            '${options.method} ${options.uri}',
            name: 'dio.request',
          );
          return handler.next(options);
        },
        onResponse: (response, handler) {
          developer.log(
            '${response.statusCode} ${response.requestOptions.uri}',
            name: 'dio.response',
          );
          return handler.next(response);
        },
        onError: (error, handler) {
          developer.log(
            '${error.response?.statusCode} ${error.requestOptions.uri} '
            '${error.message}',
            name: 'dio.error',
            error: error,
          );
          return handler.next(error);
        },
      ),
    );

    return dio;
  }
}
