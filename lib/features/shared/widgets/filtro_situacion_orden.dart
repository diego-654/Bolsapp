import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/provider/orden_renta_variable_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class FiltroSituacionOrdenWeb extends ConsumerWidget {
  const FiltroSituacionOrdenWeb({
    super.key,
    required this.situacionOrden,
    required this.changeSituacionOrden,
    this.situacionesOrden = const [
      EnumSituacionOrden.todos,
      EnumSituacionOrden.atendidas,
      EnumSituacionOrden.vigentes,
      EnumSituacionOrden.anuladas,
    ],
  });

  final EnumSituacionOrden situacionOrden;
  final void Function(EnumSituacionOrden situacionOrden) changeSituacionOrden;
  final List<EnumSituacionOrden> situacionesOrden;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.primarioDark,
      ),
      height: 74,
      child: Center(
        child: Container(
          height: 46,
          padding: const EdgeInsets.symmetric(
            vertical: 6,
            horizontal: 6,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: isDarkMode ? AppColors.primarioLight : Colors.transparent,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final situacionOrdenItem = situacionesOrden[index];
              final bool isSelected = situacionOrdenItem == situacionOrden;
              String label = '';
              if (situacionOrdenItem == EnumSituacionOrden.todos) {
                label = 'Todos';
              }
              if (situacionOrdenItem == EnumSituacionOrden.atendidas) {
                label = 'Atendidas';
              }
              if (situacionOrdenItem == EnumSituacionOrden.vigentes) {
                label = 'Vigentes';
              }
              if (situacionOrdenItem == EnumSituacionOrden.anuladas) {
                label = 'Anuladas';
              }
              return GestureDetector(
                onTap: () {
                  changeSituacionOrden(situacionOrdenItem);
                },
                child: Container(
                  width: 138,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.ctaC300 : Colors.transparent,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color:
                            isSelected ? Colors.white : AppColors.primario300,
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
                width: 6,
              );
            },
            itemCount: situacionesOrden.length,
          ),
        ),
      ),
    );
  }
}
