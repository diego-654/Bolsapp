import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/menu/features/perfil/models/actualiza_dato_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

class PerfilService {
  static Future<ActualizarDatoResponse> actualizarDato({
    required String tipoDocumento,
    required String numeroDocumento,
    String? celular,
    String? correo,
  }) async {
    try {
      Map<String, dynamic> form = {
        "tipo_doc": tipoDocumento,
        "nro_doc": numeroDocumento,
        "celular": celular,
        "correo": correo,
      };

      final response = await ApiWithToken().post('/api/utils/actualiza_dato', data: form);

      return ActualizarDatoResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al actualizar los datos.', e);
      throw ServiceException(errorMessage);
    }
  }
}
