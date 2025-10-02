import 'package:sab_bolsapp/api/api_corebit.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/models/listar_favoritos_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/models/eliminar_favorito_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_favoritos/models/registrar_favorito_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

final apiCorebit = ApiCorebit();

class BolsappFavoritoService {
  static Future<ListarFavoritosResponse> getListadoFavoritos({
    required int codigoCliente,
  }) async {
    Map<String, dynamic> form = {"codcli": codigoCliente};
    try {
      final response = await ApiCorebit().get(
          '/marketdata/api/Favoritos/GetListadoFavoritos',
          queryParameters: form);

      return ListarFavoritosResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener los datos de favoritos.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<EliminarFavoritoResponse> eliminarFavorito({
    required int codigoCliente,
    required int idFavorito,
  }) async {
    Map<String, dynamic> form = {"codcli": codigoCliente};
    try {
      final response = await ApiCorebit().delete(
          '/marketdata/api/Favoritos/EliminarFavorito/$idFavorito',
          queryParameters: form);

      return EliminarFavoritoResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al intentar borrar el favorito.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<RegistrarFavoritoResponse> registrarFavorito({
    required String codigoCliente,
    required String valor,
  }) async {
    Map<String, dynamic> form = {
      "codcli": codigoCliente,
      "fecregistro": DateTime.now().toIso8601String(),
      "idfav": "0",
      "mercado": "BVL",
      "valor": valor,
    };
    try {
      final response = await ApiCorebit()
          .post('/marketdata/api/Favoritos/RegistrarFavorito', data: form);

      return RegistrarFavoritoResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al agregar el favorito.', e);
      throw ServiceException(errorMessage);
    }
  }
}
