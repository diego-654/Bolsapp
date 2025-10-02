import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/find_cartera_val_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CardValorCartera extends ConsumerWidget {
  const CardValorCartera({
    super.key,
  });

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappInicioState = ref.watch(bolsappInicioProvider);

    return Container(
      height: 307,
      width: double.infinity,
      padding: const EdgeInsets.only(left: 18, top: 13, right: 20),
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x24000000), // Color de la sombra con opacidad
            offset: Offset(0, 1), // Desplazamiento en x e y
            blurRadius: 10, // Radio de desenfoque
            spreadRadius: 0, // Extensión de la sombra
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 7.12),
                child: SvgPicture.asset('assets/icons/line_chart_up_03.svg',
                    height: 18.1,
                    width: 18.1,
                    colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.secundariosSec03
                            : AppColors.primario300,
                        BlendMode.srcIn)),
              ),
              Text(
                'VALOR DE CARTERA',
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
          const SizedBox(
            height: 14.12,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Text(
                  '\$ ${NumberFormatter.formatString(bolsappInicioState.valorCarteraDolares)}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 24 / 20,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(
                  width: 18,
                ),
                Container(
                  height: 24.5,
                  width: 1,
                  color: AppColors.primarioLight,
                ),
                const SizedBox(
                  width: 18,
                ),
                Text(
                  'S/ ${NumberFormatter.formatString(bolsappInicioState.valorCarteraSoles)}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 24 / 20,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 19,
          ),
          Container(
            width: double.infinity,
            height: 1,
            color: AppColors.primarioLight,
          ),
          const SizedBox(
            height: 16,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Mis acciones ',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode ? Colors.white : AppColors.primario300,
                  height: 19.2 / 16,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  context.go('/bolsapp-portafolio');
                },
                child: Row(
                  children: [
                    Text(
                      'Ver todo',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: isDarkMode
                            ? AppColors.secundariosLight02
                            : AppColors.coloresBolsapp01,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: SvgPicture.asset(
                          'assets/icons/chevron_right_icon.svg',
                          width: 24,
                          height: 24,
                          colorFilter: ColorFilter.mode(
                              isDarkMode
                                  ? AppColors.secundariosLight02
                                  : AppColors.coloresBolsapp01,
                              BlendMode.srcIn)),
                    )
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          Container(
            width: double.infinity,
            height: 1,
            color: AppColors.primarioLight,
          ),
          const SizedBox(
            height: 17.5,
          ),
          Expanded(
            child: ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                separatorBuilder: (context, index) {
                  return const SizedBox(
                    height: 17.5,
                  );
                },
                itemBuilder: (context, index) {
                  final valor = bolsappInicioState.valoresCartera[index];

                  return ItemValorCartera(
                    valorCartera: valor,
                  );
                },
                itemCount: bolsappInicioState.valoresCartera.length),
          ),
        ],
      ),
    );
  }
}

class ItemValorCartera extends ConsumerWidget {
  const ItemValorCartera({super.key, required this.valorCartera});
  final ValorCartera valorCartera;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final bolsappInicioState = ref.watch(bolsappInicioProvider);
    final accionxprecio = bolsappInicioState.monedaSaldo == MonedaSaldo.soles
        ? valorCartera.accionesxprecioSoles
        : valorCartera.accionesxprecioDolares;

    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Image.network(
            'https://www.grupocoril.com/uploads/sab/dma-sab/${valorCartera.titulo.toLowerCase()}.png',
            fit: BoxFit.cover,
            height: 28,
            width: 28,
            errorBuilder: (context, error, stackTrace) {
              // En caso de error 404 u otro tipo de fallo, cargamos la imagen por defecto
              return Image.network(
                'https://www.grupocoril.com/uploads/sab/dma-sab/icon-bolsapp-lite.png',
                fit: BoxFit.cover,
                height: 28,
                width: 28,
              );
            },
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  valorCartera.titulo,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 16.8 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const SizedBox(
                  width: 18,
                ),
                Container(
                  height: 16.5,
                  width: 1,
                  color: AppColors.primarioLight,
                ),
                const SizedBox(
                  width: 18,
                ),
                Text(
                  (valorCartera.codMoneda == 'USD' ? '\$ ' : 'S/ ') +
                      (NumberFormatter.formatString(accionxprecio)),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 16.8 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 6,
            ),
            Row(
              children: [
                Container(
                  width: 200 * (valorCartera.porcentaje / 100),
                  height: 4,
                  decoration: BoxDecoration(
                      color: AppColors.estadoExito,
                      borderRadius: BorderRadius.circular(8)),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '${valorCartera.porcentaje} %',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode
                        ? AppColors.estadoExito03
                        : AppColors.estadoExito,
                    height: 12 / 12,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ],
            )
          ],
        )
      ],
    );
  }
}
