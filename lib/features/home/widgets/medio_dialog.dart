import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/soporte/provider/soporte_provider.dart';

class MedioDialog extends ConsumerWidget {
  const MedioDialog({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    return AlertDialog(
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
      elevation: 0,
      contentPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: Stack(
        children: [
          Container(
            width: double.maxFinite,
            constraints: const BoxConstraints(
              maxWidth: 350,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.only(
                    top: 36,
                  ),
                  child: Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? AppColors.backgroundDark
                          : AppColors.casiBlanco2,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                          'assets/icons/message_bolsapp_icon.svg',
                          height: 38,
                          width: 38,
                          colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.secundariosSec08
                                  : AppColors.primario300,
                              BlendMode.srcIn)),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                Text(
                  'Elige el medio de comunicación\nque deseas tener con tu funcionario.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode
                        ? AppColors.grisesLightgray05
                        : AppColors.grisColor,
                    height: 18 / 15,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                const Divider(
                  color: AppColors.primarioLight,
                  height: 1,
                ),
                SizedBox(
                  height: 60,
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      ref.read(soporteProvider.notifier).soporteCelular();
                    },
                    style: TextButton.styleFrom(
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                    child: Text(
                      'Via whatsapp',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isDarkMode
                            ? AppColors.grisesLightgray05
                            : AppColors.grisColor,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                ),
                const Divider(
                  color: AppColors.primarioLight,
                  height: 1,
                ),
                SizedBox(
                  height: 60,
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      ref.read(soporteProvider.notifier).sendEmailToSoporte(
                          texto:
                              'Hola buen día! Requiero apoyo en el aplicativo de Grupo Coril SAB.',
                          showSnackbar: true);
                    },
                    style: TextButton.styleFrom(
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                    child: Text(
                      'Correo electrónico',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isDarkMode
                            ? AppColors.grisesLightgray05
                            : AppColors.grisColor,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 16,
            top: 16,
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: SvgPicture.asset(
                  'assets/icons/x_circle.svg',
                  width: 24.5,
                  height: 24.5,
                  colorFilter: ColorFilter.mode(
                    isDarkMode ? Colors.white : AppColors.primario300,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
