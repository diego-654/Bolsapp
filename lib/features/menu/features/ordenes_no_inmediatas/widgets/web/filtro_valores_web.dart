import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

const List<String> opciones = [
  'Todos',
  'Más compradas',
  'Soles',
  'Dólares',
  'Más vendidas',
  'Mejores dividendos',
];

class FiltroValoresWeb extends ConsumerStatefulWidget {
  const FiltroValoresWeb({super.key});

  @override
  FiltroValoresWebState createState() => FiltroValoresWebState();
}

class FiltroValoresWebState extends ConsumerState<FiltroValoresWeb> {
  String opcionSeleccionada = opciones[0];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;

    return Container(
      height: 67,
      decoration: BoxDecoration(
        border: const Border(top: BorderSide(color: AppColors.primarioLight)),
        color:
            isDarkMode ? AppColors.backgroundDark : AppColors.grisesLightgray07,
      ),
      padding: const EdgeInsets.only(
        left: 32,
        right: 32,
      ),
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
                  width: 0.5,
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
                    fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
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
    );
  }
}
