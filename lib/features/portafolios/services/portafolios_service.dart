import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/model/verify_access_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

class PortafoliosService {
  setPortafolio({required Portafolio portafolio}) async {
    await StorageService.set<Map<String, dynamic>>(
      StorageKeys.portafolio,
      portafolio.toJson(),
    );
  }

  Future<Portafolio?> getPortafolio() async {
    try {
      final Map<String, dynamic>? portafolioStorage =
          await StorageService.get<Map<String, dynamic>>(
        StorageKeys.portafolio,
      );
      if (portafolioStorage == null) return null;

      return Portafolio.fromJson(portafolioStorage);
    } catch (e) {
      return null;
    }
  }

  static Future<PortafoliosResponse> portafolioService({
    required String tipoDocumento,
    required String numeroDocumento,
    required String ruc,
  }) async {
    try {
      Map<String, dynamic> form = {
        "tipo_doc": tipoDocumento,
        "nro_doc": numeroDocumento,
        "ruc": ruc,
      };

      final response = await ApiWithToken().post(
        '/api/usuariossab_portafolios',
        data: form,
      );

      return PortafoliosResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener los portafolios.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<VerifyAccessResponse> verifyAccess({
    required String vista,
    required String codigoCliente,
    required String numeroDocumento,
  }) async {
    try {
      Map<String, dynamic> data = {
        "vista": vista,
        "cod_cliente": codigoCliente,
        "nro_documento": numeroDocumento
      };

      final response = await ApiWithToken().post(
        '/api/utils/verifyAccess',
        data: data,
      );

      return VerifyAccessResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }
}
