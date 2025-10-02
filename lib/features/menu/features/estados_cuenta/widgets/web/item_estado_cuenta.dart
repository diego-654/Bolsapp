import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/estado_cuenta/models/listar_meses_response.dart';
import 'package:sab_bolsapp/features/estado_cuenta/providers/estado_cuenta_provider.dart';
import 'package:sab_bolsapp/features/menu/features/estados_cuenta/widgets/web/envio_confirmacion_dialog.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ItemEstadoCuentaWeb extends ConsumerWidget {
  const ItemEstadoCuentaWeb({super.key, required this.dataMes});

  final DataMes dataMes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 631),
        width: double.infinity,
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.cardDark : Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: isDarkMode
              ? null
              : const [
                  BoxShadow(
                    color: Color(0x1A000000),
                    offset: Offset(0, 2),
                    blurRadius: 14,
                  ),
                ],
        ),
        padding: const EdgeInsets.only(
          top: 15,
          bottom: 15,
          left: 24,
          right: 24,
        ),
        child: Row(
          children: [
            SvgPicture.asset('assets/icons/file.svg',
                height: 26,
                width: 26,
                colorFilter: ColorFilter.mode(
                    isDarkMode ? Colors.white : AppColors.primario300,
                    BlendMode.srcIn)),
            const SizedBox(
              width: 11,
            ),
            Expanded(
              child: Text(
                '${dataMes.nameMonth} ${dataMes.year}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 16.8 / 14,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ),
            SizedBox(
              height: 30,
              width: 85,
              child: TextButton(
                onPressed: () {
                  ref
                      .read(estadoCuentaProvider.notifier)
                      .changeDataMes(dataMes);
                  showDialog(
                    context: context,
                    builder: (context) {
                      return const EnvioConfirmacionWebDialog();
                    },
                  );
                },
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.ctaC300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Enviar',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        height: 16.8 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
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
