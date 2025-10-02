import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/features/external/login/widgets/button_session.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/providers/ordn_inme_provider.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/input_cantidad_orden.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/input_precio_orden.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/web/input_precio_orden_web.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/web/input_tipo_orden_web.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/web/input_tipo_vigencia_web.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/web/listado_acciones_dialog.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/widgets/web/orden_exito_dialog.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class IngresoOrdenWebView extends ConsumerStatefulWidget {
  const IngresoOrdenWebView({super.key});

  @override
  IngresoOrdenWebViewState createState() => IngresoOrdenWebViewState();
}

class IngresoOrdenWebViewState extends ConsumerState<IngresoOrdenWebView> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(ordnInmeProvider.notifier).initDataIngresoOrden();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.appBarDark : AppColors.casiBlanco2,
        border: Border(
          top: BorderSide(
            color: isDarkMode ? Colors.transparent : AppColors.casiBlanco2,
            width: 2.0,
          ),
        ),
      ),
      child: const CustomScrollView(
        slivers: [
          DetalleValor(),
          RegistroOrden(),
        ],
      ),
    );
  }
}

class RegistroOrden extends ConsumerWidget {
  const RegistroOrden({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final ordnInmeState = ref.watch(ordnInmeProvider);

    return SliverToBoxAdapter(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 60),
            decoration: BoxDecoration(
                color: isDarkMode
                    ? AppColors.primariosDarkPri3
                    : AppColors.grisesLightgray07),
            child: Column(
              children: [
                Text(
                  'Registre su órden',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 19.2 / 16,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                Row(
                  children: [
                    SizedBox(
                      height: 34,
                      width: 160,
                      child: InputTipoOrdenWeb(
                          borderRadius: 8,
                          tipoOrden:
                              ordnInmeState.negociacionPrecio?.valor ?? '',
                          function: () {}),
                    ),
                    const SizedBox(width: 25),
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Text(
                        'Cantidad',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 14.4 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 34,
                      width: 72,
                      child: InputCantidadOrden(
                          labelText: '',
                          ordenCantidad: ordnInmeState.cantidadOrden,
                          onChangedordenCantidad: (ordenCantidad) {}),
                    ),
                    const SizedBox(width: 25),
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Text(
                        'Precio',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 14.4 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 72,
                      height: 34,
                      child: InputPrecioOrden(
                          labelText: '',
                          ordenPrecio: ordnInmeState.precioOrden,
                          onChangedordenPrecio: (ordenPrecio) {}),
                    ),
                    const Spacer(),
                    ButtonSession(
                      colorBackground: AppColors.estadoExito,
                      textButton: 'Comprar',
                      fontSize: 12,
                      functionButton: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return const OrdenExitoDialog();
                          },
                        );
                      },
                      height: 34,
                      width: 152,
                      borderRadius: 8,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 24,
                ),
                Row(
                  children: [
                    SizedBox(
                      height: 34,
                      width: 160,
                      child: InputPrecioOrdenWeb(
                        ordenPrecio: ordnInmeState.enCartera,
                        onChangedordenPrecio: (text) {},
                        labelText: 'En cartera: 290',
                      ),
                    ),
                    const SizedBox(width: 20),
                    SizedBox(
                      height: 34,
                      width: 127,
                      child: InputTipoVigenciaWeb(
                          tipoVigencia:
                              ordnInmeState.tipoVigencia?.descripcion ?? '',
                          function: () {}),
                    ),
                    const SizedBox(width: 20),
                    SizedBox(
                      height: 34,
                      width: 146,
                      child: InputTipoVigenciaWeb(
                          labelText: 'Tipo de Mercado',
                          tipoVigencia:
                              ordnInmeState.tipoVigencia?.descripcion ?? '',
                          function: () {}),
                    ),
                    const Spacer(),
                    ButtonSession(
                      colorBorder: AppColors.estadosError01,
                      textButton: 'Vender',
                      colorText: AppColors.estadosError01,
                      colorBackground: Colors.transparent,
                      fontSize: 12,
                      functionButton: () {},
                      height: 34,
                      width: 152,
                      borderRadius: 8,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            color: isDarkMode ? Colors.transparent : AppColors.casiBlanco2,
            child: Column(
              children: [
                const SizedBox(
                  height: 60,
                ),
                Text(
                  'Contrary to popular belief, Lorem Ipsum is not simply \nrandom text. It has roots.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 16.8 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                ButtonSession(
                  textButton: 'Ver acciones',
                  functionButton: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return const ListadoAccionesDialog();
                      },
                    );
                  },
                  fontSize: 14,
                  borderRadius: 8,
                  height: 42,
                  width: 196,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class DetalleValor extends ConsumerWidget {
  const DetalleValor({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return DecoratedSliver(
      decoration: BoxDecoration(
          color: isDarkMode ? AppColors.appBarDark : Colors.white),
      sliver: SliverToBoxAdapter(
        child: Container(
          height: 107,
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Image.network(
                  'https://www.grupocoril.com/uploads/sab/icono-alicorp.png',
                  fit: BoxFit.cover,
                  height: 36,
                  width: 36,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 15),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ALICORT',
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
                      height: 4,
                    ),
                    SizedBox(
                      width: 130,
                      child: Text(
                        'ALICORP S.A.A',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 14.4 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'S/. 105.620.00 ',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 19.2 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  const Text(
                    '2.201%',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.estadoExito,
                      height: 12 / 12,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Container(
                width: 197,
                height: 42,
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                        color: isDarkMode
                            ? AppColors.primarioLight
                            : AppColors.primario300)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/heart.svg',
                      height: 16.7,
                      width: 15,
                      colorFilter: ColorFilter.mode(
                          isDarkMode
                              ? AppColors.primarioLight
                              : AppColors.primario300,
                          BlendMode.srcIn),
                    ),
                    Text(
                      'Agregar a favoritos',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: isDarkMode
                            ? AppColors.primarioLight
                            : AppColors.primario300,
                        height: 16.8 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
