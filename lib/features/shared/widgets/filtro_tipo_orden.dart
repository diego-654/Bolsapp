import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/provider/orden_renta_fija_provider.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class FiltroTipoOrdenWeb extends ConsumerWidget {
  const FiltroTipoOrdenWeb({
    super.key,
    required this.tipoOrden,
    required this.changeTipoOrden,
    this.tiposOrden = const [
      EnumTipoOrden.bonos,
      EnumTipoOrden.facturas,
      EnumTipoOrden.icps,
      EnumTipoOrden.letras,
    ],
  });

  final EnumTipoOrden tipoOrden;
  final void Function(EnumTipoOrden tipoOrden) changeTipoOrden;
  final List<EnumTipoOrden> tiposOrden;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final tipoOrden = ref.watch(ordenRentaFijaProvider).tipoOrden;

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
              final tipoOrdenItem = tiposOrden[index];
              final bool isSelected = tipoOrdenItem == tipoOrden;
              String label = '';
              if (tipoOrdenItem == EnumTipoOrden.bonos) {
                label = 'Bonos';
              }
              if (tipoOrdenItem == EnumTipoOrden.facturas) {
                label = 'Facturas';
              }
              if (tipoOrdenItem == EnumTipoOrden.icps) {
                label = 'ICPs';
              }
              if (tipoOrdenItem == EnumTipoOrden.letras) {
                label = 'Letras';
              }

              return GestureDetector(
                onTap: () {
                  changeTipoOrden(tipoOrdenItem);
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
            itemCount: tiposOrden.length,
          ),
        ),
      ),
    );
  }
}
