import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/dashboard/features/renta_fija/models/renta_fija_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

class RentaFijaService {
  static Future<RentaFijaResponse> getRentaFija({
    required String codigoCliente,
    required String moneda,
  }) async {
    try {
      Map<String, dynamic> form = {
        "cod_cliente": codigoCliente,
        "moneda": moneda,
      };

      final response =
          await ApiWithToken().post('/api/balance/cartera/rentafija', data: form);

      return RentaFijaResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener las cuentas de renta fija.', e,
          mensajeServicio: true);
      throw ServiceException(errorMessage);
    }
  }
}
