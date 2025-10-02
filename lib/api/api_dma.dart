import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:sab_bolsapp/constants/environment.dart';

class ApiDma {
  final Dio _dioBase = Dio(BaseOptions(baseUrl: Environment.urlDMA));

  InterceptorsWrapper interceptor = InterceptorsWrapper();

  ApiDma() {
    interceptor = InterceptorsWrapper(
      onRequest: (options, handler) async {
        options.headers['Content-Type'] = 'application/x-www-form-urlencoded';
        options.headers['Authorization'] =
            'Basic ${base64Encode(utf8.encode('USPRSAB14:N6E358G5DX'))}';

        // print('Basic ${base64Encode(utf8.encode('USPRSAB14:N6E358G5DX'))}');

        return handler.next(options);
      },
    );

    _dioBase.interceptors.add(interceptor);
  }

  Future<Response> postOauth(String path, {required Object data}) async {
    return _dioBase.post(path, data: data);
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return _dioBase.get(path, queryParameters: queryParameters);
  }

  Future<Response> post(String path, {required Object data}) async {
    return _dioBase.post(path, data: data);
  }
}
