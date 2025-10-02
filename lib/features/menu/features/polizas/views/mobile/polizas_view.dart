import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/provider/poliza_provider.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/widgets/mobile/card_poliza.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/widgets/input_poliza.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/widgets/mobile/poliza_dialog.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/widgets/tipos_mercado_dialog.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_fecha_registro_mobile.dart';
import 'package:sab_bolsapp/features/shared/widgets/filtro_horizontal.dart';

class PolizasMobileView extends ConsumerStatefulWidget {
  const PolizasMobileView({super.key});

  @override
  PolizasMobileViewState createState() => PolizasMobileViewState();
}

class PolizasMobileViewState extends ConsumerState<PolizasMobileView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final polizasState = ref.watch(polizasProvider);

    return Scaffold(
      appBar: CustomMenuBar(
        onBack: () {
          AppRouter.pop('/menu-dashboard');
        },
        text: 'Pólizas',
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
              ),
              child: Column(
                children: [
                  Text(
                    'Consulta de Pólizas al\n${DateFormat('dd/MM/yyyy').format(DateTime.now())}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 21.6 / 18,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Buscar Póliza por:',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 18 / 15,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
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
                top: 10,
                bottom: 20,
              ),
              sliver: SliverToBoxAdapter(
                child: SizedBox(
                  height: 35,
                  child: ListView.separated(
                    padding: const EdgeInsets.only(
                      right: 16,
                      left: 16,
                    ),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final filtroPoliza = polizasState.filtrosPoliza[index];

                      return FiltroHorizontal(
                        seleccionado: polizasState.filtroPoliza ==
                            filtroPoliza.enumFiltroPoliza,
                        label: filtroPoliza.nombreFiltroPoliza,
                        onPress: () {
                          ref.read(polizasProvider.notifier).changeFiltroPoliza(
                                filtroPoliza.enumFiltroPoliza,
                              );
                          if (filtroPoliza.enumFiltroPoliza ==
                              EnumFiltroPoliza.tipoMercado) {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return const TiposMercadoDialog();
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
                    itemCount: polizasState.filtrosPoliza.length,
                  ),
                ),
              ),
            ),
          ),
          if (polizasState.filtroPoliza == EnumFiltroPoliza.numeroPoliza)
            const FiltroNumeroPoliza(),
          if (polizasState.filtroPoliza == EnumFiltroPoliza.fechaRegistro)
            //Hacerlo funcionar con FiltroFechaRegistroMobile2
            FiltroFechaRegistroMobile(
              fechaDesde: polizasState.fechaRegistroDesde,
              fechaHasta: polizasState.fechaRegistroHasta,
              textoConfirmacion: 'Buscar Póliza',
              buscar: (fechaDesde, fechaHasta) {
                ref
                    .read(polizasProvider.notifier)
                    .changeFiltroFecha(fechaDesde, fechaHasta);
              },
            ),
          if (polizasState.filtroPoliza == EnumFiltroPoliza.tipoOperacion)
            const FiltroTipoOperacion(),
          // if (polizasState.filtroPoliza == EnumFiltroPoliza.tipoMercado)
          //   const FiltroTipoMercado(),
          SliverPadding(
            padding: const EdgeInsets.only(
              top: 24,
              right: 16,
              left: 16,
              bottom: 40,
            ),
            sliver: SliverList.separated(
              itemBuilder: (context, index) {
                return CardPolizamobile(
                  poliza: polizasState.polizas[index],
                  onPress: () {
                    ref
                        .read(polizasProvider.notifier)
                        .changeDescargaExito(false);
                    showDialog(
                      context: context,
                      builder: (context) {
                        return PolizaDialog(
                          poliza: polizasState.polizas[index],
                        );
                      },
                    );
                  },
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(
                  height: 16,
                );
              },
              itemCount: polizasState.polizas.length,
            ),
          ),
        ],
      ),
    );
  }
}

class FiltroTipoMercado extends ConsumerWidget {
  const FiltroTipoMercado({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final tipoMercado = ref.watch(polizasProvider).tipoMercado;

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
                    ref.read(polizasProvider.notifier).changeTipoMercado(
                          EnumTipoMercado.extranjero,
                        );

                    ref.read(polizasProvider.notifier).getPolizas();
                  },
                  child: Container(
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: tipoMercado == EnumTipoMercado.extranjero
                          ? AppColors.ctaC300
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        'Mercado Extranjero',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: tipoMercado == EnumTipoMercado.extranjero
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
                    ref.read(polizasProvider.notifier).changeTipoMercado(
                          EnumTipoMercado.nacional,
                        );

                    ref.read(polizasProvider.notifier).getPolizas();
                  },
                  child: Container(
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: tipoMercado == EnumTipoMercado.nacional
                          ? AppColors.ctaC300
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        'Mercado Nacional',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: tipoMercado == EnumTipoMercado.nacional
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
    final tipoOperacion = ref.watch(polizasProvider).tipoOperacion;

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
                    ref.read(polizasProvider.notifier).changeTipoOperacion(
                          EnumTipoOperacion.todos,
                        );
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
                      child: Text('Todos',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: tipoOperacion == EnumTipoOperacion.todos
                                ? Colors.white
                                : AppColors.primario300,
                            height: 16.8 / 14,
                            leadingDistribution: TextLeadingDistribution.even,
                          )),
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
                    ref.read(polizasProvider.notifier).changeTipoOperacion(
                          EnumTipoOperacion.compra,
                        );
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
                      child: Text('Compra',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: tipoOperacion == EnumTipoOperacion.compra
                                ? Colors.white
                                : AppColors.primario300,
                            height: 16.8 / 14,
                            leadingDistribution: TextLeadingDistribution.even,
                          )),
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
                    ref.read(polizasProvider.notifier).changeTipoOperacion(
                          EnumTipoOperacion.venta,
                        );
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
                      child: Text('Venta',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: tipoOperacion == EnumTipoOperacion.venta
                                ? Colors.white
                                : AppColors.primario300,
                            height: 16.8 / 14,
                            leadingDistribution: TextLeadingDistribution.even,
                          )),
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

class FiltroNumeroPoliza extends ConsumerWidget {
  const FiltroNumeroPoliza({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final polizasState = ref.watch(polizasProvider);

    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
        ),
        color: AppColors.primario300,
        width: double.infinity,
        height: 74,
        child: Row(
          children: [
            Expanded(
                child: InputPoliza(
                    value: polizasState.numeroPoliza,
                    onChanged: (value) {
                      ref
                          .read(polizasProvider.notifier)
                          .changeNumeroPoliza(value);
                    })),
            const SizedBox(
              width: 23,
            ),
            GestureDetector(
              onTap: () async {
                ref
                    .read(polizasProvider.notifier)
                    .changeFiltroPoliza(EnumFiltroPoliza.todos);
                ref.read(polizasProvider.notifier).initData();
                await ref.read(polizasProvider.notifier).getPolizas();
              },
              child: const Text('Cancelar',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    height: 16 / 16,
                    leadingDistribution: TextLeadingDistribution.even,
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
