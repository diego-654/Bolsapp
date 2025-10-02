import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

class TooltipService {
  setTooltip({required bool tooltip}) async {
    await StorageService.set<bool>(
        StorageKeys.tooltip, tooltip);
  }

  Future<bool> getTooltip() async {
    final tooltip =
        await StorageService.get<bool>(StorageKeys.tooltip);
    if (tooltip != null && (tooltip == true || tooltip == false)) {
      return tooltip;
    }

    return true;
  }
}
