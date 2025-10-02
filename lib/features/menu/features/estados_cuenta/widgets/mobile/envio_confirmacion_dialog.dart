import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/estado_cuenta/providers/estado_cuenta_provider.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class EnvioConfirmacionDialog extends ConsumerStatefulWidget {
  const EnvioConfirmacionDialog({
    super.key,
  });

  @override
  EnvioConfirmacionDialogState createState() => EnvioConfirmacionDialogState();
}

class EnvioConfirmacionDialogState
    extends ConsumerState<EnvioConfirmacionDialog> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final estadoCuentaState = ref.watch(estadoCuentaProvider);

    return AlertDialog(
      contentPadding: const EdgeInsets.only(top: 14, left: 23, right: 9),
      backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        width: 350,
        height: 450,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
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
                    SvgPicture.asset(
                      'assets/icons/celular_ilustracion.svg',
                      height: 184,
                      width: 164,
                    ),
                    const SizedBox(
                      height: 14.12,
                    ),
                    Text(
                      'Tu estado de cuenta de ${estadoCuentaState.dataMes?.nameMonth} ${estadoCuentaState.dataMes?.year}, será enviado alsiguiente correo:',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Text(
                      estadoCuentaState.cuentaEmail,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(
                      height: 33,
                    ),
                    ButtonSession(
                      width: 250,
                      textButton: 'Enviar',
                      functionButton: () {
                        Navigator.of(context).pop();
                        ref.read(estadoCuentaProvider.notifier).generateEECC();
                      },
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
