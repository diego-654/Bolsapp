import 'package:sab_bolsapp/api/api_eecc.dart';
import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/estado_cuenta/models/generate_eecc_response.dart';
import 'package:sab_bolsapp/features/estado_cuenta/models/listar_meses_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

final apiEECC = ApiEECC();

class EstadoCuentaService {
  final keyValueStorageService = StorageService();

  static Future<GenerateEeccResponse> generateEECC({
    required String code,
    required String year,
    required String month,
    required String token,
    required String email,
  }) async {
    Map<String, dynamic> data = {
      "code": code,
      "year": year,
      "month": month,
      "token": token,
      "email": email
    };

    try {
      final response = await apiEECC.post(
        '/eecc/generate-eecc',
        data: data,
      );

      return GenerateEeccResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al enviar el estado de cuenta.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<ListarMesesResponse> listarMeses() async {
    try {
      final response = await ApiWithToken().get(
        '/maestro/estadoscuenta',
      );

      return ListarMesesResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al listar los meses.', e);
      throw ServiceException(errorMessage);
    }
  }
}
