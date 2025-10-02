import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/home/widgets/medio_dialog.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class DatosDialog extends ConsumerWidget {
  const DatosDialog({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return AlertDialog(
      backgroundColor: isDarkMode ? AppColors.primariosDarkPri4 : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
      ),
      elevation: 0,
      contentPadding: EdgeInsets.zero,
      content: Container(
        width: double.maxFinite,
        constraints: const BoxConstraints(
          maxWidth: 350,
        ),
        child: Stack(
          children: [
            Container(
              padding: const EdgeInsets.only(
                top: 36,
                bottom: 36,
              ),
              width: double.infinity,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Column(
                      children: [
                        Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            color: isDarkMode
                                ? AppColors.backgroundDark
                                : AppColors.casiBlanco2,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/icons/user_edit.svg',
                              height: 38,
                              width: 38,
                              colorFilter: ColorFilter.mode(
                                isDarkMode
                                    ? AppColors.secundariosSec08
                                    : AppColors.primario300,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 34,
                        ),
                        Text(
                          'Actualización de datos',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 24 / 20,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 24,
                        ),
                        SizedBox(
                          width: 260,
                          child: Text(
                            'Recuerda, que para modificar tus datos, debes comunicarte con tu funcionario para mayor seguridad.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.grisColor,
                              height: 19.2 / 16,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 26,
                        ),
                        ButtonSession(
                          width: 250,
                          textButton: 'Comunicar con\nfuncionario',
                          functionButton: () {
                            Navigator.of(context).pop();
                            showDialog(
                              context: context,
                              builder: (context) {
                                return const MedioDialog();
                              },
                            );
                          },
                        ),
                        const SizedBox(
                          height: 26,
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: const Text(
                            'Por ahora no',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: AppColors.ctaC300,
                              height: 1,
                              leadingDistribution: TextLeadingDistribution.even,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.ctaC300,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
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
      ),
    );
  }
}
