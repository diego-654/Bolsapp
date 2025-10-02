import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/models/acciones_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

class AccionesService {
  static Future<AccionesResponse> getAcciones({
    required String codigoCliente,
    required String moneda,
  }) async {
    try {
      Map<String, dynamic> form = {
        "cod_cliente": codigoCliente,
        "moneda": moneda,
      };

      final response = await ApiWithToken()
          .post('/api/balance/cartera/acciones', data: form);

      return AccionesResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener las acciones.', e,
          mensajeServicio: true);
      throw ServiceException(errorMessage);
    }
  }
}
