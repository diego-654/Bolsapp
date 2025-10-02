import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/providers/deudor_provider.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/widgets/mobile/deudor_dialog.dart';
import 'package:sab_bolsapp/features/dashboard/features/deudor/widgets/web/card_deudor.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_moneda_2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class DeudorViewWeb extends ConsumerStatefulWidget {
  const DeudorViewWeb({super.key});

  @override
  DeudorViewWebState createState() => DeudorViewWebState();
}

class DeudorViewWebState extends ConsumerState<DeudorViewWeb> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final deudorState = ref.watch(deudorProvider);

    ref.listen(monedaProvider, (oldState, newState) {
      ref.read(deudorProvider.notifier).initData();
      ref.read(deudorProvider.notifier).getReporteDeudas();
    });

    return Scaffold(
      body: Column(
        children: [
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () {
                context.go('/dashboard');
              },
              child: Container(
                padding: const EdgeInsets.only(
                  top: 24,
                  bottom: 12,
                ),
                margin: const EdgeInsets.only(
                  left: 32,
                  right: 32,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isDarkMode
                          ? AppColors.primarioLight
                          : AppColors.azul4,
                      width: 0.5,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/chevron-right.svg',
                      height: 28,
                      width: 28,
                      colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.secundariosSec03
                            : AppColors.secundariosSec03,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(
                      width: 16,
                    ),
                    Text(
                      'Reporte Deudor',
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
              ),
            ),
          ),
          const SizedBox(
            height: 28,
          ),
          const SwitchMoneda2(),
          const SizedBox(
            height: 24,
          ),
          Expanded(
            child: Container(
              color: isDarkMode ? AppColors.appBarDark : Colors.transparent,
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      decoration: BoxDecoration(
                        color:
                            isDarkMode ? AppColors.appBarDark : AppColors.white,
                        border: Border(
                          bottom: BorderSide(
                            color: isDarkMode
                                ? AppColors.primariosLightPri5
                                : AppColors.primariosLightPri5,
                          ),
                        ),
                      ),
                      height: 59,
                      child: Row(
                        children: encabezados.map((e) {
                          return Expanded(
                            flex: e.flex,
                            child: Center(
                              child: Text(
                                e.label,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: isDarkMode
                                      ? AppColors.bodyB2B2Book
                                      : AppColors.secundariosSec09,
                                  height: 16.8 / 14,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  SliverList.builder(
                    itemBuilder: (context, index) {
                      return CardDeudorWeb(
                        reporteDeuda: deudorState.reporteDeudas[index],
                        onPress: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return DeudorDialog(
                                reporteDeudor: deudorState.reporteDeudas[index],
                              );
                            },
                          );
                        },
                      );
                    },
                    itemCount: deudorState.reporteDeudas.length,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

List<Encabezado> encabezados = [
  Encabezado(label: 'Valor', flex: 100),
  Encabezado(label: 'Cant. Acciones', flex: 100),
  Encabezado(label: 'Valor de negociación', flex: 100),
  Encabezado(label: 'Valor actual', flex: 100),
  Encabezado(label: 'Valor al vencimiento', flex: 100),
  Encabezado(label: 'Fecha de ejecución', flex: 100),
  Encabezado(label: '', flex: 100),
];

class Encabezado {
  String label;
  int flex;
  Encabezado({
    required this.label,
    required this.flex,
  });
}
