import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/breakpoints.dart';
import 'package:sab_bolsapp/features/estado_cuenta/models/listar_meses_response.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/shared/constants/constants.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_check_select.dart';

class ListaMesDesplegable extends ConsumerWidget {
  const ListaMesDesplegable({
    super.key,
    required this.dataMeses,
    required this.dataMes,
    required this.cambiarDataMes,
  });

  final List<DataMes> dataMeses;
  final DataMes? dataMes;
  final void Function(DataMes tipoDocumento) cambiarDataMes;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final currentWidth = MediaQuery.of(context).size.width;

    return ContainerFormulario2(
      hasFocus: true,
      height: dataMeses.length * heightItemDesplegable +
          (dataMeses.length - 1) * heightSeparatorDesplegable +
          2,
      constraints: const BoxConstraints(maxHeight: 400),
      backgroundColor: Colors.white,
      backgroundColorDark: AppColors.cardDark,
      width: currentWidth > Breakpoints.mobile ? 382 : currentWidth - 32,
      child: ListView.separated(
        itemCount: dataMeses.length,
        padding: const EdgeInsets.all(0),
        separatorBuilder: (context, index) {
          return Container(
            height: heightSeparatorDesplegable,
            color: AppColors.plomo9,
          );
        },
        itemBuilder: (context, index) {
          final tipoDocumentoItem = dataMeses[index];
          final isSelected = tipoDocumentoItem.codeMonth == dataMes?.codeMonth;

          return Container(
            height: heightItemDesplegable,
            decoration: BoxDecoration(
              color: isSelected
                  ? isDarkMode
                      ? AppColors.primariosDarkPri4
                      : AppColors.ctaC50
                  : Colors.transparent,
            ),
            child: TextButton(
              onPressed: () {
                cambiarDataMes(tipoDocumentoItem);
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                shape: const ContinuousRectangleBorder(),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${dataMeses[index].nameMonth} del ${dataMeses[index].year}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 16 / 16,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  CustomCheckSelect(isSelected: isSelected),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
