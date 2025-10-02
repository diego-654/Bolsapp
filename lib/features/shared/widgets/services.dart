//widget que engloba a la aplicacion para gestionar mejor el snackbar

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/services/snackbar_service.dart';
import 'package:sab_bolsapp/features/shared/widgets/loader.dart';
import 'package:sab_bolsapp/features/shared/widgets/loader_cambipoint.dart';
import 'package:sab_bolsapp/features/shared/widgets/snackbar_web.dart';

class Services extends ConsumerStatefulWidget {
  const Services({super.key, required this.child});
  final Widget child;

  @override
  ServicesState createState() => ServicesState();
}

class ServicesState extends ConsumerState<Services> {
  Timer? timer;
  List<String> snackbarMessages = [];
  List<DateTime> snackbarDates = [];

  showSnackbars(int milliseconds) {
    if (snackbarMessages.isNotEmpty) {
      timer = Timer(Duration(milliseconds: milliseconds), () {
        int nextHiddeTime = 0;
        if (snackbarMessages.length > 1) {
          nextHiddeTime =
              snackbarDates[1].difference(snackbarDates[0]).inMilliseconds;
        }

        setState(() {
          snackbarMessages.removeAt(0);
          snackbarDates.removeAt(0);
        });

        showSnackbars(nextHiddeTime);
      });
    } else {
      timer?.cancel;
      setState(() {
        timer = null;
      });
    }
  }

  bool getStorage = false;

  @override
  void initState() {
    super.initState();
    initStorage();
  }

  //inicializa las variables de storage importantes y no empieza la app hasta que termine
  initStorage() async {
    await ref.read(switchProvider.notifier).getTheme();
    await ref.read(monedaProvider.notifier).initMoneda();
    await ref.read(portafolioProvider.notifier).initPortafolio();
    setState(() {
      getStorage = true;
    });
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(BuildContext context) {
    final loaderState = ref.watch(loaderProvider);
    ref.listen(snackbarProvider, (previous, next) {
      //solo para los snackbars tipo info(manejo de errores)
      if (next.showSnackbar) {
        if (next.type == SnackbarType.info || next.type == SnackbarType.cambipoint) {
          SnackbarService.showSnackbar(
            context: context,
            message: next.message,
            type: next.type,
          );
        }
        if (next.type == SnackbarType.successWeb && kIsWeb) {
          setState(() {
            snackbarMessages.add(next.message);
            snackbarDates.add(DateTime.now());
            if (timer == null) {
              showSnackbars(4000);
            }
          });
        }
      }
    });
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          if (getStorage) widget.child,
          if (loaderState.loadingNormal) const CustomLoader(),
          if (loaderState.loadingCambipoint) const CustomCambipointLoader(),
          Positioned(
            bottom: 24,
            right: 24,
            child: Wrap(
              direction: Axis.vertical,
              spacing: 16,
              children: snackbarMessages.reversed.toList().map((e) {
                return SnackBarWeb(
                  message: e,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
