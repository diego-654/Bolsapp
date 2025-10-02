import 'package:dio/dio.dart';
import 'package:sab_bolsapp/constants/environment.dart';
import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

class ApiCorebit {
  final Dio _dioBase = Dio(BaseOptions(baseUrl: Environment.urlCorebit));

  InterceptorsWrapper interceptor = InterceptorsWrapper();

  ApiCorebit() {
    interceptor = InterceptorsWrapper(
      onRequest: (options, handler) async {
        final String? tokenCorebit = await StorageService.get<String>(
          StorageKeys.tokenCorebit,
        );

        // // print('tokenCorebit: ${tokenCorebit ?? 'No hay token'}');

        options.headers['Authorization'] = 'Bearer $tokenCorebit';

        return handler.next(options);
      },
    );

    _dioBase.interceptors.add(interceptor);
  }

  Future<Response> get(
    String path, {
    bool withToken = true,
    Map<String, dynamic>? queryParameters,
  }) async {
    if (!withToken) {
      _dioBase.interceptors.remove(interceptor);
    }
    return _dioBase.get(path, queryParameters: queryParameters);
  }

  Future<Response> delete(
    String path, {
    bool withToken = true,
    Map<String, dynamic>? queryParameters,
  }) async {
    if (!withToken) {
      _dioBase.interceptors.remove(interceptor);
    }
    return _dioBase.delete(path, queryParameters: queryParameters);
  }

  Future<Response> post(String path,
      {required Object data, bool withToken = true}) async {
    if (!withToken) {
      _dioBase.interceptors.remove(interceptor);
    }
    return _dioBase.post(path, data: data);
  }

  Future<Response> put(String path,
      {required Object data, bool withToken = true}) async {
    if (!withToken) {
      _dioBase.interceptors.remove(interceptor);
    }
    return _dioBase.put(path, data: data);
  }

  Future<Response> download(String urlPath, String fullPath,
      {bool withToken = true}) async {
    if (!withToken) {
      _dioBase.interceptors.remove(interceptor);
    }
    return _dioBase.download(
      urlPath,
      fullPath,
      options: Options(
        responseType: ResponseType.bytes,
      ),
    );
  }
}
