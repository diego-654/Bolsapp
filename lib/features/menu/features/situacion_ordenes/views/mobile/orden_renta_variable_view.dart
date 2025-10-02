import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_horizontal.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/provider/orden_renta_variable_provider.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/widgets/mobile/card_orden_rv.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/widgets/orden_renta_variable_dialog.dart';

class OrdenRentaVariableMobileView extends ConsumerWidget {
  const OrdenRentaVariableMobileView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final ordenRVstate = ref.watch(ordenRentaVariableProvider);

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
                      'Consulta de orden Renta Variable',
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
                      final filtro = ordenRVstate.filtros[index];
                      return FiltroHorizontal(
                        seleccionado: ordenRVstate.filtro ==
                            filtro.enumFiltroOrRentaVariable,
                        label: filtro.nombreFiltroOrRentaVariable,
                        onPress: () {
                          ref
                              .read(ordenRentaVariableProvider.notifier)
                              .changeFiltro(
                                filtro.enumFiltroOrRentaVariable,
                              );
                        },
                      );
                    },
                    separatorBuilder: (context, index) {
                      return const SizedBox(
                        width: 8,
                      );
                    },
                    itemCount: ordenRVstate.filtros.length,
                  ),
                ),
              ),
            ),
          ),
          if (ordenRVstate.filtro ==
              EnumFiltroOrdenRentaVariable.situacionOrden)
            const FiltroSituacionOrden(),
          if (ordenRVstate.filtro == EnumFiltroOrdenRentaVariable.tipoOperacion)
            const FiltroTipoOperacion(),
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
                return Center(
                  child: CardOrdenRV(
                    ordenRentaVariable:
                        ordenRVstate.ordenesRentaVariable[index],
                    location: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return OrdenRentaVariableDialog(
                            ordenRentaVariable:
                                ordenRVstate.ordenesRentaVariable[index],
                          );
                        },
                      );
                    },
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(
                  height: 16,
                );
              },
              itemCount: ordenRVstate.ordenesRentaVariable.length,
            ),
          ),
        ],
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
    final tipoOperacion = ref.watch(ordenRentaVariableProvider).tipoOperacion;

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
                color:
                    isDarkMode ? AppColors.primarioLight : Colors.transparent),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    ref
                        .read(ordenRentaVariableProvider.notifier)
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
                        .read(ordenRentaVariableProvider.notifier)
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
                        .read(ordenRentaVariableProvider.notifier)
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

class FiltroSituacionOrden extends ConsumerWidget {
  const FiltroSituacionOrden({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final situacionOrden = ref.watch(ordenRentaVariableProvider).situacionOrden;

    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.only(left: 15, right: 15, top: 8, bottom: 8),
        decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(
                top: BorderSide(color: AppColors.casiBlanco2, width: 2))),
        width: double.infinity,
        height: 52,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  ref
                      .read(ordenRentaVariableProvider.notifier)
                      .changeSituacionOrden(EnumSituacionOrden.todos);
                },
                child: Container(
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: situacionOrden == EnumSituacionOrden.todos
                        ? AppColors.primario300
                        : AppColors.casiBlanco2,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      'Todos',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: situacionOrden == EnumSituacionOrden.todos
                            ? Colors.white
                            : AppColors.primarioLight,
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
                      .read(ordenRentaVariableProvider.notifier)
                      .changeSituacionOrden(EnumSituacionOrden.atendidas);
                },
                child: Container(
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: situacionOrden == EnumSituacionOrden.atendidas
                        ? AppColors.primario300
                        : AppColors.casiBlanco2,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      'Atendidas',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: situacionOrden == EnumSituacionOrden.atendidas
                            ? Colors.white
                            : AppColors.primarioLight,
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
                      .read(ordenRentaVariableProvider.notifier)
                      .changeSituacionOrden(EnumSituacionOrden.vigentes);
                },
                child: Container(
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: situacionOrden == EnumSituacionOrden.vigentes
                        ? AppColors.primario300
                        : AppColors.casiBlanco2,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      'Vigentes',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: situacionOrden == EnumSituacionOrden.vigentes
                            ? Colors.white
                            : AppColors.primarioLight,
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
                      .read(ordenRentaVariableProvider.notifier)
                      .changeSituacionOrden(EnumSituacionOrden.anuladas);
                },
                child: Container(
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: situacionOrden == EnumSituacionOrden.anuladas
                        ? AppColors.primario300
                        : AppColors.casiBlanco2,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      'Anuladas',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: situacionOrden == EnumSituacionOrden.anuladas
                            ? Colors.white
                            : AppColors.primarioLight,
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
    );
  }
}
