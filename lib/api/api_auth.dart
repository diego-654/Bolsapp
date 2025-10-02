// import 'package:dio/dio.dart';
// import 'dart:convert';
// import 'package:sab_bolsapp/constants/environment.dart';

// class ApiAuth {
//   final Dio _dioBaseOauth = Dio(BaseOptions(baseUrl: Environment.urlBaseOauth));

//   InterceptorsWrapper interceptor = InterceptorsWrapper();

//   ApiAuth() {
//     interceptor = InterceptorsWrapper(
//       onRequest: (options, handler) async {
//         options.headers['Content-Type'] = 'application/x-www-form-urlencoded';
//         options.headers['Authorization'] =
//             'Basic ${base64Encode(utf8.encode('webclient:GyjwgHCsap'))}';

//         return handler.next(options);
//       },
//     );

//     _dioBaseOauth.interceptors.add(interceptor);
//   }

//   Future<Response> postOauth(String path, {required Object data}) async {
//     return _dioBaseOauth.post(path, data: data);
//   }
// }
