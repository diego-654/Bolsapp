import 'package:dio/dio.dart';
import 'package:sab_bolsapp/constants/environment.dart';

class ApiEECC {
  final Dio _dioBase = Dio(BaseOptions(baseUrl: Environment.urlEECC));

  Future<Response> post(
    String path, {
    required Object data,
  }) async {
    return _dioBase.post(path, data: data);
  }
}
