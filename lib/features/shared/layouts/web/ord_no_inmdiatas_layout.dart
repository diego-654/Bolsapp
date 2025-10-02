import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/providers/ordn_inme_provider.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/web/input_buscador_web.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/models/orden_renta_fija_response.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/provider/orden_renta_fija_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class OrdNoInmdiatasLayoutWeb extends ConsumerStatefulWidget {
  const OrdNoInmdiatasLayoutWeb({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  OrdNoInmdiatasLayoutWebState createState() => OrdNoInmdiatasLayoutWebState();
}

class OrdNoInmdiatasLayoutWebState
    extends ConsumerState<OrdNoInmdiatasLayoutWeb> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(ordenRentaFijaProvider.notifier).initData();
      ref.read(ordenRentaFijaProvider.notifier).getOrdenRentaFija();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final ordnInmeState = ref.watch(ordnInmeProvider);
    final ordenRentaFijaState = ref.watch(ordenRentaFijaProvider);

    return Row(
      children: [
        Expanded(
          flex: 749,
          child: Container(
            decoration: BoxDecoration(
              color: isDarkMode
                  ? AppColors.backgroundDark
                  : AppColors.grisesLightgray07,
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.only(
                      left: 20, right: 20, top: 24, bottom: 24),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Text(
                          'Compra y venta de Valores',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? AppColors.white
                                : AppColors.primario300,
                            height: 19.2 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ),
                      Expanded(
                        child: InputBuscadorWeb(
                            valorBuscado: ordnInmeState.valorBuscado,
                            onChangedValorBuscado: (valorBuscado) {
                              ref
                                  .read(ordnInmeProvider.notifier)
                                  .changeValorBuscado(valorBuscado);
                            }),
                      )
                    ],
                  ),
                ),
                Expanded(child: widget.child)
              ],
            ),
          ),
        ),
        Expanded(
          flex: 387,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? AppColors.primariosDarkPri4
                  : AppColors.casiBlanco2,
            ),
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: isDarkMode
                      ? AppColors.cardDark
                      : AppColors.grisesLightgray07,
                  border: Border.all(
                      width: 1,
                      color: isDarkMode
                          ? Colors.transparent
                          : AppColors.griseslight)),
              child: Column(
                children: [
                  Container(
                    height: 55,
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                        color: isDarkMode
                            ? AppColors.backgroundDark
                            : AppColors.primarioDark,
                        borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(10),
                            topLeft: Radius.circular(10))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Expanded(
                          child: Text(
                            'Últimas ordenes vigentes',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.white,
                              height: 16.8 / 14,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                              color: AppColors.tipoCambioDark,
                              borderRadius: BorderRadius.circular(6)),
                          height: 35,
                          width: 107,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Actualizar',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.estadoExito03,
                                  height: 12 / 12,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              SvgPicture.asset(
                                'assets/icons/restart.svg',
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    child: CustomScrollView(
                      slivers: [
                        SliverList.builder(
                          itemBuilder: (context, index) {
                            return CardOrdenVigente(
                              ordenRentaFija:
                                  ordenRentaFijaState.ordenesRentaFija[index],
                            );
                          },
                          itemCount: ordenRentaFijaState
                                  .ordenesRentaFija.isNotEmpty
                              ? ordenRentaFijaState.ordenesRentaFija.length > 3
                                  ? 3
                                  : ordenRentaFijaState.ordenesRentaFija.length
                              : 0,
                        ),
                        SliverToBoxAdapter(
                          child: Container(
                            padding: const EdgeInsets.only(right: 15, top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(right: 6),
                                  child: Text(
                                    'Ver más ordenes vigentes',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: isDarkMode
                                          ? AppColors.secundariosLight02
                                          : AppColors.ctaC300,
                                      height: 16.8 / 14,
                                      leadingDistribution:
                                          TextLeadingDistribution.even,
                                    ),
                                  ),
                                ),
                                SvgPicture.asset(
                                  'assets/icons/portafolio_card_mobile_arrow.svg',
                                  height: 24,
                                  width: 24,
                                  colorFilter: ColorFilter.mode(
                                    isDarkMode
                                        ? AppColors.secundariosLight02
                                        : AppColors.ctaC300,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CardOrdenVigente extends ConsumerWidget {
  const CardOrdenVigente({super.key, required this.ordenRentaFija});

  final OrdenRentaFija ordenRentaFija;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: isDarkMode ? AppColors.primariosDarkPri4 : AppColors.white,
            border: Border.all(
                width: 1,
                color:
                    isDarkMode ? Colors.transparent : AppColors.griseslight)),
        height: 160,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color:
                          isDarkMode ? AppColors.white : AppColors.primario300,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Cant. ingresada: ',
                        style: TextStyle(
                          height: 14.4 / 12,
                        ),
                      ),
                      TextSpan(
                        text: ordenRentaFija.cantidad,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color:
                          isDarkMode ? AppColors.white : AppColors.primario300,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Valor: ',
                        style: TextStyle(
                          height: 14.4 / 12,
                        ),
                      ),
                      TextSpan(
                        text: ordenRentaFija.valor,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color:
                          isDarkMode ? AppColors.white : AppColors.primario300,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Precio: ',
                        style: TextStyle(
                          height: 14.4 / 12,
                        ),
                      ),
                      TextSpan(
                        text: ordenRentaFija.precio,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color:
                          isDarkMode ? AppColors.white : AppColors.primario300,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Operación: ',
                        style: TextStyle(
                          height: 14.4 / 12,
                        ),
                      ),
                      TextSpan(
                        text: ordenRentaFija.tipoInversion,
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            height: 1,
                            color: ordenRentaFija.tipoInversion == 'Compra'
                                ? AppColors.estadoExito
                                : AppColors.secundariosSec201),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color:
                          isDarkMode ? AppColors.white : AppColors.primario300,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Estado: ',
                        style: TextStyle(
                          height: 14.4 / 12,
                        ),
                      ),
                      TextSpan(
                        text: ordenRentaFija.estado,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Gotham',
                      color:
                          isDarkMode ? AppColors.white : AppColors.primario300,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Cant. ejecutada: ',
                        style: TextStyle(
                          height: 14.4 / 12,
                        ),
                      ),
                      TextSpan(
                        text: ordenRentaFija.cantidad,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              'Precio promedio: ${ordenRentaFija.precio}',
              style: TextStyle(
                fontSize: 12,
                fontFamily: 'Gotham',
                fontWeight: FontWeight.w400,
                color: isDarkMode ? AppColors.white : AppColors.primario300,
                height: 14.4 / 12,
                leadingDistribution: TextLeadingDistribution.even,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
