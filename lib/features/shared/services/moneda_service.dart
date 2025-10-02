import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

class MonedaService {
  static String valueMonedaPen = 'PEN';
  static String valueMonedaUsd = 'USD';

  static setMoneda(TipoMoneda tipoMoneda) async {
    await StorageService.set<String>(
      StorageKeys.moneda,
      tipoMoneda == TipoMoneda.pen ? valueMonedaPen : valueMonedaUsd,
    );
  }

  static Future<TipoMoneda> getMoneda() async {
    final moneda = await StorageService.get<String>(StorageKeys.moneda);

    if (moneda == valueMonedaPen) {
      return TipoMoneda.pen;
    }
    if (moneda == valueMonedaUsd) {
      return TipoMoneda.usd;
    }

    setMoneda(TipoMoneda.pen);
    return TipoMoneda.pen;
  }
}
