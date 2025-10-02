import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';
import 'package:sab_bolsapp/features/portafolios/widgets/mobile/card_item_portafolio.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class PortafolioDashboardScreen extends ConsumerStatefulWidget {
  const PortafolioDashboardScreen({super.key});

  @override
  PortafolioDashboardScreenState createState() =>
      PortafolioDashboardScreenState();
}

class PortafolioDashboardScreenState
    extends ConsumerState<PortafolioDashboardScreen> {
  final bool bolsappHabilitado = true;
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(portafolioProvider.notifier).initData();
      ref.read(portafolioProvider.notifier).getPortafolios();
    });
  }

  @override
  Widget build(BuildContext context) {
    const double paddingLateral = 15;
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final portafoliosState = ref.watch(portafolioProvider);
    final PortafoliosService portafoliosService = PortafoliosService();

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        context.go('/dashboard');
      },
      child: Scaffold(
        appBar: CustomMenuBar(
          onBack: () {
            context.go('/dashboard');
          },
          text: 'Portafolios',
        ),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.only(
                  left: paddingLateral,
                  right: paddingLateral,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 48,
                    ),
                    Text(
                      '¿A qué Portafolio te\ngustaría acceder?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 24 / 20,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 17,
                vertical: 35,
              ),
              sliver: SliverList.separated(
                itemBuilder: (context, index) {
                  String locationIcon;

                  if (portafoliosState.portafolios[index].portafolio.trim() ==
                      "Portafolio Individual") {
                    locationIcon = 'assets/icons/user_03.svg';
                  } else if (portafoliosState.portafolios[index].portafolio
                          .trim() ==
                      "Portafolio Empresa") {
                    locationIcon = 'assets/icons/building-06.svg';
                  } else {
                    locationIcon = 'assets/icons/users-01.svg';
                  }

                  return Center(
                    child: CardItemPortafolio(
                      //cambio codCliente por CodSab
                      selectorActivo: portafoliosState.portafolio?.codigoSab ==
                          portafoliosState.portafolios[index].codigoSab,
                      icon: locationIcon,
                      portafolio: portafoliosState.portafolios[index],
                      onPress: () {
                        portafoliosService.setPortafolio(
                            portafolio: portafoliosState.portafolios[index]);
                        ref.read(portafolioProvider.notifier).changePortafolio(
                            portafoliosState.portafolios[index]);
                        ref
                            .read(portafolioProvider.notifier)
                            .buscarDetalleUsuarioJuridico();
                      },
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return const SizedBox(
                    height: 24,
                  );
                },
                itemCount: portafoliosState.portafolios.length,
              ),
            )
          ],
        ),
      ),
    );
  }
}
