import 'package:flutter/material.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/models/cambipoint_estatus_operacion_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';

class CambipointMapper {
  static List<Estado> mapEstatusCambipoint(List<EstadoService> estados) {
    return estados.map((estado) {
      return Estado(
        id: estado.code,
        nombre: estado.statusApp,
        internalStatus: estado.internalStatus,
        situation: estado.situation,
        colorLightMode: _getColorLightMode(estado.code),
        colorDarkMode: _getColorDarkMode(estado.code),
      );
    }).toList();
  }

  static Color _getColorLightMode(String code) {
    // Add logic to determine the color based on statusApp
    switch (code) {
      case '1':
        return AppColors.filtro1;
      case '2':
        return AppColors.filtro2;
      case '3':
        return AppColors.filtro3;
      case '4':
        return AppColors.filtro4;
      default:
        return Colors.black;
    }
  }

  static Color _getColorDarkMode(String code) {
    // Add logic to determine the color based on statusApp
    switch (code) {
      case '1':
        return AppColors.filtro5;
      case '2':
        return AppColors.filtro6;
      case '3':
        return AppColors.filtro7;
      case '4':
        return AppColors.filtro8;
      default:
        return Colors.white;
    }
  }
}
