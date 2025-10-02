import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/mis_cuentas/models/mis_cuenta_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

class MisCuentasService {
  static Future<MisCuentasResponse> getCuenta({
    required String codigoCliente,
    required String moneda,
  }) async {
    try {
      Map<String, dynamic> form = {
        "cod_cliente": codigoCliente,
        "moneda": moneda,
      };

      final response = await ApiWithToken()
          .post('/api/balance/cuenta-corriente', data: form);

      return MisCuentasResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener la información de la cuenta.', e,
          mensajeServicio: true);
      throw ServiceException(errorMessage);
    }
  }
}
