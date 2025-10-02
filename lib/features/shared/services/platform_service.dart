import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sab_bolsapp/constants/breakpoints.dart';

class PlatformService {
  static Widget view({
    required Widget mobileView,
    required Widget webView,
    required BuildContext context,
  }) {
    final screen = MediaQuery.of(context).size;

    return kIsWeb
        ? screen.width > Breakpoints.mobile
            ? webView
            : mobileView
        : mobileView;
  }
}
