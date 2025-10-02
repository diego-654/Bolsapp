import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class OrdenExitoDialog extends ConsumerWidget {
  const OrdenExitoDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return AlertDialog(
      contentPadding: const EdgeInsets.only(
        top: 14,
        left: 23,
        right: 9,
      ),
      backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: Container(
        width: 477,
        padding: const EdgeInsets.only(bottom: 60),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: SvgPicture.asset(
                  'assets/icons/x_circle_fondos.svg',
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    isDarkMode ? Colors.white : AppColors.primario300,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            Center(
                child: Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Column(
                children: [
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'Orden de compra',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 21.6 / 18,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  SvgPicture.asset(
                    'assets/icons/celular_ilustracion.svg',
                    height: 189,
                    width: 170,
                  ),
                  const SizedBox(
                    height: 31.83,
                  ),
                  Text(
                    'La orden ha sido generada correctamente,\npuede visualizarla en órdenes vigentes.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 37,
                  ),
                  Container(
                    height: 79,
                    width: 313,
                    padding: const EdgeInsets.only(left: 10, right: 12),
                    decoration: BoxDecoration(
                        color: isDarkMode
                            ? AppColors.primariosDarkPri4
                            : AppColors.casiBlanco2,
                        borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: isDarkMode
                                  ? AppColors.backgroundDark
                                  : AppColors.white,
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                'assets/icons/bank-note-01.svg',
                                height: 24.23,
                                width: 24.23,
                                colorFilter: ColorFilter.mode(
                                  isDarkMode
                                      ? AppColors.secundariosSec08
                                      : AppColors.primario300,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Text(
                          'Ordenes vigentes',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 19.2 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const Spacer(),
                        SvgPicture.asset('assets/icons/chevron_right_icon.svg',
                            width: 34,
                            height: 34,
                            colorFilter: ColorFilter.mode(
                                isDarkMode
                                    ? AppColors.secundariosLight02
                                    : AppColors.coloresBolsapp01,
                                BlendMode.srcIn)),
                      ],
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
