import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/breakpoints.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class SwitchMoneda2 extends ConsumerWidget {
  const SwitchMoneda2({
    super.key,
    this.onChange,
  });

  final void Function()? onChange;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final moneda = ref.watch(monedaProvider).tipoMoneda;
    final screen = MediaQuery.of(context).size;
    if (screen.width > Breakpoints.mobile) {
      return Container(
        height: 59,
        constraints: const BoxConstraints(maxWidth: 381),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.cardDark : AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDarkMode ? AppColors.cardDark : AppColors.textInactivo,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: moneda == TipoMoneda.pen
                      ? AppColors.ctaC300
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextButton(
                  onPressed: () async {
                    await ref
                        .read(monedaProvider.notifier)
                        .setMoneda(TipoMoneda.pen);
                    if (onChange != null) {
                      onChange!();
                    }
                  },
                  style: TextButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 29,
                        height: 29,
                        decoration: BoxDecoration(
                          color: moneda == TipoMoneda.pen
                              ? AppColors.fondoDollar
                              : isDarkMode
                                  ? AppColors.backgroundDark
                                  : AppColors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            'S/.',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: moneda == TipoMoneda.pen
                                  ? Colors.white
                                  : isDarkMode
                                      ? AppColors.plomo8
                                      : AppColors.primario300,
                              height: 12 / 12,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Text(
                        'Cuenta en PEN',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: moneda == TipoMoneda.pen
                              ? Colors.white
                              : isDarkMode
                                  ? AppColors.plomo8
                                  : AppColors.primario300,
                          height: 14 / 14,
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
                decoration: BoxDecoration(
                  color: moneda == TipoMoneda.usd
                      ? AppColors.ctaC300
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextButton(
                  onPressed: () async {
                    await ref
                        .read(monedaProvider.notifier)
                        .setMoneda(TipoMoneda.usd);
                    if (onChange != null) {
                      onChange!();
                    }
                  },
                  style: TextButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 29,
                        height: 29,
                        decoration: BoxDecoration(
                          color: moneda == TipoMoneda.usd
                              ? AppColors.fondoDollar
                              : isDarkMode
                                  ? AppColors.backgroundDark
                                  : AppColors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/icons/currency_dollar.svg',
                            height: 16,
                            width: 16,
                            colorFilter: ColorFilter.mode(
                              moneda == TipoMoneda.usd
                                  ? Colors.white
                                  : isDarkMode
                                      ? AppColors.plomo8
                                      : AppColors.primario300,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Text(
                        'Cuenta en USD',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: moneda == TipoMoneda.usd
                              ? Colors.white
                              : isDarkMode
                                  ? AppColors.plomo8
                                  : AppColors.primario300,
                          height: 14 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      height: 59,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: moneda == TipoMoneda.pen
                    ? AppColors.ctaC300
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextButton(
                onPressed: () async {
                  await ref
                      .read(monedaProvider.notifier)
                      .setMoneda(TipoMoneda.pen);
                  if (onChange != null) {
                    onChange!();
                  }
                },
                style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 29,
                      height: 29,
                      decoration: BoxDecoration(
                        color: moneda == TipoMoneda.pen
                            ? AppColors.fondoDollar
                            : isDarkMode
                                ? AppColors.backgroundDark
                                : AppColors.neutros,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          'S/.',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: moneda == TipoMoneda.pen
                                ? Colors.white
                                : isDarkMode
                                    ? AppColors.plomo8
                                    : AppColors.primario300,
                            height: 12 / 12,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Text(
                      'Cuenta en PEN',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: moneda == TipoMoneda.pen
                            ? Colors.white
                            : isDarkMode
                                ? AppColors.plomo8
                                : AppColors.primario300,
                        height: 14 / 14,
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
              decoration: BoxDecoration(
                color: moneda == TipoMoneda.usd
                    ? AppColors.ctaC300
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextButton(
                onPressed: () async {
                  await ref
                      .read(monedaProvider.notifier)
                      .setMoneda(TipoMoneda.usd);
                  if (onChange != null) {
                    onChange!();
                  }
                },
                style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 29,
                      height: 29,
                      decoration: BoxDecoration(
                        color: moneda == TipoMoneda.usd
                            ? AppColors.fondoDollar
                            : isDarkMode
                                ? AppColors.backgroundDark
                                : AppColors.neutros,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/icons/currency_dollar.svg',
                          height: 16,
                          width: 16,
                          colorFilter: ColorFilter.mode(
                            moneda == TipoMoneda.usd
                                ? Colors.white
                                : isDarkMode
                                    ? AppColors.plomo8
                                    : AppColors.primario300,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Text(
                      'Cuenta en USD',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: moneda == TipoMoneda.usd
                            ? Colors.white
                            : isDarkMode
                                ? AppColors.plomo8
                                : AppColors.primario300,
                        height: 14 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
