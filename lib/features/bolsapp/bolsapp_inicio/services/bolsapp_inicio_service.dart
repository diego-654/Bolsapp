import 'dart:async';

import 'package:dio/dio.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:sab_bolsapp/api/api_corebit.dart';
import 'package:sab_bolsapp/api/api_dma.dart';
import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/find_cartera_val_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/find_saldo_dinero_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/listado_valores_internacional_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/terminos_bolsapp_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/buscar_pass_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/login_corebit_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/listado_valores_local_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/indice_evolucion_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/obtener_comisiones_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

final apiCorebit = ApiCorebit();
final apiDma = ApiDma();
final apiWithToken = ApiWithToken();

class BolsappInicioService {
  
  BolsappInicioService();

  static Future<InfoLoginCorebit?> getinfoLoginCorebit() async {
    try {
      final Map<String, dynamic>? infoLoginCorebitStorage =
          await StorageService.get<Map<String, dynamic>>(
        StorageKeys.infoLoginCorebit,
      );
      if (infoLoginCorebitStorage == null) return null;

      return InfoLoginCorebit.fromJson(infoLoginCorebitStorage);
    } catch (e) {
      return null;
    }
  }

  Future<bool> verifyAuthCorebit() async {
    final tokenValido = await verifyTokenCorebit();
    final InfoLoginCorebit? infoLoginCorebit = await getInfoLoginCorebit();

    return tokenValido && infoLoginCorebit != null;
  }

  verifyTokenCorebit() async {
    final String? tokenCorebit = await StorageService.get<String>(
      StorageKeys.tokenCorebit,
    );

    if (tokenCorebit == null) return false;

    Map<String, dynamic> decodedToken = JwtDecoder.decode(tokenCorebit);

    // Obtiene la marca de tiempo de expiración del token
    int expirationTimestamp = decodedToken['exp'];

    // Obtiene la marca de tiempo actual
    int currentTimestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    //si el token es invalido
    if (currentTimestamp >= expirationTimestamp) {
      return false;
    }
    return true;
  }

  static Future<InfoLoginCorebit?> getInfoLoginCorebit() async {
    try {
      final Map<String, dynamic>? infoLoginCorebit =
          await StorageService.get<Map<String, dynamic>>(
        StorageKeys.infoLoginCorebit,
      );
      if (infoLoginCorebit == null) return null;

      return InfoLoginCorebit.fromJson(infoLoginCorebit);
    } catch (e) {
      return null;
    }
  }

  static Future<TerminosBolsappResponse> getTermBolsapp() async {
    try {
      final response = await ApiWithToken().get('/api/utils/terminos_bolsapp');

      return TerminosBolsappResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<BuscarPassResponse> buscarPass({
    required String numeroDocumento,
    required String codigoCliente,
  }) async {
    try {
      Map<String, dynamic> form = {
        "nro_doc": numeroDocumento,
        "cod_cliente": codigoCliente
      };

      final response = await ApiWithToken()
          //.post('/api/authentication/buscar_password', data: form); //er
          .post('/api/authentication/buscar_password_codigo', data: form);

      return BuscarPassResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<LoginCorebitResponse> loginCorebit({
    required String username,
    required String password,
    required String ccli01,
  }) async {
    try {
      Map<String, dynamic> form = {
        "username": username,
        "password": password,
        "ccli01": ccli01,
      };

      final response = await apiCorebit.post('/coreauth/api/auth/login',
          data: form, withToken: false);

      return LoginCorebitResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<ListadoValoresLocalResponse> getListadoValoresLocal({
    required dynamic valor,
    required String? tipoBusqueda,
  }) async {
    Map<String, dynamic> form = {
      "valor": valor,
      "tipoBusqueda": tipoBusqueda,
    };
    try {
      final response = await ApiCorebit()
          .get('/marketdata/api/Quote/GetByValor', queryParameters: form);

      return ListadoValoresLocalResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener los valores.', e,
          mensajeServicio: true);
      throw ServiceException(errorMessage);
    }
  }

  static Future<ValorInternacionalDetails> getValorInternacionalDetails({
    required String symbol,
  }) async {
    try {
      final response = await Dio().get(
        'https://finnhub.io/api/v1/quote',
        queryParameters: {
          'symbol': symbol,
          'token': 'ctvve0pr01ql96gph3r0ctvve0pr01ql96gph3rg',
        },
      );

      return ValorInternacionalDetails.fromJson(response.data);
    } catch (e) {
      // // print('symbol: $symbol');
      // String errorMessage = ErrorService.verificarErrorBase(
      //     'Ocurrió un error al obtener la cotización de la acción.', e);
      rethrow;
    }
  }

  static Future<ListadoValoresInternacionalResponse>
      getListadoValoresInternational({
    required String? busquedaInternacional,
    required int? page,
    required int? itemsPerPage,
  }) async {
    Map<String, dynamic> form = {
      "charSearch": busquedaInternacional,
      "page": page ?? 1,
      "size": itemsPerPage ?? 10,
    };
    try {
      final response = await ApiDma()
          .get('/searchInternationalValue', queryParameters: form);

      // Convertir el mapa en un objeto ListadoValoresInternacionalResponse
      return ListadoValoresInternacionalResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener los valores.', e,
          mensajeServicio: true);
      throw ServiceException(errorMessage);
    }
  }

  static Future<FindSaldoDineroResponse> getSaldoDinero({
    required String? codigoCliente,
  }) async {
    Map<String, dynamic> form = {
      "codcliente": codigoCliente,
    };
    try {
      final response =
          await apiDma.get('/findSaldoDinero', queryParameters: form);

      return FindSaldoDineroResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener los datos.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<FindCarteraValResponse> findCarteraValCustodio({
    required String? codigoCliente,
  }) async {
    Map<String, dynamic> form = {
      "codcliente": codigoCliente,
    };
    try {
      final response =
          await apiDma.get('/findCarteraValCustodio', queryParameters: form);

      return FindCarteraValResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener los datos', e,
          mensajeServicio: true);
      throw ServiceException(errorMessage);
    }
  }

  static Future<IndiceEvolucionResponse> indiceSPBVL({
    required int cantidad,
  }) async {
    try {
      final response = await ApiCorebit()
          .get('/marketdata/api/IndicesEvolucion/GetLastBy/$cantidad');

      return IndiceEvolucionResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener los datos.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<GetComisionesResponse> getComisiones({
    required String? codigoCli,
    required String moneda,
    required String cantidad,
    required double precio,
    required String operacion,
  }) async {
    Map<String, dynamic> form = {
      "codigo": codigoCli,
      "moneda": moneda,
      "cantidad": int.parse(cantidad),
      "precio": precio,
      "operacion": operacion,
    };
    try {
      final response = await ApiDma().get(
        '/getComisionesByCodigo',
        queryParameters: form,
      );

      Map<String, dynamic> formattedResponse = response.data[0];

      return GetComisionesResponse.fromJson(formattedResponse);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener las comisiones.', e);
      throw ServiceException(errorMessage);
    }
  }
}
