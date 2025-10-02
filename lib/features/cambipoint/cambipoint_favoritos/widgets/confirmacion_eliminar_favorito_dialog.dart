import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/models/cambipoint_lista_favoritos_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/providers/cambipoint_favoritos_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class ConfirmacionEliminarFavoritoDialog extends ConsumerWidget {
  const ConfirmacionEliminarFavoritoDialog({
    super.key,
    required this.favorito,
  });

  final Favorito favorito;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
        height: 450,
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
            const SizedBox(height: 37),
            Container(
              width: 89,
              height: 89,
              padding: const EdgeInsets.all(21),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color:
                    isDarkMode ? AppColors.greenBackground2 : AppColors.green15,
              ),
              child: SvgPicture.asset(
                'assets/icons/sin-favoritos-icon.svg',
                width: 48,
                height: 48,
                colorFilter: ColorFilter.mode(
                  isDarkMode ? AppColors.green26 : AppColors.green25,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            Text(
              '¿Seguro deseas eliminar la operación de tu listado de favoritos?',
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
            const SizedBox(height: 42),
            CustomButton(
              text: 'SI, ELIMINAR',
              onTap: () async {
                ref.read(cambipointFavoritosProvider.notifier).toggleFavorito(
                      favorito.operationNumber,
                      favorito.transaction,
                      favorito.exchangeRate,
                      favorito.originCurrencyCode,
                      favorito.currencyOrigin,
                      favorito.amountOrigin,
                      favorito.destinationCurrencyCode,
                      favorito.currencyDestination,
                      favorito.amountDestination,
                    );
                context.pop();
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
                },
                child: Text(
                  'POR AHORA NO',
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
