import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/external/login/models/tipo_documentos_response.dart';
import 'package:sab_bolsapp/features/external/login/widgets/container_formulario2.dart';
import 'package:sab_bolsapp/features/shared/constants/constants.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:sab_bolsapp/features/shared/widgets/custom_check_select.dart';

class TiposDocumentosDesplegable extends ConsumerWidget {
  const TiposDocumentosDesplegable({
    super.key,
    required this.tiposDocumentos,
    required this.tipoDocumento,
    required this.cambiarTipoDocumento,
    required this.height,
  });

  final List<TipoDocumento> tiposDocumentos;
  final TipoDocumento? tipoDocumento;
  final void Function(TipoDocumento tipoDocumento) cambiarTipoDocumento;
  final double height;
  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;
    final currentWidth = MediaQuery.of(context).size.width;

    return PointerInterceptor(
      child: ContainerFormulario2(
        hasFocus: true,
        height: height,
        width: currentWidth - 32,
        constraints: const BoxConstraints(
          maxWidth: 382,
        ),
        backgroundColor: Colors.white,
        backgroundColorDark: AppColors.cardDark,
        child: tiposDocumentos.isEmpty
            ? Center(
                child: Text(
                  'No hay documentos',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.white : AppColors.primario300,
                    height: 16 / 16,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.all(0),
                itemCount: tiposDocumentos.length,
                separatorBuilder: (context, index) {
                  return Container(
                    height: heightSeparatorDesplegable,
                    color: AppColors.plomo9,
                  );
                },
                itemBuilder: (context, index) {
                  final tipoDocumentoItem = tiposDocumentos[index];
                  final isSelected = tipoDocumentoItem.descripcion ==
                      tipoDocumento?.descripcion;

                  return Container(
                    height: heightItemDesplegable,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? isDarkMode
                              ? AppColors.primariosDarkPri4
                              : AppColors.casiBlanco2
                          : Colors.transparent,
                    ),
                    child: TextButton(
                      onPressed: () {
                        cambiarTipoDocumento(tipoDocumentoItem);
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
                            tiposDocumentos[index].descripcion,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColors.primario300,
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
      ),
    );
  }
}
