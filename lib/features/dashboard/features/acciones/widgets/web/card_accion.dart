import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/models/acciones_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardAccionWeb extends ConsumerWidget {
  const CardAccionWeb({
    super.key,
    required this.onPress,
    required this.accion,
  });

  final Function onPress;
  final Accion? accion;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    return Container(
      height: 65,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.appBarDark : Colors.transparent,
        border: Border(
          bottom: BorderSide(
            color: isDarkMode
                ? AppColors.primariosLightPri5
                : AppColors.primariosLightPri5,
          ),
        ),
      ),
      child: TextButton(
        onPressed: () {
          onPress();
        },
        style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0),
        )),
        child: Row(
          children: [
            Expanded(
              child: Center(
                child: Text(
                  accion?.titulo ?? '',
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
                  accion?.emisor ?? '',
                  textAlign: TextAlign.center,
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
                  accion?.custodia ?? '',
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
                  accion?.cantidadAcciones ?? '',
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
                  accion?.valorInversion ?? '',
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
                  accion?.valorMercado ?? '',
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
          ],
        ),
      ),
    );
  }
}
