import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class MisSaldosInfo extends ConsumerWidget {
  const MisSaldosInfo({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final bolsappInicioState = ref.watch(bolsappInicioProvider);
    final signoMoneda =
        bolsappInicioState.monedaSaldo == MonedaSaldo.soles ? 'S/' : '\$';
    final saldoOperativo = bolsappInicioState.monedaSaldo == MonedaSaldo.soles
        ? bolsappInicioState.saldoDinero?.saldosol
        : bolsappInicioState.saldoDinero?.saldodol;
    final limiteOperativo = bolsappInicioState.monedaSaldo == MonedaSaldo.soles
        ? bolsappInicioState.saldoDinero?.limiteoperativosoles
        : bolsappInicioState.saldoDinero?.limiteoperativodolares;
    final valorCartera = bolsappInicioState.monedaSaldo == MonedaSaldo.soles
        ? bolsappInicioState.valorCarteraSoles
        : bolsappInicioState.valorCarteraDolares;

    return Column(
      children: [
        Center(
          child: Text(
            'Mis saldos',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: isDarkMode
                  ? Colors.white
                  : const Color.fromARGB(255, 28, 28, 30),
              height: 24 / 20,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
        ),
        const SizedBox(
          height: 24,
        ),
        Center(
          child: Container(
            width: 291.5,
            height: 46,
            decoration: BoxDecoration(
                color: isDarkMode ? AppColors.cardDark : AppColors.griseslight,
                borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      ref
                          .read(bolsappInicioProvider.notifier)
                          .changeMonedaSaldo(MonedaSaldo.soles);
                    },
                    child: Container(
                      height: double.infinity,
                      decoration: BoxDecoration(
                          gradient: isDarkMode
                              ? const LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  transform:
                                      GradientRotation(269.69 * 3.14159 / 180),
                                  colors: [
                                    Color(0xFF1D86E7),
                                    Color(0xFF3DA1EA),
                                    Color(0xFF3DC0EA),
                                  ],
                                  stops: [0.0, 0.5683, 1.0831],
                                )
                              : null,
                          color: bolsappInicioState.monedaSaldo ==
                                  MonedaSaldo.soles
                              ? AppColors.primario300
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(16)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: Container(
                              height: 28,
                              width: 28,
                              decoration: BoxDecoration(
                                  color: bolsappInicioState.monedaSaldo ==
                                          MonedaSaldo.soles
                                      ? isDarkMode
                                          ? AppColors.secundariosDark03
                                          : AppColors.primariosDarkPri3
                                      : isDarkMode
                                          ? AppColors.backgroundDark
                                          : Colors.white,
                                  borderRadius: BorderRadius.circular(6)),
                              child: Center(
                                child: Text(
                                  'S/',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: bolsappInicioState.monedaSaldo ==
                                            MonedaSaldo.soles
                                        ? isDarkMode
                                            ? AppColors.neutros
                                            : Colors.white
                                        : isDarkMode
                                            ? AppColors.secundariosSec08
                                            : AppColors.primario300,
                                    height: 16.8 / 14,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Text(
                            'Soles',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: bolsappInicioState.monedaSaldo ==
                                      MonedaSaldo.soles
                                  ? isDarkMode
                                      ? AppColors.neutros
                                      : AppColors.neutros
                                  : isDarkMode
                                      ? AppColors.plomo8
                                      : AppColors.primario300,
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
                  child: GestureDetector(
                    onTap: () {
                      ref
                          .read(bolsappInicioProvider.notifier)
                          .changeMonedaSaldo(MonedaSaldo.dolares);
                    },
                    child: Container(
                      height: double.infinity,
                      decoration: BoxDecoration(
                          gradient: isDarkMode
                              ? const LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  transform:
                                      GradientRotation(269.69 * 3.14159 / 180),
                                  colors: [
                                    Color(0xFF1D86E7),
                                    Color(0xFF3DA1EA),
                                    Color(0xFF3DC0EA),
                                  ],
                                  stops: [0.0, 0.5683, 1.0831],
                                )
                              : null,
                          color: bolsappInicioState.monedaSaldo ==
                                  MonedaSaldo.dolares
                              ? AppColors.primario300
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(16)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: Container(
                              height: 28,
                              width: 28,
                              decoration: BoxDecoration(
                                  color: bolsappInicioState.monedaSaldo ==
                                          MonedaSaldo.dolares
                                      ? isDarkMode
                                          ? AppColors.secundariosDark03
                                          : AppColors.primariosDarkPri3
                                      : isDarkMode
                                          ? AppColors.backgroundDark
                                          : Colors.white,
                                  borderRadius: BorderRadius.circular(6)),
                              child: Center(
                                child: Text(
                                  '\$',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: bolsappInicioState.monedaSaldo ==
                                            MonedaSaldo.dolares
                                        ? isDarkMode
                                            ? AppColors.neutros
                                            : Colors.white
                                        : isDarkMode
                                            ? AppColors.secundariosSec08
                                            : AppColors.primario300,
                                    height: 16.8 / 14,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Text(
                            'Dólares',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: bolsappInicioState.monedaSaldo ==
                                      MonedaSaldo.dolares
                                  ? isDarkMode
                                      ? AppColors.neutros
                                      : AppColors.neutros
                                  : isDarkMode
                                      ? AppColors.plomo8
                                      : AppColors.primario300,
                              height: 18 / 15,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        const SizedBox(
          height: 24,
        ),
        SizedBox(
          height: 131,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Container(
                constraints: const BoxConstraints(minWidth: 120),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: isDarkMode ? AppColors.cardDark : Colors.white,
                    border: Border.all(
                        color: isDarkMode
                            ? Colors.transparent
                            : AppColors.griseslight),
                    borderRadius: BorderRadius.circular(8)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: isDarkMode
                            ? AppColors.backgroundDark
                            : AppColors.neutros,
                      ),
                      child: Center(
                        child: SvgPicture.asset('assets/icons/wallet_03.svg',
                            height: 22.8,
                            width: 22.8,
                            colorFilter: ColorFilter.mode(
                                isDarkMode
                                    ? AppColors.secundariosSec08
                                    : AppColors.primario300,
                                BlendMode.srcIn)),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Saldo\noperativo',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 16.8 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '$signoMoneda ${NumberFormatter.formatString(saldoOperativo)}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 15,
              ),
              Container(
                constraints: const BoxConstraints(minWidth: 120),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: isDarkMode ? AppColors.cardDark : Colors.white,
                    border: Border.all(
                        color: isDarkMode
                            ? Colors.transparent
                            : AppColors.griseslight),
                    borderRadius: BorderRadius.circular(8)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: isDarkMode
                            ? AppColors.backgroundDark
                            : AppColors.neutros,
                      ),
                      child: Center(
                        child: SvgPicture.asset('assets/icons/wallet_03.svg',
                            height: 22.8,
                            width: 22.8,
                            colorFilter: ColorFilter.mode(
                                isDarkMode
                                    ? AppColors.secundariosSec08
                                    : AppColors.primario300,
                                BlendMode.srcIn)),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Límite\noperativo',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 16.8 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '$signoMoneda ${NumberFormatter.formatString(limiteOperativo)}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 15,
              ),
              Container(
                constraints: const BoxConstraints(minWidth: 120),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: isDarkMode ? AppColors.cardDark : Colors.white,
                    border: Border.all(
                        color: isDarkMode
                            ? Colors.transparent
                            : AppColors.griseslight),
                    borderRadius: BorderRadius.circular(8)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: isDarkMode
                                ? AppColors.backgroundDark
                                : AppColors.neutros,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                                'assets/icons/coins_stacked.svg',
                                height: 22.8,
                                width: 22.8,
                                colorFilter: ColorFilter.mode(
                                    isDarkMode
                                        ? AppColors.secundariosSec08
                                        : AppColors.primario300,
                                    BlendMode.srcIn)),
                          ),
                        ),
                        // const SizedBox(
                        //   width: 8,
                        // ),
                        // Padding(
                        //   padding: const EdgeInsets.only(right: 2.75),
                        //   child: SvgPicture.asset('assets/icons/chevron_up.svg',
                        //       width: 12,
                        //       height: 12,
                        //       colorFilter: const ColorFilter.mode(
                        //           AppColors.estadoExito, BlendMode.srcIn)),
                        // ),
                        // const Text(
                        //   '0.58%',
                        //   style: TextStyle(
                        //     fontSize: 10,
                        //     fontWeight: FontWeight.w500,
                        //     color: AppColors.estadoExito,
                        //     height: 10 / 10,
                        //     leadingDistribution: TextLeadingDistribution.even,
                        //   ),
                        // ),
                      ],
                    ),
                    const Spacer(),
                    Text(
                      'Cartera\ntotal',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 16.8 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '$signoMoneda ${NumberFormatter.formatString(valorCartera)}',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 19.2 / 16,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
