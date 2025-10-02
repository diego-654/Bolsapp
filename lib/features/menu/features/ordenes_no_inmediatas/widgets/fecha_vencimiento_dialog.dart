import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/providers/ordn_inme_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class FechaVencimientoDialog extends ConsumerStatefulWidget {
  const FechaVencimientoDialog({
    super.key,
  });

  @override
  FechaVencimientoDialogState createState() => FechaVencimientoDialogState();
}

class FechaVencimientoDialogState
    extends ConsumerState<FechaVencimientoDialog> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(ordnInmeProvider.notifier).getDiasFeriados();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final ordnInmeState = ref.watch(ordnInmeProvider);

    return AlertDialog(
      contentPadding: const EdgeInsets.only(top: 14, left: 23, right: 9),
      backgroundColor:
          isDarkMode ? AppColors.cardDark : AppColors.grisesLightgray07,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: Container(
        width: 366,
        padding: const EdgeInsets.only(bottom: 20),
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
                child: SvgPicture.asset('assets/icons/x_circle_fondos.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                        isDarkMode ? Colors.white : AppColors.primario300,
                        BlendMode.srcIn)),
              ),
            ),
            Center(
                child: Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Column(
                children: [
                  Text(
                    'Fecha de Vencimiento',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Container(
                    height: 58,
                    width: double.infinity,
                    padding:
                        const EdgeInsets.only(left: 15, top: 20, right: 15),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.ctaC300, width: 1)),
                    child: Text(
                      ordnInmeState.fechaVencimiento == null
                          ? 'dd/mm/aaaa'
                          : DateFormat('dd/MM/yyyy')
                              .format(ordnInmeState.fechaVencimiento!),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 16 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  // CalendarRange(
                  //   fecha: ordnInmeState.fechaVencimiento,
                  //   onChangeFecha: (fecha) {
                  //     ref
                  //         .read(ordnInmeProvider.notifier)
                  //         .changeFechaVencimiento(fecha);
                  //   },
                  //   shadow: true,
                  // ),
                  const SizedBox(
                    height: 15,
                  ),
                  ButtonSession(
                    inactivo: ordnInmeState.fechaVencimiento == null,
                    width: 250,
                    textButton: 'Listo',
                    functionButton: () {
                      context.pop();
                    },
                  )
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
