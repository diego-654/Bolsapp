import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/estado_cuenta/providers/estado_cuenta_provider.dart';
import 'package:sab_bolsapp/features/menu/features/estados_cuenta/widgets/web/item_estado_cuenta.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class EstadosCuentaWebView extends ConsumerStatefulWidget {
  const EstadosCuentaWebView({super.key});

  @override
  EstadosCuentaWebViewState createState() => EstadosCuentaWebViewState();
}

class EstadosCuentaWebViewState extends ConsumerState<EstadosCuentaWebView> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final estadoCuentaState = ref.watch(estadoCuentaProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.only(
                top: 30,
              ),
              child: Center(
                child: Container(
                  width: double.infinity,
                  height: 64,
                  constraints: const BoxConstraints(maxWidth: 634),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: isDarkMode
                        ? AppColors.cardDark
                        : AppColors.neutrosTextInactive,
                    border: Border.all(
                      color: AppColors.secundariosSec105,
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
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            sliver: SliverList.separated(
              itemCount: estadoCuentaState.dataMeses.length,
              itemBuilder: (context, index) {
                return ItemEstadoCuentaWeb(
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
