import 'package:dio/dio.dart';
import 'package:sab_bolsapp/api/api_corebit.dart';
import 'package:sab_bolsapp/api/api_dma.dart';
import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/data_historica_internacional.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/data_historica_nacional.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/horario_dma_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/indicador_valor_corebit_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/lineas_profundidad_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/ordenes_historicas_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/enviar_orden_bvl_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/anular_orden_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/modificar_orden_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/ordenes_vigentes_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

final apiCorebit = ApiCorebit();
final apiDma = ApiDma();

class BolsappNegociacionService {
  static Future<IndicadorValorCorebitResponse> getIndicadorValorCorebit({
    required String valor,
  }) async {
    Map<String, dynamic> form = {"valor": valor, "tipoBusqueda": 'S'};
    try {
      final response = await ApiCorebit()
          .get('/marketdata/api/Quote/GetByValor', queryParameters: form);

      return IndicadorValorCorebitResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener los indicadores.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<LineasProfundidadResponse> getLineasProfundidad({
    required String valor,
  }) async {
    Map<String, dynamic> form = {"valor": valor};
    try {
      final response = await ApiCorebit()
          .get('/marketdata/api/Book/GetPropuesta', queryParameters: form);

      return LineasProfundidadResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener las lineas de profundidad.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<OrdenesHistoricasResponse> getOrdenesHistoricas({
    required String codcliente,
  }) async {
    Map<String, dynamic> form = {"flag": 'H', "codcliente": codcliente};
    try {
      final response = await apiDma.get('/findOrdenes', queryParameters: form);

      return OrdenesHistoricasResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener las ordenes.', e,
          mensajeServicio: true);
      throw ServiceException(errorMessage);
    }
  }

  static Future<OrdenesVigentesResponse> getOrdenesVigentesLocal({
    required String codcliente,
  }) async {
    Map<String, dynamic> form = {"usuario": codcliente};
    try {
      final response = await ApiCorebit()
          .get('/ordermng/api/Order/OrdmngGetDaily', queryParameters: form);

      return OrdenesVigentesResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener las ordenes vigentes.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<OrdenesVigentesResponse> getOrdenesVigentesInternational({
    required String codcliente,
  }) async {
    Map<String, dynamic> form = {"usuario": codcliente};
    try {
      final response = await ApiCorebit().get(
          '/international/ordermng/api/Order/OrdmngGetDaily',
          queryParameters: form);

      return OrdenesVigentesResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener las ordenes vigentes.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<AnularOrdenResponse> anularOrdenNacional({
    required String codUUID,
  }) async {
    Map<String, dynamic> form = {"status": 'C'};
    try {
      final response = await ApiCorebit().delete(
          '/ordermng/api/Order/TransactionCancelar/$codUUID?status=C',
          queryParameters: form);

      return AnularOrdenResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al anular la orden.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<AnularOrdenResponse> anularOrdenInternacional({
    required String nord11,
    required String codUUID,
    required String numOrden,
  }) async {
    try {
      final response = await ApiCorebit().delete(
          '/international/ordermng/api/Order/TransactionCancelar/$codUUID,$nord11,$numOrden');

      return AnularOrdenResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al anular la orden.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<HorarioDmaResponse> horarioDMALocal() async {
    try {
      final response = await ApiWithToken().get('/api/utils/horarioDMA');

      return HorarioDmaResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<HorarioDmaResponse> horarioDMAInternacional() async {
    try {
      final response =
          await ApiWithToken().get('/api/utils/horarioDMAInternacional');

      return HorarioDmaResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<ModificarOrdenResponse> modificarOrdenNacional({
    required String numOrden,
    required String clOrdID,
    required String orderId,
    required String fecSys,
    required String cantidad,
    required String precio,
    required String tipoVigencia,
    required double precDisparo,
    required String visible,
    required String fechaVenc,
  }) async {
    Map<String, dynamic> form = {
      "numOrden": numOrden,
      "clOrdID": clOrdID,
      "orderId": orderId,
      "fecSys": fecSys,
      "cantidad": cantidad,
      "precio": precio,
      "tipoVigencia": tipoVigencia,
      "precDisparo": precDisparo,
      "visible": visible,
      "fechaVenc": fechaVenc,
    };
    try {
      final response =
          await ApiCorebit().put('/ordermng/api/Order/UpdateOrder', data: form);

      return ModificarOrdenResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al modificar la orden.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<ModificarOrdenResponse> modificarOrdenInternacional({
    required String numOrden,
    required String clOrdID,
    required String orderId,
    required String fecSys,
    required String cantidad,
    required String precio,
    required String tipoVigencia,
    required double precDisparo,
    required String visible,
    required String fechaVenc,
  }) async {
    Map<String, dynamic> form = {
      "numOrden": numOrden,
      "clOrdID": clOrdID,
      "orderId": orderId,
      "fecSys": fecSys,
      "cantidad": cantidad,
      "precio": precio,
      "tipoVigencia": tipoVigencia,
      "precDisparo": precDisparo,
      "visible": visible,
      "fechaVenc": fechaVenc,
    };
    try {
      final response = await ApiCorebit()
          .put('/international/ordermng/api/Order/UpdateOrder', data: form);

      return ModificarOrdenResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al modificar la orden.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<EnviarOrdenBvlResponse> enviarOrdenBVL({
    required String orderID,
    required String clOrdID,
    required String cliPartyId,
    required String valor,
    required String comVen,
    required String fecCreacion,
    required String cantidad,
    required String tipOrden,
    required String precio,
    required String tipoVigencia,
    required String fecVencimiento,
    required String usuario,
    required String moneda,
  }) async {
    Map<String, dynamic> form = {
      "orderID": orderID,
      "clOrdID": clOrdID,
      "cliPartyId": cliPartyId,
      "valor": valor,
      "comVen": comVen,
      "fecCreacion": fecCreacion,
      "cantidad": cantidad,
      "tipOrden": tipOrden,
      "precio": precio,
      "tipoVigencia": tipoVigencia,
      "fecVencimiento": fecVencimiento,
      "usuario": usuario,
      "moneda": moneda,
    };
    try {
      final response = await ApiCorebit()
          .post('/ordermng/api/Order/EnviarOrdenBVL', data: form);

      return EnviarOrdenBvlResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al enviar la orden.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<EnviarOrdenBvlResponse> enviarOrdenBVLInternacional({
    required String orderID,
    required String clOrdID,
    required String cliPartyId,
    required String securityId,
    required String valor,
    required String comVen,
    required String fecCreacion,
    required String cantidad,
    required String tipOrden,
    required String precio,
    required String tipoVigencia,
    required String fecVencimiento,
    required String usuario,
    required String moneda,
  }) async {
    Map<String, dynamic> form = {
      "orderID": orderID,
      "clOrdID": clOrdID,
      "cliPartyId": cliPartyId,
      "securityID": securityId,
      "valor": valor,
      "comVen": comVen,
      "fecCreacion": fecCreacion,
      "cantidad": cantidad,
      "tipOrden": tipOrden,
      "precio": precio,
      "tipoVigencia": tipoVigencia,
      "fecVencimiento": fecVencimiento,
      "usuario": usuario,
      "moneda": moneda,
    };
    try {
      final response = await ApiCorebit()
          .post('/international/ordermng/api/Order/EnviarOrdenBVL', data: form);

      // print(response);

      return EnviarOrdenBvlResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al enviar la orden.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<DataHistoryNacionalResponse> getDataHistoryNacional({
    required String valor,
    required String fromDate,
    required String toDate,
    required String resolution,
  }) async {
    Map<String, dynamic> queryParameters = {
      "symbol": valor,
      "desde": fromDate,
      "hasta": toDate,
      "resolucion": resolution,
    };
    try {
      final response = await ApiCorebit().get(
          '/marketdata/api/Quote/GetHistoryByResolution',
          queryParameters: queryParameters);

      return DataHistoryNacionalResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener el historial por resolución.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<DataHistoryInternacionalResponse> getDataHistoryInternacional({
    required String symbol,
    required String resolution,
    required int fromDate,
    required int toDate,
  }) async {
    Map<String, dynamic> queryParameters = {
      "symbol": symbol,
      "resolution": resolution,
      "from": fromDate,
      "to": toDate,
      "token": "ctvve0pr01ql96gph3r0ctvve0pr01ql96gph3rg",
    };
    try {
      final response = await Dio().get('https://finnhub.io/api/v1/stock/candle',
          queryParameters: queryParameters);

      return DataHistoryInternacionalResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener los datos de la vela del stock.', e);
      throw ServiceException(errorMessage);
    }
  }
}
