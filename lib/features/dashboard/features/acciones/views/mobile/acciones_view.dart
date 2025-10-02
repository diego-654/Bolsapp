import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/providers/acciones_provider.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/widgets/mobile/acciones_dialog.dart';
import 'package:sab_bolsapp/features/dashboard/features/acciones/widgets/mobile/card_accion.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_moneda.dart';

class AccionesMobileView extends ConsumerStatefulWidget {
  const AccionesMobileView({super.key});

  @override
  AccionesScreenState createState() => AccionesScreenState();
}

class AccionesScreenState extends ConsumerState<AccionesMobileView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final accionesState = ref.watch(accionesProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final monedaState = ref.watch(monedaProvider).tipoMoneda;

    return Scaffold(
      appBar: CustomMenuBar(
        onBack: () {
          AppRouter.pop('/dashboard');
        },
        text: 'Mis acciones',
      ),
      body: Container(
        color: isDarkMode ? AppColors.primariosDarkPri4 : AppColors.casiBlanco2,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.only(
                  left: 25,
                  right: 25,
                  top: 28,
                  bottom: 4,
                ),
                child: Column(
                  children: [
                    Container(
                      height: 136,
                      width: double.infinity,
                      constraints: const BoxConstraints(maxWidth: 364),
                      padding: const EdgeInsets.only(
                        left: 16,
                        right: 16,
                        top: 15,
                        bottom: 15,
                      ),
                      decoration: BoxDecoration(
                        color: isDarkMode ? AppColors.cardDark : Colors.white,
                        border: Border.all(
                          color: isDarkMode
                              ? AppColors.primariosLightPri5
                              : AppColors.primarioLight,
                          width: isDarkMode ? 1 : 0.5,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: isDarkMode
                                      ? AppColors.backgroundDark
                                      : AppColors.casiBlanco2,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    'assets/icons/coins_hand_acciones.svg',
                                    height: 18.1,
                                    width: 18.1,
                                    colorFilter: ColorFilter.mode(
                                      isDarkMode
                                          ? AppColors.secundariosSec08
                                          : AppColors.primario300,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: Text(
                                  'Valor total de mercado',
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
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              SwitchMoneda(
                                onChange: () {
                                  ref
                                      .read(accionesProvider.notifier)
                                      .initData();
                                  ref
                                      .read(accionesProvider.notifier)
                                      .getAcciones();
                                },
                              ),
                            ],
                          ),
                          const Spacer(),
                          Container(
                            height: 1,
                            width: 331,
                            color: AppColors.primarioLight,
                          ),
                          const Spacer(),
                          Text(
                            monedaState == TipoMoneda.pen
                                ? accionesState.accionData
                                        ?.sumaTotalValorMercadoSoles ??
                                    ''
                                : accionesState.accionData
                                        ?.sumaTotalValorMercadoDolares ??
                                    '',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                              height: 38.4 / 32,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 17,
                vertical: 20,
              ),
              sliver: SliverList.separated(
                itemBuilder: (context, index) {
                  return Center(
                    child: CardAccion(
                      accion: accionesState.accionData?.acciones[index],
                      location: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AccionDialog(
                                accion:
                                    accionesState.accionData?.acciones[index]);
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
                itemCount: accionesState.accionData?.acciones.length ?? 0,
              ),
            )
          ],
        ),
      ),
    );
  }
}
