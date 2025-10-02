import 'dart:io' show Directory, Platform;
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sab_bolsapp/api/api_with_token.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/models/poliza_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';
import 'package:open_file_plus/open_file_plus.dart';
import 'package:sab_bolsapp/features/shared/html/android.dart'
    if (dart.library.html) 'package:sab_bolsapp/features/shared/html/web.dart'
    as html;

class PolizasService {
  static Future<PolizasResponse> getPolizas({
    required String codigoCliente,
    String numeroPoliza = '',
    String fechaRegistroDesde = '',
    String fechaRegistroHasta = '',
    String operacion = '',
    String codigoTipoOperacion = '',
    String tipOperacion = '',
  }) async {
    try {
      Map<String, dynamic> form = {
        "cod_cliente": codigoCliente,
        "nro_poliza": numeroPoliza,
        "fec_registro_desde": fechaRegistroDesde,
        "fec_registro_hasta": fechaRegistroHasta,
        "operacion": operacion,
        "codigo_tipo_operacion": codigoTipoOperacion,
        "tipo_operacion": tipOperacion,
      };

      final response = await ApiWithToken()
          .post('/api/poliza/getPolizaByCliente', data: form);

      return PolizasResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener las polizas.', e,
          mensajeServicio: true);

      throw ServiceException(errorMessage);
    }
  }

  static Future<void> descargarPoliza({
    required String numeroPoliza,
    required String codCliente,
  }) async {
    try {
      Map<String, dynamic> queryParameters = {
        "np": numeroPoliza,
        "cc": codCliente,
      };

      Directory? directory;

      if (kIsWeb) {
        String nombreArchivo = "POLIZA_${codCliente}_$numeroPoliza.pdf";
        final response = await ApiWithToken().getDescargas('/api/poliza/genera',
            queryParameters: queryParameters);

        html.descargarPdf(data: response.data, nombreArchivo: nombreArchivo);
      } else {
        if (Platform.isIOS) {
          directory = await getApplicationDocumentsDirectory();
        } else {
          directory = Directory('/storage/emulated/0/Download');
          if (!await directory.exists()) {
            directory = await getExternalStorageDirectory();
          }
        }

        if (directory == null) return;

        int dateTime = DateTime.now().millisecondsSinceEpoch ~/ 1000;

        String fullPath =
            "${directory.path}/POLIZA_${codCliente}_${numeroPoliza}_$dateTime.pdf";

        await ApiWithToken().download('/api/poliza/genera', fullPath,
            queryParameters: queryParameters);

        await OpenFile.open(fullPath);
      }
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }
}
