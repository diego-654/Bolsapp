import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/models/orden_renta_fija_response.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/models/orden_renta_variable_response.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/models/tipo_ordenes_response.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

class SituacionOrdenesService {
  static Future<OrdenRentaFijaResponse> getOrdenRentaFija(
      {required String codigoCliente,
      String obligado = '',
      String tipoOperacion = '',
      String estado = '',
      String fechaRegistroDesde = '',
      String fechaRegistroHasta = '',
      String codigoTipoOrden = '',
      String tipoOrden = '',
      String codigoRefrendo = '',
      String refrendo = ''}) async {
    try {
      Map<String, dynamic> data = {
        "cod_cliente": codigoCliente,
        "obligado": obligado,
        "tipo_operacion": tipoOperacion,
        "estado": estado,
        "fecRegistro_desde": fechaRegistroDesde,
        "fecRegistro_hasta": fechaRegistroHasta,
        "codigo_tipo_orden": codigoTipoOrden,
        "tipo_orden": tipoOrden,
        "codigo_refrendo": codigoRefrendo,
        "refrendo": refrendo,
      };

      final response =
          await ApiWithToken().post('/api/ordenes/ordenRentaFija', data: data);

      return OrdenRentaFijaResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error en el servicio.', e,
          mensajeServicio: true);
      throw ServiceException(errorMessage);
    }
  }

  static Future<TiposInstrumentoResponse> getTiposInstrumento() async {
    try {
      final response = await ApiWithToken().get('/maestro/tipoInstrumento');

      return TiposInstrumentoResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<OrdenRentaVariableResponse> getOrdenRentaVariable(
      {required String codigoCliente,
      String valorEmisor = '',
      String tipoOperacion = '',
      String estado = '',
      String fechaRegistroDesde = '',
      String fechaRegistroHasta = '',
      String codigoRefrendo = '',
      String refrendo = ''}) async {
    try {
      Map<String, dynamic> data = {
        "cod_cliente": codigoCliente,
        "valor_emisor": valorEmisor,
        "tipo_operacion": tipoOperacion,
        "estado": estado,
        "fecRegistro_desde": fechaRegistroDesde,
        "fecRegistro_hasta": fechaRegistroHasta,
        "codigo_refrendo": codigoRefrendo,
        "refrendo": refrendo,
      };

      final response = await ApiWithToken()
          .post('/api/ordenes/ordenRentaVariable', data: data);

      return OrdenRentaVariableResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error en el servicio.', e);
      throw ServiceException(errorMessage);
    }
  }
}
