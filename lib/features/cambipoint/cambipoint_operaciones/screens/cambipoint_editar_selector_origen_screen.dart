import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_cta_coril_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_cambipoint_appbar.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/desplegable_widget.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointEditarSelectorOrigenScreen extends ConsumerStatefulWidget {
  const CambipointEditarSelectorOrigenScreen({super.key});

  @override
  CambipointEditarSelectorOrigenScreenState createState() =>
      CambipointEditarSelectorOrigenScreenState();
}

class CambipointEditarSelectorOrigenScreenState
    extends ConsumerState<CambipointEditarSelectorOrigenScreen> {
  String tipoCuenta = '';
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final cambipointOperacionesState = ref.watch(cambipointOperacionesProvider);
    final cambipointCambiarState = ref.watch(cambipointCambiarProvider);
    // final cuentasBancarias =
    //     ref.watch(cambipointCtasBancariasProvider).ctasBancarias;
    // tipoCuenta = cambipointOperacionesState.tipoCambio == TipoCambio.compra
    //     ? 'Dólares'
    //     : 'Soles';
    return Scaffold(
      appBar: CustomCambipointAppBar(
        onBack: () {
          context.pop();
        },
        text: 'Cuenta de origen',
      ),
      // bottomNavigationBar: Container(
      //   decoration: BoxDecoration(
      //     border: Border(
      //       top: BorderSide(
      //         color: isDarkMode ? AppColors.green21 : AppColors.green20,
      //         width: 2,
      //       ),
      //     ),
      //     color: isDarkMode ? AppColors.greenBackground : Colors.white,
      //   ),
      //   padding: EdgeInsets.only(
      //     left: 24,
      //     right: 24,
      //     top: 20,
      //     bottom: 19 + MediaQuery.of(context).padding.bottom,
      //   ),
      //   child: CustomButton(
      //     text: 'AGREGAR CUENTA BANCARIA',
      //     width: 366,
      //     height: 58,
      //     onTap: () {
      //       routerMobile.push('/cambipoint-nueva-cta-bancaria');
      //     },
      //     fontSize: 16,
      //     fontWeight: FontWeight.w600,
      //     icon: 'assets/icons/plus-icon.svg',
      //   ),
      // ),
      body: Container(
        color: isDarkMode ? AppColors.greenBackground : Colors.white,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              sliver: SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      cambipointOperacionesState.tipoCambio == TipoCambio.venta
                          ? 'assets/icons/peru.svg'
                          : 'assets/icons/usa.svg',
                      width: 30,
                      height: 30,
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Selecciona tu cuenta en ${cambipointOperacionesState.tipoCambio == TipoCambio.venta ? 'soles' : 'dólares'}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                        color: isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 20 / 18,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    const SizedBox(width: 29),
                    FilterContainer(
                      isDarkMode: isDarkMode,
                      text: 'Todos',
                      isSelected:
                          cambipointCambiarState.filterType == FilterType.all,
                      onTap: () {
                        setState(() {
                          ref
                              .read(cambipointCambiarProvider.notifier)
                              .changeFilterType(FilterType.all);
                        });
                      },
                    ),
                    const SizedBox(width: 16),
                    FilterContainer(
                      isDarkMode: isDarkMode,
                      text: 'Coril SAB',
                      isSelected:
                          cambipointCambiarState.filterType == FilterType.coril,
                      onTap: () {
                        setState(() {
                          ref
                              .read(cambipointCambiarProvider.notifier)
                              .changeFilterType(FilterType.coril);
                        });
                      },
                    ),
                    const SizedBox(width: 16),
                    // FilterContainer(
                    //   isDarkMode: isDarkMode,
                    //   text: 'Ctas. Bancarias',
                    //   isSelected: cambipointCambiarState.filterType ==
                    //       FilterType.bancario,
                    //   onTap: () {
                    //     setState(() {
                    //       ref
                    //           .read(cambipointCambiarProvider.notifier)
                    //           .changeFilterType(FilterType.bancario);
                    //     });
                    //   },
                    // ),
                    // const SizedBox(width: 29),
                  ],
                ),
              ),
            ),
            // if (cambipointCambiarState.filterType == FilterType.all ||
            //     cambipointCambiarState.filterType == FilterType.coril)
            SliverPadding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              sliver: SliverToBoxAdapter(
                child: DesplegableWidget(
                  title: (isExpanded) {
                    return Container(
                      width: double.infinity,
                      height: 54,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 16),
                      decoration: BoxDecoration(
                        color: isDarkMode
                            ? AppColors.greenBackgroundPopup
                            : AppColors.green19,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Cuentas Coril SAB',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                              color: isDarkMode
                                  ? AppColors.green14
                                  : AppColors.greenBackground2,
                              height: 20 / 18,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: SvgPicture.asset(
                              isExpanded
                                  ? 'assets/icons/arrow_up.svg'
                                  : 'assets/icons/arrow_down.svg',
                              width: 12,
                              height: 6,
                              colorFilter: ColorFilter.mode(
                                isDarkMode
                                    ? AppColors.green14
                                    : AppColors.greenBackground2,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  content: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: const BoxDecoration(
                      color: Colors.transparent,
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount:
                          cambipointOperacionesState.cuentasCorilOrigen.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 24),
                      itemBuilder: (context, index) {
                        final cuenta =
                            cambipointOperacionesState.cuentasCorilOrigen[index];
                        return CuentaContainerOrigen(
                          isDarkMode: isDarkMode,
                          isSelected: cambipointOperacionesState
                                  .cuentaCorilOrigenSeleccionada?.codigoSab ==
                              cuenta.codigoSab,
                          tipoCuenta: 1,
                          saldo: cuenta.saldo.toDouble(),
                          cuentaNombre: cuenta.nombreCuenta,
                          clienteNombre: cuenta.fullName,
                          codigo: cuenta.codigoSab,
                          portafolio: cuenta.portafolio,
                          cuentaIcono: isDarkMode
                              ? 'assets/icons/coril-icon-dark.svg'
                              : 'assets/icons/coril-icon-light.svg',
                          tipoMoneda: cambipointOperacionesState.tipoCambio ==
                                  TipoCambio.venta
                              ? 'Soles'
                              : 'Dólares',
                          isEnabled: cuenta.tieneSaldo,
                          onTap: () async {
                            setState(() {
                              ref
                                  .read(cambipointOperacionesProvider.notifier)
                                  .changeCuentaCorilOrigenSeleccionada(
                                    CuentaCoril(
                                      fullName: cuenta.fullName,
                                      saldo: cuenta.saldo,
                                      codigoSab: cuenta.codigoSab,
                                      nroDocumento: cuenta.nroDocumento,
                                      nombreCuenta: cuenta.nombreCuenta,
                                      codigoPortafolio: cuenta.codigoPortafolio,
                                      portafolio: cuenta.portafolio,
                                      tieneSaldo: cuenta.tieneSaldo,
                                    ),
                                  );
                            });
                            context.pop();
                          },
                        );
                      },
                    ),
                    // child: Column(
                    //   children: [
                    //     CuentaContainer(
                    //       isDarkMode: isDarkMode,
                    //       isSelected: cambipointOperacionesState
                    //               .cuentaCorilOrigenSeleccionada?.id ==
                    //           '1',
                    //       tipoCuenta: 1,
                    //       saldo: 10000,
                    //       cuentaNombre: 'Grupo coril SAB',
                    //       clienteNombre: 'Diego Garay B.',
                    //       codigo: '5605',
                    //       cuentaIcono: isDarkMode
                    //           ? 'assets/icons/coril-icon-dark.svg'
                    //           : 'assets/icons/coril-icon-light.svg',
                    //       tipoMoneda: cambipointOperacionesState.tipoCambio ==
                    //               TipoCambio.venta
                    //           ? 'Soles'
                    //           : 'Dólares',
                    //       onTap: () async {
                    //         setState(() {
                    //           ref
                    //               .read(
                    //                   cambipointOperacionesProvider.notifier)
                    //               .changeCuentaCorilOrigenSeleccionada(
                    //                 CuentaCoril(
                    //                   id: '1',
                    //                   clienteNombre: 'Diego Garay B.',
                    //                   saldo: '10000',
                    //                   codigo: '5605',
                    //                   tipoCambio: cambipointOperacionesState
                    //                               .tipoCambio ==
                    //                           TipoCambio.venta
                    //                       ? 'Soles'
                    //                       : 'Dólares',
                    //                 ),
                    //               );
                    //         });
                    //         ref
                    //             .read(loaderProvider.notifier)
                    //             .showCambipointLoader();
                    //         await Future.delayed(const Duration(seconds: 2));
                    //         ref
                    //             .read(loaderProvider.notifier)
                    //             .dismissCambipointLoader();
                    //         context.pop();
                    //       },
                    //     ),
                    //     const SizedBox(height: 24),
                    //     CuentaContainer(
                    //       isDarkMode: isDarkMode,
                    //       isSelected: cambipointOperacionesState
                    //               .cuentaCorilOrigenSeleccionada?.id ==
                    //           '2',
                    //       tipoCuenta: 1,
                    //       saldo: 25503.40,
                    //       cuentaNombre: 'Grupo coril SAB',
                    //       clienteNombre: 'Diego Garay B.',
                    //       codigo: '5605',
                    //       cuentaIcono: isDarkMode
                    //           ? 'assets/icons/coril-icon-dark.svg'
                    //           : 'assets/icons/coril-icon-light.svg',
                    //       tipoMoneda: cambipointOperacionesState.tipoCambio ==
                    //               TipoCambio.venta
                    //           ? 'Soles'
                    //           : 'Dólares',
                    //       onTap: () async {
                    //         setState(() {
                    //           ref
                    //               .read(
                    //                   cambipointOperacionesProvider.notifier)
                    //               .changeCuentaCorilOrigenSeleccionada(
                    //                 CuentaCoril(
                    //                   id: '2',
                    //                   clienteNombre: 'Diego Garay B.',
                    //                   saldo: '25503.40',
                    //                   codigo: '5605',
                    //                   tipoCambio: cambipointOperacionesState
                    //                               .tipoCambio ==
                    //                           TipoCambio.venta
                    //                       ? 'Soles'
                    //                       : 'Dólares',
                    //                 ),
                    //               );
                    //         });
                    //         ref
                    //             .read(loaderProvider.notifier)
                    //             .showCambipointLoader();
                    //         await Future.delayed(const Duration(seconds: 2));
                    //         ref
                    //             .read(loaderProvider.notifier)
                    //             .dismissCambipointLoader();
                    //         context.pop();
                    //       },
                    //     ),
                    //   ],
                    // ),
                  ),
                ),
              ),
            ),
            // if (cambipointCambiarState.filterType == FilterType.all ||
            //     cambipointCambiarState.filterType == FilterType.bancario)
            //   SliverPadding(
            //     padding: const EdgeInsets.symmetric(vertical: 24),
            //     sliver: SliverToBoxAdapter(
            //       child: DesplegableWidget(
            //         title: (isExpanded) {
            //           return Container(
            //             width: double.infinity,
            //             height: 54,
            //             padding: const EdgeInsets.symmetric(
            //                 horizontal: 24, vertical: 16),
            //             decoration: BoxDecoration(
            //               color: isDarkMode
            //                   ? AppColors.greenBackgroundPopup
            //                   : AppColors.green19,
            //             ),
            //             child: Row(
            //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //               children: [
            //                 Text(
            //                   'Cuentas Bancarias',
            //                   style: TextStyle(
            //                     fontSize: 18,
            //                     fontWeight: FontWeight.w500,
            //                     color: isDarkMode
            //                         ? AppColors.green14
            //                         : AppColors.greenBackground2,
            //                     height: 20 / 18,
            //                     leadingDistribution:
            //                         TextLeadingDistribution.even,
            //                   ),
            //                 ),
            //                 SizedBox(
            //                   width: 24,
            //                   height: 24,
            //                   child: SvgPicture.asset(
            //                     isExpanded
            //                         ? 'assets/icons/arrow_up.svg'
            //                         : 'assets/icons/arrow_down.svg',
            //                     width: 12,
            //                     height: 6,
            //                     colorFilter: ColorFilter.mode(
            //                       isDarkMode
            //                           ? AppColors.green14
            //                           : AppColors.greenBackground2,
            //                       BlendMode.srcIn,
            //                     ),
            //                   ),
            //                 ),
            //               ],
            //             ),
            //           );
            //         },
            //         content: Container(
            //           width: double.infinity,
            //           padding: const EdgeInsets.all(24),
            //           decoration: const BoxDecoration(
            //             color: Colors.transparent,
            //           ),
            //           child: ListView.separated(
            //             shrinkWrap: true,
            //             physics: const NeverScrollableScrollPhysics(),
            //             itemCount: cuentasBancarias
            //                 .where((cuenta) => cuenta.tipoCambio == tipoCuenta)
            //                 .length,
            //             separatorBuilder: (context, index) =>
            //                 const SizedBox(height: 24),
            //             itemBuilder: (context, index) {
            //               final cuenta = cuentasBancarias
            //                   .where(
            //                       (cuenta) => cuenta.tipoCambio == tipoCuenta)
            //                   .toList()[index];
            //               return CuentaContainer(
            //                 isDarkMode: isDarkMode,
            //                 isSelected: cambipointOperacionesState
            //                         .cuentaBancariaOrigenSeleccionada?.id ==
            //                     cuenta.id,
            //                 tipoCuenta: 2,
            //                 cuentaNombre: cuenta.cuentaNombre,
            //                 clienteNombre: cuenta.clienteNombre,
            //                 codigo: cuenta.nroCuenta,
            //                 cuentaIcono: cuenta.cuentaIcono,
            //                 tipoMoneda: cuenta.tipoCambio,
            //                 onTap: () async {
            //                   setState(() {
            //                     ref
            //                         .read(
            //                             cambipointOperacionesProvider.notifier)
            //                         .changeCuentaBancariaOrigenSeleccionada(
            //                           CuentaBancaria(
            //                             id: cuenta.id,
            //                             clienteNombre: cuenta.clienteNombre,
            //                             cuentaNombre: cuenta.cuentaNombre,
            //                             nroCuenta: cuenta.nroCuenta,
            //                             banco: cuenta.banco,
            //                             cuentaIcono: cuenta.cuentaIcono,
            //                             tipoCambio: cuenta.tipoCambio,
            //                             estado: cuenta.estado,
            //                           ),
            //                         );
            //                   });
            //                   ref
            //                       .read(loaderProvider.notifier)
            //                       .showCambipointLoader();
            //                   await Future.delayed(const Duration(seconds: 2));
            //                   ref
            //                       .read(loaderProvider.notifier)
            //                       .dismissCambipointLoader();
            //                   context.pop();
            //                 },
            //               );
            //             },
            //           ),
            //         ),
            //       ),
            //     ),
            //   ),
          ],
        ),
      ),
    );
  }
}

