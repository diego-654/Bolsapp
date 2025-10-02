import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';
import 'package:sab_bolsapp/features/portafolios/widgets/web/app_bar.dart';
import 'package:sab_bolsapp/features/portafolios/widgets/web/portafolio_item.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class PortafoliosWebView extends ConsumerStatefulWidget {
  const PortafoliosWebView({super.key});

  @override
  PortafoliosWebViewState createState() => PortafoliosWebViewState();
}

class PortafoliosWebViewState extends ConsumerState<PortafoliosWebView> {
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

    return Scaffold(
      appBar: const AppBarWeb(),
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
                    height: 111,
                  ),
                  Text(
                    '¿A qué Portafolio te\ngustaría acceder?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: !isDarkMode ? AppColors.primario300 : Colors.white,
                      height: 21.6 / 18,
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
                final Portafolio portafolio =
                    portafoliosState.portafolios[index];
                return Center(
                  child: PortafolioItemWeb(
                    portafolio: portafolio,
                    onPressed: () async {
                      await portafoliosService.setPortafolio(
                          portafolio: portafolio);
                      await ref
                          .read(portafolioProvider.notifier)
                          .changePortafolio(portafolio);
                      await ref
                          .read(portafolioProvider.notifier)
                          .buscarDetalleUsuarioJuridico();
                      AppRouter.go('/dashboard');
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
          ),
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
                    height: 54,
                  ),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () {
                        AuthService.logout();
                      },
                      child: const Text(
                        'Cerrar sesión',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.ctaC300,
                          height: 16 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.ctaC300,
                        ),
                      ),
                    ),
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
