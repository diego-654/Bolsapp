import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ConfirmacionComprobanteDialog extends ConsumerStatefulWidget {
  final bool estaModificando;
  const ConfirmacionComprobanteDialog({
    super.key,
    this.estaModificando = false,
  });

  @override
  ConfirmacionComprobanteDialogState createState() =>
      ConfirmacionComprobanteDialogState();
}

class ConfirmacionComprobanteDialogState
    extends ConsumerState<ConfirmacionComprobanteDialog> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> uploadComprobante() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      Uint8List imageBytes = await image.readAsBytes();
      // Extraer el nombre del archivo usando String
      String pathSegments = image.path.split('/').last;
      if (widget.estaModificando) {
        await ref.read(cambipointOperacionesProvider.notifier).subirComprobante(
              imageBytes,
              pathSegments,
            );
      } else {
        await ref.read(cambipointCambiarProvider.notifier).subirComprobante(
              imageBytes,
              pathSegments,
            );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return AlertDialog(
      contentPadding:
          const EdgeInsets.only(top: 12, bottom: 52, left: 24, right: 24),
      backgroundColor:
          isDarkMode ? AppColors.greenBackgroundPopup : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SizedBox(
        width: 350,
        height: 500,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () {
                    context.pop();
                  },
                  child: SvgPicture.asset(
                    'assets/icons/close_icon.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      isDarkMode ? Colors.white : AppColors.primario300,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 37),
            SizedBox(
              width: 86,
              height: 86,
              child: SvgPicture.asset(
                'assets/icons/comprobante-icon.svg',
                width: 70,
                height: 80,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Subir el comprobante\nde pago.',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
                color: isDarkMode ? Colors.white : AppColors.greenBackground2,
                height: 22 / 20,
                leadingDistribution: TextLeadingDistribution.even,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Text(
              'Recuerda que para confirmar la operación, es obligatorio adjuntar el comprobante de pago',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                fontFamily: 'Inter',
                color: isDarkMode ? Colors.white : AppColors.greenBackground2,
                height: 19.2 / 16,
                leadingDistribution: TextLeadingDistribution.even,
              ),
              maxLines: 10,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 42),
            CustomButton(
              text: 'SUBIR COMPROBANTE',
              onTap: () async {
                await uploadComprobante();

                context.pop();
                if (!widget.estaModificando) {
                  routerMobile
                      .push('/cambipoint-cotizacion/confirmar-operacion');
                }
              },
              radius: 8,
              height: 58,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 32),
            Center(
              child: GestureDetector(
                onTap: () {
                  context.pop();
                  if (!widget.estaModificando) {
                    routerMobile
                        .push('/cambipoint-cotizacion/confirmar-operacion');
                  } else {
                    routerMobile.push('/cambipoint-repetir-operacion');
                  }
                },
                child: Text(
                  'Ver antes el resumen de operación',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    color: isDarkMode ? AppColors.green1 : AppColors.green4,
                    height: 18 / 16,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