class CuentaContainerOrigen extends StatefulWidget {
  const CuentaContainerOrigen({
    super.key,
    required this.isDarkMode,
    this.saldo = 0,
    required this.cuentaNombre,
    required this.clienteNombre,
    required this.portafolio,
    required this.codigo,
    required this.cuentaIcono,
    required this.tipoCuenta,
    required this.onTap,
    this.isSelected = false,
    this.tipoMoneda = 'Soles',
    this.isEnabled = true,
  });

  final bool isDarkMode;
  final double saldo;
  final String cuentaNombre;
  final String clienteNombre;
  final String portafolio;
  final String codigo;
  final String cuentaIcono;
  final int tipoCuenta;
  final VoidCallback onTap;
  final bool isSelected;
  final String tipoMoneda;
  final bool isEnabled;

  @override
  State<CuentaContainerOrigen> createState() => _CuentaContainerOrigenState();
}

class _CuentaContainerOrigenState extends State<CuentaContainerOrigen> {
  bool isSelected = false;

  @override
  void initState() {
    super.initState();
    isSelected = widget.isSelected;
  }

  @override
  void didUpdateWidget(CuentaContainerOrigen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected != oldWidget.isSelected) {
      setState(() {
        isSelected = widget.isSelected;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.isEnabled ? widget.onTap : null,
      child: Container(
        width: 366,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: widget.isDarkMode
                ? Colors.transparent
                : isSelected
                    ? AppColors.green10
                    : widget.isEnabled
                        ? AppColors.green2
                        : AppColors.green8,
            width: isSelected && !widget.isDarkMode ? 1.5 : 1,
          ),
          color: widget.isDarkMode ? AppColors.green3 : Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (widget.cuentaIcono.contains('svg'))
                      SvgPicture.asset(
                        widget.cuentaIcono,
                        width: 28,
                        height: 28,
                      ),
                    if (widget.cuentaIcono.contains('png'))
                      Image.asset(
                        widget.cuentaIcono,
                        width: 28,
                        height: 28,
                      ),
                    const SizedBox(width: 12),
                    Text(
                      widget.cuentaNombre,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                        color: widget.isDarkMode
                            ? Colors.white
                            : AppColors.azulCam1,
                        height: 18 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  widget.clienteNombre,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    color: widget.isDarkMode
                        ? Colors.white
                        : AppColors.greenBackground2,
                    height: 20 / 18,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(height: 10),
                if (widget.tipoCuenta == 1)
                  Text(
                    '${widget.portafolio} - Cod: ${widget.codigo} ',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      color: widget.isDarkMode
                          ? Colors.white
                          : AppColors.greenBackground2,
                      height: 16 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                if (widget.tipoCuenta == 2)
                  Text(
                    'Nro de cuenta: ${widget.codigo} ',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      color: widget.isDarkMode
                          ? Colors.white
                          : AppColors.greenBackground2,
                      height: 16 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                const SizedBox(height: 10),
                if (widget.tipoCuenta == 1)
                  RichText(
                    text: TextSpan(
                      text: 'Saldo: ',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                        color: widget.isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 18 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text:
                              '${widget.tipoMoneda == 'Soles' ? 'S/' : '\$'} ${NumberFormatter.format(widget.saldo)}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                            color: widget.isDarkMode
                                ? AppColors.green1
                                : AppColors.green4,
                            height: 18 / 16,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (widget.tipoCuenta == 2)
                  Text(
                    'Moneda: ${widget.tipoMoneda}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      color: widget.isDarkMode
                          ? Colors.white
                          : AppColors.greenBackground2,
                      height: 16 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
              ],
            ),
            Container(
              width: 26,
              height: 26,
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13),
                border: Border.all(
                  color: widget.isDarkMode
                      ? isSelected
                          ? AppColors.green1
                          : AppColors.green5
                      : isSelected
                          ? AppColors.green1
                          : AppColors.green8,
                ),
                color: widget.isDarkMode
                    ? widget.isEnabled
                        ? AppColors.greenBackgroundPopup
                        : AppColors.green5
                    : widget.isEnabled
                        ? AppColors.grisesLightgray07
                        : AppColors.green8,
              ),
              child: isSelected
                  ? Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        color: AppColors.green1,
                      ),
                    )
                  : null,
            )
          ],
        ),
      ),
    );
  }
}

class FilterContainer extends StatefulWidget {
  const FilterContainer({
    super.key,
    required this.isDarkMode,
    required this.text,
    required this.onTap,
    this.isSelected = false,
  });

  final bool isDarkMode;
  final String text;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  State<FilterContainer> createState() => _FilterContainerState();
}

class _FilterContainerState extends State<FilterContainer> {
  bool isSelected = false;
  @override
  void initState() {
    super.initState();
    isSelected = widget.isSelected;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        height: 47,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: widget.isDarkMode
                ? widget.isSelected
                    ? AppColors.green2
                    : AppColors.green5
                : widget.isSelected
                    ? AppColors.green4
                    : AppColors.green8,
          ),
          color:
              widget.isDarkMode ? AppColors.greenBackgroundPopup : Colors.white,
        ),
        child: Center(
          child: Text(
            widget.text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              fontFamily: 'Inter',
              color: widget.isDarkMode
                  ? widget.isSelected
                      ? AppColors.green2
                      : AppColors.green5
                  : widget.isSelected
                      ? AppColors.green4
                      : AppColors.green8,
              height: 18 / 16,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
        ),
      ),
    );
  }
}
