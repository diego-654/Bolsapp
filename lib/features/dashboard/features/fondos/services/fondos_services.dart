import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/models/fondos_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

class FondosService {
  static Future<FondosResponse> getFondos({
    required String codigoCliente,
    required String moneda,
  }) async {
    try {
      Map<String, dynamic> form = {
        "cod_cliente": codigoCliente,
        "moneda": moneda,
      };

      final response =
          await ApiWithToken().post('/api/balance/fondos', data: form);

      return FondosResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener los fondos.', e,
          mensajeServicio: true);
      throw ServiceException(errorMessage);
    }
  }
}
