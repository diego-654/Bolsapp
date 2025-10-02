import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/widgets/mobile/tipos_instrumento_dialog.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_fecha_registro_mobile2.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_horizontal.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/provider/orden_renta_fija_provider.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/widgets/mobile/card_orden_rf.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/widgets/orden_renta_fija_dialog.dart';

class OrdenRentaFijaMobileView extends ConsumerWidget {
  const OrdenRentaFijaMobileView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final ordenRFstate = ref.watch(ordenRentaFijaProvider);

    return Scaffold(
      backgroundColor:
          isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
      appBar: CustomMenuBar(
        onBack: () {
          AppRouter.pop('/situacion-ordenes');
        },
        text: 'Situación de ordenes',
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.transparent : Colors.white,
              ),
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 24,
                bottom: 10,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      'Consulta de orden Renta Fija',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 21.6 / 18,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 35,
                  ),
                  Text(
                    'Buscar orden por:',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 18 / 15,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
              ),
            ),
          ),
          DecoratedSliver(
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.transparent : Colors.white,
            ),
            sliver: SliverPadding(
              padding: const EdgeInsets.only(
                bottom: 16,
              ),
              sliver: SliverToBoxAdapter(
                child: SizedBox(
                    height: 35,
                    child: ListView.separated(
                      padding: const EdgeInsets.only(
                        left: 16,
                        right: 16,
                      ),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return FiltroHorizontal(
                          seleccionado: ordenRFstate.filtro ==
                              ordenRFstate.filtros[index].enumFiltroOrRentaFija,
                          label: ordenRFstate
                              .filtros[index].nombreFiltroOrRentaFija,
                          onPress: () {
                            ref
                                .read(ordenRentaFijaProvider.notifier)
                                .changeFiltro(
                                  ordenRFstate
                                      .filtros[index].enumFiltroOrRentaFija,
                                );
                            if (ordenRFstate
                                    .filtros[index].enumFiltroOrRentaFija ==
                                EnumFiltroOrdenRentaFija.tipoInstrumento) {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return const TiposInstrumentoDialog();
                                },
                              );
                            }
                          },
                        );
                      },
                      separatorBuilder: (context, index) {
                        return const SizedBox(
                          width: 8,
                        );
                      },
                      itemCount: ordenRFstate.filtros.length,
                    )),
              ),
            ),
          ),
          if (ordenRFstate.filtro == EnumFiltroOrdenRentaFija.tipoOperacion)
            const FiltroTipoOperacion(),
          if (ordenRFstate.filtro == EnumFiltroOrdenRentaFija.fechaRegistro)
            FiltroFechaRegistroMobile2(
              fechaDesde: ordenRFstate.fechaRegistroDesde,
              fechaHasta: ordenRFstate.fechaRegistroHasta,
              textoConfirmacion: 'Buscar orden',
              buscar: (fechaDesde, fechaHasta) {
                ref
                    .read(ordenRentaFijaProvider.notifier)
                    .changeFiltroFecha(fechaDesde, fechaHasta);
              },
            ),
          // if (ordenRFstate.filtro == EnumFiltroOrdenRentaFija.tipoInstrumento)
          // const FiltroTipoOrden(),
          SliverPadding(
            padding: const EdgeInsets.only(top: 20, bottom: 25),
            sliver: SliverToBoxAdapter(
              child: Text(
                'Mis ordenes',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 19.2 / 16,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              bottom: 40,
            ),
            sliver: SliverList.separated(
              itemBuilder: (context, index) {
                return CardOrdenRF(
                    ordenRentaFija: ordenRFstate.ordenesRentaFija[index],
                    location: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return OrdenRentaFijaDialog(
                            ordenRentaFija:
                                ordenRFstate.ordenesRentaFija[index],
                          );
                        },
                      );
                    });
              },
              separatorBuilder: (context, index) {
                return const SizedBox(
                  height: 16,
                );
              },
              itemCount: ordenRFstate.ordenesRentaFija.length,
            ),
          ),
        ],
      ),
    );
  }
}

