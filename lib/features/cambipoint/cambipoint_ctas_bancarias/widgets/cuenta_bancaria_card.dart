import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/models/cambipoint_ctas_bancarias_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/widgets/eliminar_cta_bancaria_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';

class CuentaBancariaCard extends StatelessWidget {
  const CuentaBancariaCard({
    super.key,
    required this.isDarkMode,
    required this.ctaBancaria,
    required this.clienteNombre,
    required this.cuentaNombre,
    required this.nroCuenta,
    required this.cuentaIcono,
    required this.tipoCambio,
    required this.estado,
    required this.onTap,
  });

  final bool isDarkMode;
  final CuentaBancaria ctaBancaria;
  final Estado estado;
  final String clienteNombre;
  final String cuentaNombre;
  final String nroCuenta;
  final String cuentaIcono;
  final String tipoCambio;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 366,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDarkMode ? AppColors.greenBackground2 : AppColors.green20,
          ),
          color: isDarkMode ? AppColors.greenBackground2 : Colors.white,
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset(
                      cuentaIcono,
                      width: 28,
                      height: 28,
                    ),
                    const SizedBox(width: 13),
                    Text(
                      cuentaNombre,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                        color: isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 18 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  clienteNombre,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    color:
                        isDarkMode ? Colors.white : AppColors.greenBackground2,
                    height: 20 / 18,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Nro de cuenta: $nroCuenta ',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Inter',
                    color:
                        isDarkMode ? Colors.white : AppColors.greenBackground2,
                    height: 16 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Moneda: $tipoCambio',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Inter',
                    color:
                        isDarkMode ? Colors.white : AppColors.greenBackground2,
                    height: 16 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    text: 'Estado: ',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                      color: isDarkMode
                          ? Colors.white
                          : AppColors.greenBackground2,
                      height: 16 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    children: [
                      TextSpan(
                        text: estado.nombre,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Inter',
                          color: isDarkMode
                              ? estado.colorDarkMode
                              : estado.colorLightMode,
                          height: 16 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              top: 0,
              right: 0,
              child: GestureDetector(
                onTap: () {
                  showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) {
                        return EliminarCtaBancariaDialog(ctaBancaria: ctaBancaria);
                      });
                },
                child: Container(
                  width: 34,
                  height: 34,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? AppColors.green31
                        : AppColors.grisesLightgray07,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: SvgPicture.asset(
                    'assets/icons/trash-icon.svg',
                    width: 26,
                    height: 26,
                    colorFilter: const ColorFilter.mode(
                      AppColors.filtro8,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
