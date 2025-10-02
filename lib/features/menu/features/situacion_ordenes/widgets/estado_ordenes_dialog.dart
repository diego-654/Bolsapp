import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/provider/orden_renta_variable_provider.dart';

class EstadoOrdenesDialog extends ConsumerWidget {
  const EstadoOrdenesDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return AlertDialog(
      contentPadding: const EdgeInsets.only(top: 14, left: 23, right: 9),
      backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        height: 400,
        width: double.maxFinite,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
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
                )),
            Center(
                child: Padding(
                    padding: const EdgeInsets.only(right: 14),
                    child: Column(children: [
                      Text('Estado de la orden',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 19.2 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          )),
                      const SizedBox(
                        height: 34,
                      ),
                    ]))),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 14, right: 14),
                child: ListView(
                  children: [
                    GestureDetector(
                        onTap: () {
                          ref
                              .read(ordenRentaVariableProvider.notifier)
                              .changeEstado('atendida');
                          context.pop();
                          ref
                              .read(ordenRentaVariableProvider.notifier)
                              .getOrdenRentaVariable();
                        },
                        child: const ItemEstadoOrden(nombreEstado: 'Atendida')),
                    const SizedBox(
                      height: 16,
                    ),
                    GestureDetector(
                        onTap: () {
                          ref
                              .read(ordenRentaVariableProvider.notifier)
                              .changeEstado('vigente');
                          context.pop();
                          ref
                              .read(ordenRentaVariableProvider.notifier)
                              .getOrdenRentaVariable();
                        },
                        child: const ItemEstadoOrden(nombreEstado: 'Vigente')),
                    const SizedBox(
                      height: 16,
                    ),
                    GestureDetector(
                        onTap: () {
                          ref
                              .read(ordenRentaVariableProvider.notifier)
                              .changeEstado('anulada');
                          context.pop();
                          ref
                              .read(ordenRentaVariableProvider.notifier)
                              .getOrdenRentaVariable();
                        },
                        child: const ItemEstadoOrden(nombreEstado: 'Anulada')),
                    const SizedBox(
                      height: 16,
                    ),
                    GestureDetector(
                        onTap: () {
                          ref
                              .read(ordenRentaVariableProvider.notifier)
                              .changeEstado('vencida');
                          context.pop();
                          ref
                              .read(ordenRentaVariableProvider.notifier)
                              .getOrdenRentaVariable();
                        },
                        child: const ItemEstadoOrden(nombreEstado: 'Vencida')),
                    const SizedBox(
                      height: 16,
                    ),
                    GestureDetector(
                        onTap: () {
                          ref
                              .read(ordenRentaVariableProvider.notifier)
                              .changeEstado('modificada');
                          context.pop();
                          ref
                              .read(ordenRentaVariableProvider.notifier)
                              .getOrdenRentaVariable();
                        },
                        child:
                            const ItemEstadoOrden(nombreEstado: 'Modificada')),
                    const SizedBox(
                      height: 16,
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

class ItemEstadoOrden extends ConsumerWidget {
  const ItemEstadoOrden({super.key, required this.nombreEstado});

  final String nombreEstado;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final ordenRVState = ref.watch(ordenRentaVariableProvider);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(nombreEstado,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 19.2 / 16,
                  leadingDistribution: TextLeadingDistribution.even,
                )),
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: ordenRVState.estado == nombreEstado.toLowerCase()
                      ? AppColors.estadoExito
                      : AppColors.primarioLight,
                  width: 1.5,
                ),
              ),
              child: ordenRVState.estado == nombreEstado.toLowerCase()
                  ? Center(
                      child: Container(
                        alignment: Alignment.center,
                        width: 15,
                        height: 15,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.estadoExito,
                        ),
                      ),
                    )
                  : null,
            )
          ],
        ),
        const SizedBox(
          height: 16,
        ),
        Container(
          height: 1,
          color: AppColors.primarioLight,
        ),
      ],
    );
  }
}
