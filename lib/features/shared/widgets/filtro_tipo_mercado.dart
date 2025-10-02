import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class FiltroTipoMercadoWeb extends ConsumerWidget {
  const FiltroTipoMercadoWeb({
    super.key,
    required this.tipoMercado,
    required this.changeTipoMercado,
    this.tiposMercado = const [
      EnumTipoMercado.extranjero,
      EnumTipoMercado.nacional,
    ],
  });

  final EnumTipoMercado tipoMercado;
  final void Function(EnumTipoMercado tipoMercado) changeTipoMercado;
  final List<EnumTipoMercado> tiposMercado;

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
              final tipoMercadoItem = tiposMercado[index];
              final bool isSelected = tipoMercadoItem == tipoMercado;
              String label = '';

              if (tipoMercadoItem == EnumTipoMercado.nacional) {
                label = 'Mercado Nacional';
              }
              if (tipoMercadoItem == EnumTipoMercado.extranjero) {
                label = 'Mercado Extranjero';
              }

              return Container(
                width: 174,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.ctaC300 : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: TextButton(
                  onPressed: () {
                    changeTipoMercado(tipoMercadoItem);
                  },
                  style: TextButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isSelected ? Colors.white : AppColors.primario300,
                      height: 16.8 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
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
            itemCount: tiposMercado.length,
          ),
        ),
      ),
    );
  }
}
