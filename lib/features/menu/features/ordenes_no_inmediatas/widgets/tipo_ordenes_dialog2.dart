import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/providers/ordn_inme_provider.dart';
import 'package:sab_bolsapp/features/shared/models/negociacion_precio_response.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class TipoOrdenesDialog2 extends ConsumerWidget {
  const TipoOrdenesDialog2({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final ordnInmeState = ref.watch(ordnInmeProvider);

    return AlertDialog(
      contentPadding: const EdgeInsets.only(top: 14, left: 23, right: 9),
      backgroundColor: isDarkMode ? AppColors.cardDark : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        height: ordnInmeState.negociacionPrecios.length * 50 + 200,
        width: double.maxFinite,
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
                )),
            Expanded(
              child: Center(
                  child: Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: Column(children: [
                        Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: isDarkMode
                                  ? AppColors.backgroundDark
                                  : AppColors.casiBlanco2,
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                  'assets/icons/chart_breakout_circle.svg',
                                  height: 30,
                                  width: 30,
                                  colorFilter: ColorFilter.mode(
                                      isDarkMode
                                          ? AppColors.secundariosSec08
                                          : AppColors.primario300,
                                      BlendMode.srcIn)),
                            )),
                        const SizedBox(
                          height: 10,
                        ),
                        Text('Tipo de orden',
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
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 14, right: 14),
                            child: ListView.separated(
                                itemBuilder: (context, index) {
                                  return ItemTipoOrden(
                                    negociacionPrecio:
                                        ordnInmeState.negociacionPrecios[index],
                                  );
                                },
                                separatorBuilder: (context, index) {
                                  return const SizedBox(
                                    height: 16,
                                  );
                                },
                                itemCount:
                                    ordnInmeState.negociacionPrecios.length),
                          ),
                        ),
                      ]))),
            ),
          ],
        ),
      ),
    );
  }
}

class ItemTipoOrden extends ConsumerWidget {
  const ItemTipoOrden({
    super.key,
    required this.negociacionPrecio,
  });

  final NegociacionPrecio negociacionPrecio;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final ordnInmeState = ref.watch(ordnInmeProvider);

    return GestureDetector(
      onTap: () {
        ref
            .read(ordnInmeProvider.notifier)
            .changeNegociacionPrecio(negociacionPrecio);
        context.pop();
      },
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(negociacionPrecio.valor,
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
                    color: ordnInmeState.negociacionPrecio?.codigo ==
                            negociacionPrecio.codigo
                        ? AppColors.estadoExito
                        : AppColors.primarioLight,
                    width: 1.5,
                  ),
                ),
                child: ordnInmeState.negociacionPrecio?.codigo ==
                        negociacionPrecio.codigo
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
      ),
    );
  }
}
