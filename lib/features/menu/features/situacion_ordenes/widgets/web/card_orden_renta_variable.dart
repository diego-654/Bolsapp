import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/widgets/orden_renta_variable_dialog.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/models/orden_renta_variable_response.dart';

class CardOrdenRentaVariableWeb extends ConsumerWidget {
  const CardOrdenRentaVariableWeb({
    super.key,
    required this.ordenRentaVariable,
  });

  final OrdenRentaVariable ordenRentaVariable;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final situacionOrden = ordenRentaVariable.situacionOrden;
    Color colorTexto;

    if (situacionOrden == "Atendida") {
      colorTexto = AppColors.ctaC300;
    } else if (situacionOrden == "Vigente") {
      colorTexto = AppColors.estadoExito;
    } else if (situacionOrden == "Anulada") {
      colorTexto = AppColors.estadoAdvertencia;
    } else if (situacionOrden == "Vencida") {
      colorTexto = AppColors.estadosError01;
    } else {
      colorTexto = Colors.black; // Cambiar a negro por defecto
    }

    return Container(
      height: 65,
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border(
          bottom: BorderSide(
            color:
                isDarkMode ? AppColors.primarioLight : AppColors.primarioLight,
          ),
        ),
      ),
      child: TextButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return OrdenRentaVariableDialog(
                ordenRentaVariable: ordenRentaVariable,
              );
            },
          );
        },
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 36,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Center(
                child: Text(
                  ordenRentaVariable.valor,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  ordenRentaVariable.situacionOrden,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: colorTexto,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  ordenRentaVariable.nroOrden,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  ordenRentaVariable.tipoInversion,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: ordenRentaVariable.tipoInversion == 'Compra'
                        ? AppColors.estadoExito
                        : AppColors.estadosError01,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  ordenRentaVariable.fechaRegistro,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  ordenRentaVariable.fechaVencimiento,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 17 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 200,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Más información',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? AppColors.ctaC300 : AppColors.ctaC300,
                      height: 17 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  SvgPicture.asset(
                    'assets/icons/arrow_right.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      isDarkMode ? AppColors.ctaC300 : AppColors.ctaC300,
                      BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
