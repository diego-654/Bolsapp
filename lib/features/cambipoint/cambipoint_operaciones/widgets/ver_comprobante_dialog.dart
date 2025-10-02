import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class VerComprobanteDialog extends ConsumerStatefulWidget {
  final Uint8List? comprobante;
  final String comprobanteName;
  const VerComprobanteDialog({
    super.key,
    this.comprobante,
    required this.comprobanteName,
  });

  @override
  VerComprobanteDialogState createState() => VerComprobanteDialogState();
}

class VerComprobanteDialogState extends ConsumerState<VerComprobanteDialog> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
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
        height: 420,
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
                      isDarkMode ? Colors.white : AppColors.greenBackground2,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 7),
            Text(
              'Comprobante de pago',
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
            const SizedBox(height: 23),
            Container(
              width: 302,
              height: 248,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: widget.comprobante != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child:
                          Image.memory(widget.comprobante!, fit: BoxFit.cover),
                    )
                  : const Center(
                      child: Icon(
                      Icons.image,
                      size: 100,
                      color: Colors.grey,
                    )),
            ),
            const SizedBox(height: 23),
            Text(
              widget.comprobanteName.toUpperCase(),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                fontFamily: 'Inter',
                color: isDarkMode ? Colors.white : AppColors.greenBackground2,
                height: 18 / 16,
                leadingDistribution: TextLeadingDistribution.even,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 23),
            Center(
              child: GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: Text(
                  'DESCARGAR COMPROBANTE',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    color: isDarkMode ? AppColors.green1 : AppColors.green4,
                    height: 18 / 16,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
