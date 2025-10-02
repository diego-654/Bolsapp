import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/estados_cuenta/widgets/mobile/item_estado_cuenta.dart';
import 'package:sab_bolsapp/features/estado_cuenta/providers/estado_cuenta_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_menu_bar.dart';

class EstadosCuentaMobileView extends ConsumerStatefulWidget {
  const EstadosCuentaMobileView({super.key});

  @override
  EstadosCuentaMobileViewState createState() => EstadosCuentaMobileViewState();
}

class EstadosCuentaMobileViewState
    extends ConsumerState<EstadosCuentaMobileView> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final estadoCuentaState = ref.watch(estadoCuentaProvider);

    return Scaffold(
      appBar: CustomMenuBar(
        onBack: () {
          AppRouter.pop('/menu-dashboard');
        },
        text: 'Estados de cuenta',
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(
                left: 24,
                right: 24,
                top: 30,
              ),
              child: estadoCuentaState.enviado
                  ? Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                          height: 63,
                          width: double.infinity,
                          constraints: const BoxConstraints(
                            maxWidth: 382,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.estadoExito03,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/check_circle.svg',
                                height: 24,
                                width: 24,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.primarioDark,
                                  BlendMode.srcIn,
                                ),
                              ),
                              const SizedBox(
                                width: 7,
                              ),
                              const Text(
                                'Estado de cuenta enviado con éxito.',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.primarioDark,
                                  height: 16.8 / 14,
                                  leadingDistribution:
                                      TextLeadingDistribution.even,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : isDarkMode
                      ? null
                      : Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: AppColors.neutros,
                                border: Border.all(
                                  color: AppColors.ctaC300,
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 15,
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/info_circle.svg',
                                    height: 26,
                                    width: 26,
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Para modificar tus datos, comunícate con tu funcionario para mayor seguridad. ',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: isDarkMode
                                            ? Colors.white
                                            : AppColors.primario300,
                                        height: 16.8 / 14,
                                        leadingDistribution:
                                            TextLeadingDistribution.even,
                                      ),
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
            padding: const EdgeInsets.only(
              left: 24,
              right: 24,
              top: 20,
              bottom: 40,
            ),
            sliver: SliverList.separated(
              itemCount: estadoCuentaState.dataMeses.length,
              itemBuilder: (context, index) {
                return ItemEstadoCuenta(
                  dataMes: estadoCuentaState.dataMeses[index],
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(
                  height: 16,
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
