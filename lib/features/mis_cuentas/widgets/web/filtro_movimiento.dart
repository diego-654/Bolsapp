import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

const List<String> opciones = [
  'Todos',
  'Venta',
  'Compra',
  'Dividendos',
  'Intereses',
  'Depósitos',
  'Retiros',
];

class FiltroMovimientoWeb extends ConsumerStatefulWidget {
  const FiltroMovimientoWeb({super.key});

  @override
  FiltroMovimientoWebState createState() => FiltroMovimientoWebState();
}

class FiltroMovimientoWebState extends ConsumerState<FiltroMovimientoWeb> {
  String opcionSeleccionada = opciones[0];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
      height: 67,
      color: isDarkMode ? AppColors.primariosDarkPri4 : AppColors.neutros,
      padding: const EdgeInsets.only(
        left: 32,
        right: 32,
      ),
      child: Row(
        children: [
          Text(
            'Filtrar por:',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: isDarkMode ? Colors.white : AppColors.primario300,
              height: 16.8 / 14,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
          const SizedBox(
            width: 18,
          ),
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final opcion = opciones[index];
                final isSelected = opcionSeleccionada == opcion;

                return Center(
                  child: Container(
                    height: 35,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? isDarkMode
                              ? Colors.white
                              : AppColors.primario300
                          : Colors.transparent,
                      border: Border.all(
                        color: isSelected
                            ? Colors.transparent
                            : isDarkMode
                                ? Colors.white
                                : AppColors.primario300,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          opcionSeleccionada = opcion;
                        });
                      },
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        opcion,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight:
                              isSelected ? FontWeight.w500 : FontWeight.w400,
                          color: isSelected
                              ? isDarkMode
                                  ? AppColors.primario300
                                  : Colors.white
                              : isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
                          height: 16.8 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(
                  width: 8,
                );
              },
              itemCount: opciones.length,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.secundariosSec03,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            width: 176,
            height: 41,
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/sorting_arrows.svg',
                  height: 20,
                  width: 20,
                  colorFilter: ColorFilter.mode(
                    isDarkMode
                        ? AppColors.secundariosSec03
                        : AppColors.secundariosSec03,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(
                  width: 5,
                ),
                Text(
                  'Ordenar por',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 16.8 / 14,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
                const Spacer(),
                SvgPicture.asset(
                  'assets/icons/arrow_down.svg',
                  height: 24,
                  width: 24,
                  colorFilter: ColorFilter.mode(
                    isDarkMode
                        ? AppColors.secundariosSec03
                        : AppColors.secundariosSec03,
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ),
          )
       
        ],
      ),
    );
  }
}
