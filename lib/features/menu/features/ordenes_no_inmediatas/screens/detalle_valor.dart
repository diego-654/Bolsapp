import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/providers/ordn_inme_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class DetalleValorScreen extends ConsumerStatefulWidget {
  const DetalleValorScreen({super.key});

  @override
  DetalleValorScreenState createState() => DetalleValorScreenState();
}

class DetalleValorScreenState extends ConsumerState<DetalleValorScreen> {
  String detalleOpcion = 'Tecnico';

  changeDetalleOpcion(String opcion) {
    setState(() {
      detalleOpcion = opcion;
    });
  }

  @override
  void initState() {
    super.initState();

    Future.microtask(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final ordnInmeState = ref.watch(ordnInmeProvider);

    return Scaffold(
      appBar: CustomMenuBar(
        text: 'Detalle de Valor',
        onBack: () {
          context.pop();
        },
      ),
      bottomSheet: Container(
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.appBarDark : Colors.white,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 30),
        height: 91,
        width: double.infinity,
        child: Center(
          child: ButtonSession(
            colorBackground:
                isDarkMode ? AppColors.estadoExito : AppColors.ctaC300,
            textButton: ordnInmeState.tipoAccion == TipoAccion.comprar
                ? 'COMPRAR'
                : 'VENDER',
            functionButton: () {
              context.push('/ord-no-inme/ingreso-orden');
            },
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          color:
              isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
          border: Border(
            top: BorderSide(
              color: isDarkMode ? Colors.transparent : AppColors.griseslight,
              width: 2.0,
            ),
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 16, vertical: 10),
              sliver: DecoratedSliver(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: isDarkMode ? AppColors.cardDark : Colors.white),
                sliver: SliverToBoxAdapter(
                  child: Container(
                    height: 144,
                    padding: const EdgeInsets.only(
                      left: 16,
                      right: 16,
                      top: 16,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: SvgPicture.asset(
                                'assets/icons/falabella.svg',
                                height: 50,
                                width: 50,
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'ALICORT',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColors.primario300,
                                    height: 19.2 / 16,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                Text(
                                  'ALICORP S.A.A',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColors.primario300,
                                    height: 14.4 / 12,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'S/. 105.620.00 ',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColors.primario300,
                                    height: 19.2 / 16,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                Text(
                                  '2.201%',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: isDarkMode
                                        ? AppColors.estadoExito03
                                        : AppColors.estadoExito,
                                    height: 12 / 12,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Container(
                          width: 197,
                          height: 42,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 11),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: isDarkMode
                                      ? AppColors.ctaC300
                                      : AppColors.textNoSeleccionado)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SvgPicture.asset(
                                'assets/icons/heart.svg',
                                height: 16.7,
                                width: 15,
                                colorFilter: ColorFilter.mode(
                                    isDarkMode
                                        ? AppColors.ctaC300
                                        : AppColors.textNoSeleccionado,
                                    BlendMode.srcIn),
                              ),
                              Text(
                                'Agregar a favoritos',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: isDarkMode
                                      ? AppColors.ctaC300
                                      : AppColors.textNoSeleccionado,
                                  height: 16.8 / 14,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 16, vertical: 10),
              sliver: DecoratedSliver(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: isDarkMode ? AppColors.cardDark : Colors.white),
                sliver: SliverToBoxAdapter(
                  child: Container(
                    height: 637,
                    padding: const EdgeInsets.only(
                      left: 16,
                      right: 16,
                      top: 25,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: GestureDetector(
                        //         onTap: () {
                        //           changeDetalleOpcion('Informacion');
                        //         },
                        //         child: Container(
                        //           height: 30,
                        //           decoration: BoxDecoration(
                        //               border: Border(
                        //                   bottom: BorderSide(
                        //                       color:
                        //                           detalleOpcion == 'Informacion'
                        //                               ? AppColors.ctaC300
                        //                               : AppColors
                        //                                   .secundariosSec08))),
                        //           child: Center(
                        //             child: Text(
                        //               'Información',
                        //               style: TextStyle(
                        //                 fontSize: 15,
                        //                 fontWeight: FontWeight.w400,
                        //                 color: switchState.isDarkMode
                        //                     ? detalleOpcion == 'Informacion'
                        //                         ? Colors.white
                        //                         : AppColors.textNoSeleccionado
                        //                     : detalleOpcion == 'Informacion'
                        //                         ? AppColors.ctaC300
                        //                         : AppColors.primario300,
                        //                 height: 18 / 15,
                        //                 leadingDistribution:
                        //                     TextLeadingDistribution.even,
                        //               ),
                        //             ),
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //     Expanded(
                        //       child: GestureDetector(
                        //         onTap: () {
                        //           changeDetalleOpcion('Tecnico');
                        //         },
                        //         child: Container(
                        //           height: 30,
                        //           decoration: BoxDecoration(
                        //               border: Border(
                        //                   bottom: BorderSide(
                        //                       color: detalleOpcion == 'Tecnico'
                        //                           ? AppColors.ctaC300
                        //                           : AppColors
                        //                               .secundariosSec08))),
                        //           child: Center(
                        //             child: Text(
                        //               'Técnico',
                        //               style: TextStyle(
                        //                 fontSize: 15,
                        //                 fontWeight: FontWeight.w400,
                        //                 color: switchState.isDarkMode
                        //                     ? detalleOpcion == 'Tecnico'
                        //                         ? Colors.white
                        //                         : AppColors.textNoSeleccionado
                        //                     : detalleOpcion == 'Tecnico'
                        //                         ? AppColors.ctaC300
                        //                         : AppColors.primario300,
                        //                 height: 18 / 15,
                        //                 leadingDistribution:
                        //                     TextLeadingDistribution.even,
                        //               ),
                        //             ),
                        //           ),
                        //         ),
                        //       ),
                        //     )
                        //   ],
                        // ),
                        // const SizedBox(
                        //   height: 15,
                        // ),
                        if (detalleOpcion == 'Tecnico') ...[
                          Row(
                            children: [
                              Text(
                                'Indicadores',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 19.2 / 16,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: SvgPicture.asset(
                                    'assets/icons/info_circle.svg',
                                    height: 22,
                                    width: 22,
                                    colorFilter: ColorFilter.mode(
                                        isDarkMode
                                            ? AppColors.secundariosSec08
                                            : AppColors.ctaC300,
                                        BlendMode.srcIn)),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          const IndicadoresCard(),
                          const SizedBox(
                            height: 16,
                          ),
                          Row(
                            children: [
                              Text(
                                'Líneas de profundidad',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 19.2 / 16,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: SvgPicture.asset(
                                    'assets/icons/info_circle.svg',
                                    height: 22,
                                    width: 22,
                                    colorFilter: ColorFilter.mode(
                                        isDarkMode
                                            ? AppColors.secundariosSec08
                                            : AppColors.ctaC300,
                                        BlendMode.srcIn)),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          const ProfundidadCard(),
                        ],
                        if (detalleOpcion == 'Informacion') ...[
                          Text(
                            'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industrys standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen.',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? AppColors.griseslight
                                  : AppColors.grisColor,
                              height: 18 / 15,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          )
                        ]
                      ],
                    ),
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

class ProfundidadCard extends ConsumerWidget {
  const ProfundidadCard({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                    border: Border(
                        bottom: BorderSide(color: AppColors.primarioLight))),
                child: Container(
                  padding: const EdgeInsets.only(right: 23),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mejor compra',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 14.4 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const SizedBox(
                        height: 7,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'S/. 6.56',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.estadoExito,
                              height: 16.8 / 14,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: SvgPicture.asset(
                                    'assets/icons/trend-up-01.svg',
                                    height: 16,
                                    width: 16,
                                    colorFilter: ColorFilter.mode(
                                        isDarkMode
                                            ? AppColors.secundariosSec08
                                            : AppColors.primarioLight,
                                        BlendMode.srcIn)),
                              ),
                              Text(
                                '3724',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 14.4 / 12,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.only(right: 23, top: 12.5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cantidad',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color:
                                isDarkMode ? Colors.white : AppColors.ctaC300,
                            height: 12 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 24.5,
                        ),
                        Text(
                          '3724',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Text(
                          '5000',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Compra',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color:
                                isDarkMode ? Colors.white : AppColors.ctaC300,
                            height: 12 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 24.5,
                        ),
                        Text(
                          'S/.6.56',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Text(
                          'S/.6.56',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          height: 200,
          width: 1,
          color: AppColors.primarioLight,
        ),
        Expanded(
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                    border: Border(
                        bottom: BorderSide(color: AppColors.primarioLight))),
                child: Container(
                  padding: const EdgeInsets.only(left: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Mejor venta',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 14.4 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const SizedBox(
                        height: 7,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: SvgPicture.asset(
                                    'assets/icons/trend-up-01.svg',
                                    height: 16,
                                    width: 16,
                                    colorFilter: ColorFilter.mode(
                                        isDarkMode
                                            ? AppColors.secundariosSec08
                                            : AppColors.primarioLight,
                                        BlendMode.srcIn)),
                              ),
                              Text(
                                '3724',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: isDarkMode
                                      ? Colors.white
                                      : AppColors.primario300,
                                  height: 14.4 / 12,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'S/. 6.56',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.estadosError01,
                              height: 16.8 / 14,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.only(left: 18, top: 12.5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Venta',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color:
                                isDarkMode ? Colors.white : AppColors.ctaC300,
                            height: 12 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 24.5,
                        ),
                        Text(
                          '3724',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Text(
                          '5000',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Cantidad',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color:
                                isDarkMode ? Colors.white : AppColors.ctaC300,
                            height: 12 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 24.5,
                        ),
                        Text(
                          '3724',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Text(
                          '5000',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                            height: 14.4 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class IndicadoresCard extends ConsumerWidget {
  const IndicadoresCard({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Container(
      height: 204,
      padding: const EdgeInsets.only(top: 16, right: 15, left: 15),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: isDarkMode
              ? AppColors.primariosDarkPri3
              : AppColors.grisesLightgray07),
      child: const Column(
        children: [
          ItemIndicador(
            name: 'Cierre anterior',
            value: 'S/ 7.0',
          ),
          ItemIndicador(
            name: 'Precio máximo',
            value: 'S/ 7.0',
          ),
          ItemIndicador(
            name: 'Precio mínimo',
            value: 'S/ 7.0',
          ),
          ItemIndicador(
            name: 'Volumen',
            value: '6,300.0',
          ),
          ItemIndicador(
            name: 'Valor volumen',
            value: 'S/ 44,122.8',
            linea: false,
          ),
        ],
      ),
    );
  }
}

class ItemIndicador extends ConsumerWidget {
  const ItemIndicador({
    super.key,
    required this.name,
    required this.value,
    this.linea = true,
  });

  final String name;
  final String value;
  final bool linea;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Column(
      children: [
        Container(
          height: 30,
          decoration: BoxDecoration(
              border: linea
                  ? const Border(
                      bottom: BorderSide(color: AppColors.primarioLight))
                  : null),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 14.4 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 14.4 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 7.5,
        )
      ],
    );
  }
}
