import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';

class InactivityDetector extends StatefulWidget {
  const InactivityDetector({super.key, required this.child});

  final Widget child;

  @override
  State<InactivityDetector> createState() => _InactivityDetectorState();
}

class _InactivityDetectorState extends State<InactivityDetector> {
  Timer? _inactivityTimer;
  final Duration _inactivityDuration =
      const Duration(minutes: 10); // Tiempo de inactividad

  // Método para iniciar o reiniciar el temporizador de inactividad
  void _startInactivityTimer() {
    if (kIsWeb) return;
    _inactivityTimer?.cancel(); // Cancelar cualquier temporizador previo
    _inactivityTimer =
        Timer.periodic(const Duration(seconds: 1), (timer) async {
      final secondsLeft = _inactivityDuration.inSeconds - timer.tick;
      if (secondsLeft > 0) {
        await AuthService().verifyAuth().then((isAuth) {
          if (!isAuth) {
            timer.cancel();
          }
        });
      } else {
        timer.cancel();
        _showDialog();
      }
    });
  }

  void _showDialog() async {
    final bool isAuth = await AuthService().verifyAuth();
    if (!isAuth) return;
    if (rootNavigatorKey.currentContext == null) return;
    showDialog(
      context: rootNavigatorKey.currentContext!,
      barrierDismissible:
          false, // No permitir cerrar al tocar fuera del diálogo
      builder: (context) => AlertDialog(
        contentPadding: const EdgeInsets.only(top: 14, left: 23, right: 9),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: const Text('Tiempo de inactividad'),
        content: const Text('¿Deseas continuar usando la aplicación?'),
        actions: [
          TextButton(
            onPressed: () {
              _startInactivityTimer();
              Navigator.of(context).pop(); // Cerrar el diálogo
            },
            child: const Text(
              'Continuar',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.primario300,
                height: 19.2 / 16,
                leadingDistribution: TextLeadingDistribution.even,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              AuthService.logout();
            },
            child: const Text(
              'Cerrar sesión',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.primario300,
                height: 19.2 / 16,
                leadingDistribution: TextLeadingDistribution.even,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        _startInactivityTimer();
      }, // Reinicia el temporizador al hacer tap
      onPanDown: (details) {
        _startInactivityTimer();
      }, // Detecta el desplazamiento o toque
      child: widget.child,
    );
  }
}
