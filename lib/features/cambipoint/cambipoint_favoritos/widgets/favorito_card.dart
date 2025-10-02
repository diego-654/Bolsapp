import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/models/cambipoint_lista_favoritos_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/widgets/confirmacion_eliminar_favorito_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/widgets/confirmacion_actualizar_cambio_dialog.dart';

class FavoritoCard extends ConsumerWidget {
  const FavoritoCard({
    super.key,
    required this.isDarkMode,
    required this.favorito,
    required this.operacionId,
    required this.sabCode,
    required this.tipoCambio,
    required this.amountOrigin,
    required this.amountDestination,
    required this.originAccountType,
    required this.destinationAccountType,
    required this.onTap,
    required this.tieneSaldo,
  });

  final bool isDarkMode;
  final Favorito favorito;
  final String sabCode;
  final String operacionId;
  final String tipoCambio;
  final double amountOrigin;
  final double amountDestination;
  final String originAccountType;
  final String destinationAccountType;
  final VoidCallback onTap;
  final bool tieneSaldo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cambipointCambiarState = ref.watch(cambipointCambiarProvider);
    return Container(
      width: 366,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDarkMode ? AppColors.greenBackground2 : AppColors.green20,
        ),
        color: isDarkMode ? AppColors.greenBackground2 : Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onTap,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 24, left: 24, right: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        tipoCambio == 'C'
                            ? 'Enviaste: \$$amountOrigin'
                            : 'Enviaste: S/$amountOrigin',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Inter',
                          color: isDarkMode
                              ? Colors.white
                              : AppColors.greenBackground2,
                          height: 16 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: SvgPicture.asset(
                          'assets/icons/favorito-arrow.svg',
                          width: 10,
                          height: 14,
                          colorFilter: ColorFilter.mode(
                            isDarkMode ? AppColors.green2 : AppColors.green10,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      Text(
                        tipoCambio == 'V'
                            ? 'Recibiste \$$amountDestination'
                            : 'Recibiste S/$amountDestination',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Inter',
                          color: isDarkMode
                              ? Colors.white
                              : AppColors.greenBackground2,
                          height: 16 / 14,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8, right: 16),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/point-icon.svg',
                              width: 4,
                              height: 4,
                              colorFilter: ColorFilter.mode(
                                isDarkMode
                                    ? AppColors.green15
                                    : AppColors.greenBackground2,
                                BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: SelectCuentaOrigenCard(
                                isDarkMode: isDarkMode,
                                originAccountType: originAccountType,
                                sabCode: sabCode,
                                tipoCambio: tipoCambio,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: SvgPicture.asset(
                                'assets/icons/operacion-arrow.svg',
                                width: 10,
                                height: 14,
                                colorFilter: ColorFilter.mode(
                                  isDarkMode
                                      ? AppColors.green2
                                      : AppColors.green10,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8, right: 16),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/point-icon.svg',
                              width: 4,
                              height: 4,
                              colorFilter: ColorFilter.mode(
                                isDarkMode
                                    ? AppColors.green15
                                    : AppColors.greenBackground2,
                                BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: SelectCuentaDestinoCard(
                                isDarkMode: isDarkMode,
                                destinationAccountType: destinationAccountType,
                                sabCode: sabCode,
                                tipoCambio: tipoCambio,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Divider(
            color: isDarkMode ? AppColors.green25 : AppColors.green20,
            thickness: 1,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 25, right: 25, bottom: 6.5),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) {
                        return ConfirmacionEliminarFavoritoDialog(
                          favorito: favorito,
                        );
                      },
                    );
                  },
                  child: Text(
                    'Quitar de favoritos',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      color: isDarkMode ? AppColors.rojo3 : AppColors.rojo2,
                      height: 16 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ),
                const Spacer(),
                Container(
                  width: 1.5,
                  height: 45,
                  color: isDarkMode ? AppColors.green25 : AppColors.green20,
                ),
                const Spacer(),
                GestureDetector(
                  onTap: cambipointCambiarState.horarioHabilitado && tieneSaldo
                      ? () {
                          showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) {
                                return ConfirmacionActualizarCambioDialog(
                                    operacionId: operacionId);
                              });
                        }
                      : () {},
                  child: Text(
                    'Repetir operación',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                      color: cambipointCambiarState.horarioHabilitado && tieneSaldo
                          ? (isDarkMode ? AppColors.green2 : AppColors.green10)
                          : (isDarkMode
                              ? AppColors.green18
                              : AppColors.green16),
                      height: 16 / 14,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class SelectCuentaOrigenCard extends ConsumerStatefulWidget {
  const SelectCuentaOrigenCard({
    super.key,
    required this.isDarkMode,
    required this.originAccountType,
    required this.sabCode,
    required this.tipoCambio,
  });

  final bool isDarkMode;
  final String originAccountType;
  final String sabCode;
  final String tipoCambio;

  @override
  SelectCuentaOrigenCardState createState() => SelectCuentaOrigenCardState();
}

class SelectCuentaOrigenCardState
    extends ConsumerState<SelectCuentaOrigenCard> {
  @override
  Widget build(BuildContext context) {
    return widget.originAccountType == 'I'
        ? Row(
            children: [
              SvgPicture.asset(
                widget.isDarkMode
                    ? 'assets/icons/coril-icon-dark.svg'
                    : 'assets/icons/coril-icon-light.svg',
                width: 32,
                height: 32,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cuenta origen en ${widget.tipoCambio == 'V' ? 'soles:' : 'dólares:'}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                        color: widget.isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 16 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Grupo Coril SAB - Cod: ${widget.sabCode}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Inter',
                        color: widget.isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 16 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )
        : Row(
            children: [
              SizedBox(
                width: 32,
                height: 32,
                child: Image.asset(
                  '',
                  // widget.cuentaBancariaOrigenSeleccionada!.cuentaIcono,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cuenta origen en ${widget.tipoCambio == 'V' ? 'soles:' : 'dólares:'}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                        color: widget.isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 16 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '',
                      // '${widget.cuentaBancariaOrigenSeleccionada!.cuentaNombre}: ${widget.cuentaBancariaOrigenSeleccionada!.nroCuenta}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Inter',
                        color: widget.isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 16 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
  }
}

class SelectCuentaDestinoCard extends ConsumerStatefulWidget {
  const SelectCuentaDestinoCard({
    super.key,
    required this.isDarkMode,
    required this.destinationAccountType,
    required this.sabCode,
    required this.tipoCambio,
  });

  final bool isDarkMode;
  final String destinationAccountType;
  final String sabCode;
  final String tipoCambio;

  @override
  SelectCuentaDestinoCardState createState() => SelectCuentaDestinoCardState();
}

class SelectCuentaDestinoCardState
    extends ConsumerState<SelectCuentaDestinoCard> {
  @override
  Widget build(BuildContext context) {
    return widget.destinationAccountType == 'I'
        ? Row(
            children: [
              SvgPicture.asset(
                widget.isDarkMode
                    ? 'assets/icons/coril-icon-dark.svg'
                    : 'assets/icons/coril-icon-light.svg',
                width: 32,
                height: 32,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cuenta destino en ${widget.tipoCambio == 'C' ? 'soles:' : 'dólares:'}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                        color: widget.isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 16 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Grupo Coril SAB - Cod: ${widget.sabCode}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Inter',
                        color: widget.isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 16 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )
        : Row(
            children: [
              SizedBox(
                width: 32,
                height: 32,
                child: Image.asset(
                  '',
                  // widget.cuentaBancariaDestinoSeleccionada!.cuentaIcono,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cuenta destino en ${widget.tipoCambio == 'C' ? 'soles:' : 'dólares:'}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                        color: widget.isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 16 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '',
                      // '${widget.cuentaBancariaDestinoSeleccionada!.cuentaNombre}: ${widget.cuentaBancariaDestinoSeleccionada!.nroCuenta}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Inter',
                        color: widget.isDarkMode
                            ? Colors.white
                            : AppColors.greenBackground2,
                        height: 16 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
  }
}
