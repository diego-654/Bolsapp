import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/models/valor_negociacion_response.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/models/tipos_vigencia_response.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/models/crear_orden_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';


class ValorNegociacionService {
  static Future<ValoresNegociacionResponse> getValorNegociacion({
    required String nombreValor,
    required String tipoMoneda,
  }) async {
    try {
      Map<String, dynamic> data = {
        "nomb_valor": nombreValor,
        "tipo_moneda": tipoMoneda,
      };

      final response = await ApiWithToken().post('/api/negociacion/valores', data: data);

      return ValoresNegociacionResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener los valores.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<TiposVigenciaResponse> getTiposVigencia() async {
    try {
      final response = await ApiWithToken().get('/api/negociacion/tipos_vigencia');

      return TiposVigenciaResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<CrearOrdenResponse> crearOrden({
    required String tipoOrden,
    required int cantidad,
    required int codigoCliente,
    required int plazoVigencia,
    required String titulo,
    required String tipoMercadoID,
    required String tipoPrecio,
    required String fechaRegistro,
    required String observaciones,
    required String horaRegistro,
    required String usuarioRegistro,
    required double precio,
    required String tipoOperacion,
  }) async {
    try {
      Map<String, dynamic> form = {
        "tipo_orden": tipoOrden,
        "cantidad": cantidad,
        "codigo_cliente": codigoCliente,
        "plazo_vigencia": plazoVigencia,
        "titulo": titulo,
        "tipo_mercado_id": tipoMercadoID,
        "tipo_precio": tipoPrecio,
        "fecha_registro": fechaRegistro,
        "observaciones": observaciones,
        "hora_registro": horaRegistro,
        "usuario_registro": usuarioRegistro,
        "precio": precio,
        "tipo_operacion": tipoOperacion,
      };

      final response = await ApiWithToken().post('/api/ordenes/crear-orden', data: form);

      return CrearOrdenResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al registrar la orden.', e);
      throw ServiceException(errorMessage);
    }
  }
}
