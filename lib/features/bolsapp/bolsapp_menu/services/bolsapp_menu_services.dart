import 'dart:io';

import 'package:dio/dio.dart';
import 'package:open_file_plus/open_file_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sab_bolsapp/api/api_corebit.dart';
import 'package:sab_bolsapp/constants/environment.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_menu/models/comisionbvl_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/services/error_service.dart';

final apiCorebit = ApiCorebit();

class BolsappMenuService {
  static Future<ComisionBvlResponse> getComisionesBvl() async {
    try {
      final response = await ApiCorebit()
          .get('/marketdata/api/Parameter/GetByAsync/COMISIONBVL');

      return ComisionBvlResponse.fromJson(response.data);
    } catch (e) {
      String errorMessage = ErrorService.verificarErrorBase(
          'Ocurrió un error al obtener las comisiones.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<void> descargarTarifario({required String fecha}) async {
    try {
      final Dio dioTarifario = Dio(
        BaseOptions(
          baseUrl: Environment.urlTarifario,
        ),
      );

      Directory? directory;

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

      String fullPath = "${directory.path}/TARIFARIO_${fecha}_$dateTime.pdf";

      await dioTarifario.download(
        '/sab$fecha-tarifario.pdf',
        fullPath,
        options: Options(
          responseType: ResponseType.bytes,
        ),
      );

      await OpenFile.open(fullPath);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }

  static Future<void> descargarReporte({required String value}) async {
    try {
      Directory? directory;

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

      String fullPath = "${directory.path}/REPORTE_${value}_$dateTime.pdf";

      await ApiCorebit().download(
        '/marketdata/api/Parameter/Reporte/GetPdf?Idparam=REPORTE&Value=$value',
        fullPath,
      );

      await OpenFile.open(fullPath);
    } catch (e) {
      String errorMessage =
          ErrorService.verificarErrorBase('Ocurrió un error.', e);
      throw ServiceException(errorMessage);
    }
  }
}
