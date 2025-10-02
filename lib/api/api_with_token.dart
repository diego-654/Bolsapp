import 'package:dio/dio.dart';
import 'package:sab_bolsapp/constants/environment.dart';
import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

class ApiWithToken {
  final Dio _dioBase = Dio(BaseOptions(baseUrl: Environment.urlBaseWithToken));

  InterceptorsWrapper interceptor = InterceptorsWrapper();

  ApiWithToken() {
    interceptor = InterceptorsWrapper(
      onRequest: (options, handler) async {
        final bool isAuth = await AuthService().verifyAuth();

        if (!isAuth) {
          AuthService.logout();
          // Si el token es inválido o no hay autenticación, cancelamos la petición
          return handler.reject(
            DioException(
                requestOptions: options,
                response: Response(
                  requestOptions: options,
                  statusCode: 401,
                  statusMessage: 'Unauthorized',
                  data: {'message': 'Por favor, inicia sesión nuevamente.'},
                )),
          );
        }

        final String? tokenSab = await StorageService.get<String>(
          StorageKeys.tokenSab,
        );

        options.headers['Content-Type'] = 'application/json';
        options.headers['Authorization'] = 'Bearer $tokenSab';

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

  Future<Response> post(
    String path, {
    required Object data,
    bool withToken = true,
  }) async {
    if (!withToken) {
      _dioBase.interceptors.remove(interceptor);
    }
    return _dioBase.post(path, data: data);
  }

  Future<Response> getDescargas(
    String path, {
    bool withToken = true,
    Map<String, dynamic>? queryParameters,
  }) async {
    if (!withToken) {
      _dioBase.interceptors.remove(interceptor);
    }
    return _dioBase.get(
      path,
      queryParameters: queryParameters,
      options: Options(
        responseType: ResponseType.bytes,
      ),
    );
  }

  Future<Response> download(
    String path,
    String fullPath, {
    bool withToken = true,
    Map<String, dynamic>? queryParameters,
  }) async {
    if (!withToken) {
      _dioBase.interceptors.remove(interceptor);
    }
    return _dioBase.download(
      path,
      fullPath,
      queryParameters: queryParameters,
      options: Options(
        responseType: ResponseType.bytes,
      ),
    );
  }
}
