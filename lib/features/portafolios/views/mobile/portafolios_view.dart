import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/home/widgets/app_bar_home.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';
import 'package:sab_bolsapp/features/portafolios/widgets/mobile/card_item_portafolio.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class PortafoliosMobileView extends ConsumerStatefulWidget {
  const PortafoliosMobileView({super.key});

  @override
  PortafoliosMobileViewState createState() => PortafoliosMobileViewState();
}

class PortafoliosMobileViewState extends ConsumerState<PortafoliosMobileView> {
  @override
  void initState() {
    super.initState();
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
        AuthService.logout();
      },
      child: Scaffold(
        appBar: AppBarHome(
          onBack: () {
            AuthService.logout();
          },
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
                horizontal: 16,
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
                      portafolio: portafoliosState.portafolios[index],
                      icon: locationIcon,
                      onPress: () async {
                        await portafoliosService.setPortafolio(
                            portafolio: portafoliosState.portafolios[index]);
                        ref.read(portafolioProvider.notifier).changePortafolio(
                            portafoliosState.portafolios[index]);
                        await ref
                            .read(portafolioProvider.notifier)
                            .buscarDetalleUsuarioJuridico();

                        AppRouter.go('/home');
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
