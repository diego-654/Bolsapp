import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/shared/models/dias_feriados_response.dart';
import 'package:sab_bolsapp/features/shared/models/negociacion_precio_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/models/tipo_mercado_response.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

class NegociacionesService {
  static Future<TipoMercadoResponse> getTiposMercado() async {
    try {
      final response = await ApiWithToken().get('/api/utils/tipoMercado');

      return TipoMercadoResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<NegociacionPreciosResponse> getNegociacionPrecios() async {
    try {
      final response = await ApiWithToken().get('/api/negociacion/precios');

      return NegociacionPreciosResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error.', e,
          mensajeServicio: true);
      throw ServiceException(errorMessage);
    }
  }

  static Future<DiasFeriadosResponse> getDiasFeriados() async {
    try {
      final response =
          await ApiWithToken().get('/api/negociacion/diasFeriados');

      return DiasFeriadosResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error.', e,
          mensajeServicio: true);
      throw ServiceException(errorMessage);
    }
  }
}
