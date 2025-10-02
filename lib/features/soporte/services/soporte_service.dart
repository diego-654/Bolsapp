import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';
import 'package:sab_bolsapp/features/soporte/model/soporte_response.dart';

class SoporteService {
  static Future<SoporteResponse> sendEmail({
    required String tipoDocumento,
    required String numeroDocumento,
    required String texto,
  }) async {
    try {
      Map<String, dynamic> form = {
        "tipo_doc": tipoDocumento,
        "nro_doc": numeroDocumento,
        "tipoenvio": 'email',
        "texto": texto,
      };

      final response =
          await ApiWithToken().post('/api/utils/soporte', data: form);

      return SoporteResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<SoporteResponse> soporteCelular({
    required String tipoDocumento,
    required String numeroDocumento,
  }) async {
    try {
      Map<String, dynamic> form = {
        "tipo_doc": tipoDocumento,
        "nro_doc": numeroDocumento,
        "tipoenvio": 'celular',
        "texto": '',
      };

      final response =
          await ApiWithToken().post('/api/utils/soporte', data: form);

      return SoporteResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }
}
