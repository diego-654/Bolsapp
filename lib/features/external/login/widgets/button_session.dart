import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ButtonSession extends ConsumerWidget {
  const ButtonSession({
    super.key,
    required this.textButton,
    required this.functionButton,
    this.width = 312,
    this.fontWeight = FontWeight.w500,
    this.height = 58,
    this.colorBackground = AppColors.ctaC300,
    this.borderRadius = 10,
    this.fontSize = 16,
    this.constraints,
    this.inactivo = false,
    this.colorText = Colors.white,
    this.colorInactivo = AppColors.plomo9,
    this.colorInactivoDark = AppColors.secundariosSec09,
    this.colorTextInactivo = AppColors.textInactivo,
    this.colorTextInactivoDark = AppColors.textNoSeleccionado,
    this.colorBorder = Colors.transparent,
  });

  final String textButton;
  final void Function()? functionButton;
  final double width;
  final FontWeight fontWeight;
  final double height;
  final Color colorBackground;
  final double borderRadius;
  final double fontSize;
  final BoxConstraints? constraints;
  final bool inactivo;
  final Color colorText;
  final Color colorInactivo;
  final Color colorTextInactivo;
  final Color colorInactivoDark;
  final Color colorTextInactivoDark;
  final Color colorBorder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Container(
      width: width,
      height: height,
      constraints: constraints,
      decoration: BoxDecoration(
          border: Border.all(color: colorBorder),
          borderRadius: BorderRadius.circular(borderRadius)),
      child: TextButton(
        onPressed: inactivo ? null : functionButton,
        style: ButtonStyle(
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
          backgroundColor: MaterialStatePropertyAll<Color>(
            inactivo
                ? (isDarkMode ? colorInactivoDark : colorInactivo)
                : colorBackground,
          ),
        ),
        child: Text(
          textButton,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: inactivo
                ? isDarkMode
                    ? colorTextInactivoDark
                    : colorTextInactivo
                : colorText,
            height: 1,
            leadingDistribution: TextLeadingDistribution.even,
          ),
        ),
      ),
    );
  }
}
