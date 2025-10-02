import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/dashboard/features/acreedor/models/acreedor_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

class AcreedorService {
  static Future<AcreedorResponse> getAcreedor({
    required String codigoCliente,
    required String moneda,
  }) async {
    try {
      Map<String, dynamic> form = {
        "cod_cliente": codigoCliente,
        "moneda": moneda,
      };

      final response = await ApiWithToken()
          .post('/api/balance/reporte/acreedor', data: form);

      return AcreedorResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener el reporte acreedor.', e,
          mensajeServicio: true);
      throw ServiceException(errorMessage);
    }
  }
}
