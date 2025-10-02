import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/dashboard/models/dashboard_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

class DashboardService {
  setIsDarkTheme(bool status) async {
    await StorageService.set<bool>(
        StorageKeys.isDarkTheme, status);
  }

  Future<bool> getIsDarkTheme() async {
    final isDarkMode =
        await StorageService.get<bool>(StorageKeys.isDarkTheme);
    if (isDarkMode != null && (isDarkMode == true || isDarkMode == false)) {
      return isDarkMode;
    }

    return false;
  }

  static Future<DashboardResponse> getConsolidado({
    required String codigoCliente,
  }) async {
    try {
      final response = await ApiWithToken().get(
        '/api/balance/consolidado/$codigoCliente',
      );

      return DashboardResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener los datos del dashboard.', e);
      throw ServiceException(errorMessage);
    }
  }
}
