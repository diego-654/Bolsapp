import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class FiltroTipoOperacionWeb extends ConsumerWidget {
  const FiltroTipoOperacionWeb({
    super.key,
    required this.tipoOperacion,
    required this.changeTipoOperacion,
    this.tiposOperacion = const [
      EnumTipoOperacion.todos,
      EnumTipoOperacion.compra,
      EnumTipoOperacion.venta
    ],
  });

  final EnumTipoOperacion tipoOperacion;
  final void Function(EnumTipoOperacion tipoOperacion) changeTipoOperacion;
  final List<EnumTipoOperacion> tiposOperacion;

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
              final tipoOperacionItem = tiposOperacion[index];
              final bool isSelected = tipoOperacionItem == tipoOperacion;
              String label = '';
              if (tipoOperacionItem == EnumTipoOperacion.todos) {
                label = 'TODOS';
              }
              if (tipoOperacionItem == EnumTipoOperacion.compra) {
                label = 'COMPRA';
              }
              if (tipoOperacionItem == EnumTipoOperacion.venta) {
                label = 'VENTA';
              }

              return Container(
                width: 138,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.ctaC300 : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: TextButton(
                  onPressed: () {
                    changeTipoOperacion(tipoOperacionItem);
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
            itemCount: tiposOperacion.length,
          ),
        ),
      ),
    );
  }
}
