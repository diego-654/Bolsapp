import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/models/poliza_response.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/provider/poliza_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardPolizaWeb extends ConsumerWidget {
  const CardPolizaWeb({
    super.key,
    required this.poliza,
  });

  final Poliza poliza;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Container(
      height: 65,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border(
          bottom: BorderSide(
            color:
                isDarkMode ? AppColors.primarioLight : AppColors.primarioLight,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 36,
      ),
      child: Row(
        children: [
          // SizedBox(
          //   width: 50,
          //   child: Center(
          //     child: CheckTable(
          //       value: false,
          //       onChanged: (value) {},
          //     ),
          //   ),
          // ),
          Expanded(
            flex: 100,
            child: Center(
              child: Text(
                poliza.fechaRegistro,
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
            flex: 100,
            child: Center(
              child: Text(
                poliza.nroPoliza,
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
            flex: 100,
            child: Center(
              child: Text(
                poliza.tipoOperacion,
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
            flex: 100,
            child: Center(
              child: Text(
                poliza.valor,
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
            flex: 100,
            child: Center(
              child: Text(
                poliza.moneda,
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
            flex: 100,
            child: Center(
              child: Text(
                poliza.montoTotal,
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
          Container(
            width: 170,
            alignment: Alignment.centerRight,
            child: Container(
              width: 117,
              height: 34,
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.transparent : AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isDarkMode
                      ? AppColors.secundariosSec03
                      : Colors.transparent,
                ),
              ),
              child: TextButton(
                onPressed: () {
                  ref
                      .read(polizasProvider.notifier)
                      .descargarPoliza(numeroPoliza: poliza.nroPoliza);
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Descargar',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isDarkMode
                            ? AppColors.white
                            : AppColors.primario300,
                        height: 12 / 12,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(
                      width: 8.5,
                    ),
                    SvgPicture.asset(
                      'assets/icons/download_01.svg',
                      width: 18,
                      height: 18,
                      colorFilter: ColorFilter.mode(
                        isDarkMode ? AppColors.white : AppColors.primario300,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
