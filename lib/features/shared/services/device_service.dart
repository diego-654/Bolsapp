import 'package:device_uuid/device_uuid.dart';
import 'package:flutter/foundation.dart';

class DeviceService {
  static Future<String> uuid() async {
    String deviceUuid = '';
    if (kIsWeb) {
      deviceUuid = '';
    } else {
      deviceUuid = await DeviceUuid().getUUID() ?? 'Unknown uuid version';
    }
    return deviceUuid;
  }
}
