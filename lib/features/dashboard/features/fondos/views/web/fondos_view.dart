import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/widgets/web/card_fondo.dart';
import 'package:sab_bolsapp/features/dashboard/features/fondos/providers/fondos_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/switch_moneda.dart';

class FondosWebView extends ConsumerStatefulWidget {
  const FondosWebView({super.key});

  @override
  FondosWebViewState createState() => FondosWebViewState();
}

class FondosWebViewState extends ConsumerState<FondosWebView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final fondosState = ref.watch(fondosProvider);
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    ref.listen(monedaProvider, (oldState, newState) {
      ref.read(fondosProvider.notifier).initData();
      ref.read(fondosProvider.notifier).getFondos();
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
                      'Fondos',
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
          Expanded(
            child: Container(
              color: isDarkMode ? AppColors.appBarDark : Colors.transparent,
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      padding: const EdgeInsets.only(
                        top: 32,
                      ),
                      color: isDarkMode
                          ? AppColors.primariosDarkPri4
                          : Colors.transparent,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(
                            child: Container(
                              height: 73,
                              constraints: const BoxConstraints(
                                maxWidth: 520,
                              ),
                              padding: const EdgeInsets.only(
                                left: 16,
                                right: 16,
                              ),
                              decoration: BoxDecoration(
                                color: isDarkMode
                                    ? AppColors.cardDark
                                    : Colors.white,
                                border: Border.all(
                                  color: isDarkMode
                                      ? AppColors.primariosLightPri5
                                      : AppColors.primarioLight,
                                  width: 0.5,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 42,
                                    height: 42,
                                    decoration: BoxDecoration(
                                      color: isDarkMode
                                          ? AppColors.backgroundDark
                                          : AppColors.casiBlanco2,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(
                                        'assets/icons/safe_fondos_icon.svg',
                                        height: 24,
                                        width: 24,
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
                                    width: 12,
                                  ),
                                  Text(
                                    'Mis fondos',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500,
                                      color: isDarkMode
                                          ? Colors.white
                                          : AppColors.primario300,
                                      height: 24 / 20,
                                      leadingDistribution:
                                          TextLeadingDistribution.even,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    'Fondos en:',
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
                                  const SizedBox(
                                    width: 9,
                                  ),
                                  const SwitchMoneda(),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 24,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: isDarkMode
                                  ? AppColors.appBarDark
                                  : AppColors.white,
                              border: Border(
                                bottom: BorderSide(
                                  color: isDarkMode
                                      ? AppColors.primariosLightPri5
                                      : AppColors.primariosLightPri5,
                                ),
                              ),
                            ),
                            height: 59,
                            padding: const EdgeInsets.symmetric(horizontal: 36),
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
                            }).toList()),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverList.builder(
                    itemBuilder: (context, index) {
                      return Center(
                        child: CardFondoWeb(
                          fondo: fondosState.fondos[index],
                        ),
                      );
                    },
                    itemCount: fondosState.fondos.length,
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
  Encabezado(label: 'Nombre del fondo', flex: 100),
  Encabezado(label: 'Código del fondo', flex: 100),
  Encabezado(label: 'Código de participe', flex: 100),
  Encabezado(label: 'Valor cuota', flex: 100),
  Encabezado(label: 'Saldo de cuotas', flex: 100),
  Encabezado(label: 'Valor actual', flex: 100),
];

class Encabezado {
  String label;
  int flex;
  Encabezado({
    required this.label,
    required this.flex,
  });
}