class FiltroTipoOrden extends ConsumerWidget {
  const FiltroTipoOrden({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final tipoOrden = ref.watch(ordenRentaFijaProvider).tipoOrden;

    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.only(
          left: 15,
          right: 15,
          top: 12,
          bottom: 12,
        ),
        decoration: const BoxDecoration(
          color: AppColors.primario300,
        ),
        width: double.infinity,
        height: 70,
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 7,
            horizontal: 7,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: isDarkMode ? AppColors.primarioLight : Colors.transparent,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref
                        .read(ordenRentaFijaProvider.notifier)
                        .changeTipoOrden(EnumTipoOrden.bonos);
                  },
                  child: Container(
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: tipoOrden == EnumTipoOrden.bonos
                          ? AppColors.ctaC300
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        'Bonos',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: tipoOrden == EnumTipoOrden.bonos
                              ? Colors.white
                              : AppColors.primario300,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref
                        .read(ordenRentaFijaProvider.notifier)
                        .changeTipoOrden(EnumTipoOrden.facturas);
                  },
                  child: Container(
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: tipoOrden == EnumTipoOrden.facturas
                          ? AppColors.ctaC300
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        'Facturas',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: tipoOrden == EnumTipoOrden.facturas
                              ? Colors.white
                              : AppColors.primario300,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref
                        .read(ordenRentaFijaProvider.notifier)
                        .changeTipoOrden(EnumTipoOrden.icps);
                  },
                  child: Container(
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: tipoOrden == EnumTipoOrden.icps
                          ? AppColors.ctaC300
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        'ICPs',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: tipoOrden == EnumTipoOrden.icps
                              ? Colors.white
                              : AppColors.primario300,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref
                        .read(ordenRentaFijaProvider.notifier)
                        .changeTipoOrden(EnumTipoOrden.bonos);
                  },
                  child: Container(
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: tipoOrden == EnumTipoOrden.letras
                          ? AppColors.ctaC300
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        'Letras',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: tipoOrden == EnumTipoOrden.letras
                              ? Colors.white
                              : AppColors.primario300,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class FiltroTipoOperacion extends ConsumerWidget {
  const FiltroTipoOperacion({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final tipoOperacion = ref.watch(ordenRentaFijaProvider).tipoOperacion;

    return SliverToBoxAdapter(
      child: Container(
        padding:
            const EdgeInsets.only(left: 38.5, right: 38.5, top: 12, bottom: 12),
        decoration: const BoxDecoration(
          color: AppColors.primario300,
        ),
        width: double.infinity,
        height: 70,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 7),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: isDarkMode ? AppColors.primarioLight : Colors.transparent,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref
                        .read(ordenRentaFijaProvider.notifier)
                        .changeTipoOperacion(EnumTipoOperacion.todos);
                  },
                  child: Container(
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: tipoOperacion == EnumTipoOperacion.todos
                          ? AppColors.ctaC300
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        'Todos',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: tipoOperacion == EnumTipoOperacion.todos
                              ? Colors.white
                              : AppColors.primario300,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                width: 6,
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref
                        .read(ordenRentaFijaProvider.notifier)
                        .changeTipoOperacion(EnumTipoOperacion.compra);
                  },
                  child: Container(
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: tipoOperacion == EnumTipoOperacion.compra
                          ? AppColors.estadoExito
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        'Compra',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: tipoOperacion == EnumTipoOperacion.compra
                              ? Colors.white
                              : AppColors.primario300,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                width: 6,
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref
                        .read(ordenRentaFijaProvider.notifier)
                        .changeTipoOperacion(EnumTipoOperacion.venta);
                  },
                  child: Container(
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: tipoOperacion == EnumTipoOperacion.venta
                          ? AppColors.secundariosSec201
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        'Venta',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: tipoOperacion == EnumTipoOperacion.venta
                              ? Colors.white
                              : AppColors.primario300,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
