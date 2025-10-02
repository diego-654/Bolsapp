import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_cta_coril_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/models/cambipoint_ctas_bancarias_model.dart';

class SelectCuentaDestinoCard extends ConsumerStatefulWidget {
  const SelectCuentaDestinoCard({
    super.key,
    required this.isDarkMode,
    required this.tipoCambio,
    this.cuentaCorilDestinoSeleccionada,
    this.cuentaBancariaDestinoSeleccionada,
  });

  final bool isDarkMode;
  final String tipoCambio;
  final CuentaCoril? cuentaCorilDestinoSeleccionada;
  final CuentaBancaria? cuentaBancariaDestinoSeleccionada;

  @override
  SelectCuentaDestinoCardState createState() => SelectCuentaDestinoCardState();
}

class SelectCuentaDestinoCardState
    extends ConsumerState<SelectCuentaDestinoCard> {
  @override
  Widget build(BuildContext context) {
    return widget.cuentaCorilDestinoSeleccionada == null &&
            widget.cuentaBancariaDestinoSeleccionada == null
        ? Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: widget.isDarkMode
                      ? AppColors.greenBackgroundPopup
                      : AppColors.green15,
                ),
                padding: const EdgeInsets.all(9),
                child: SvgPicture.asset(
                  'assets/icons/credit-card-down.svg',
                  width: 26,
                  height: 26,
                  colorFilter: ColorFilter.mode(
                    widget.isDarkMode ? AppColors.green14 : AppColors.green7,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              const SizedBox(width: 18),
              Text(
                'Selecciona tu cuenta\nde destino en ${widget.tipoCambio}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight:
                      widget.isDarkMode ? FontWeight.w400 : FontWeight.w500,
                  fontFamily: 'Inter',
                  color: widget.isDarkMode
                      ? Colors.white
                      : AppColors.greenBackground2,
                  height: 18 / 16,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              const Spacer(),
              SvgPicture.asset(
                'assets/icons/arrow_right.svg',
                width: 28,
                height: 28,
                colorFilter: ColorFilter.mode(
                  widget.isDarkMode ? AppColors.green1 : AppColors.green10,
                  BlendMode.srcIn,
                ),
              ),
            ],
          )
        : widget.cuentaCorilDestinoSeleccionada != null
            ? Column(
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        widget.isDarkMode
                            ? 'assets/icons/coril-icon-dark.svg'
                            : 'assets/icons/coril-icon-light.svg',
                        width: 26,
                        height: 26,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        widget.cuentaCorilDestinoSeleccionada!.nombreCuenta,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Inter',
                          color:
                              widget.isDarkMode ? Colors.white : AppColors.azulCam1,
                          height: 18 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      // const Spacer(),
                      // Text(
                      //   'Personal',
                      //   style: TextStyle(
                      //     fontSize: 16,
                      //     fontWeight: FontWeight.w400,
                      //     color: widget.isDarkMode
                      //         ? Colors.white
                      //         : AppColors.greenBackground2,
                      //     height: 18 / 16,
                      //     leadingDistribution: TextLeadingDistribution.even,
                      //   ),
                      // ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget
                            .cuentaCorilDestinoSeleccionada!.fullName,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Inter',
                          color: widget.isDarkMode
                              ? Colors.white
                              : AppColors.greenBackground2,
                          height: 18 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      Text(
                        'Cod: ${widget.cuentaCorilDestinoSeleccionada!.codigoSab}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Inter',
                          color: widget.isDarkMode
                              ? Colors.white
                              : AppColors.greenBackground2,
                          height: 18 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ),
                ],
              )
            : widget.cuentaBancariaDestinoSeleccionada != null
                ? Column(
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            widget
                                .cuentaBancariaDestinoSeleccionada!.cuentaIcono,
                            width: 26,
                            height: 26,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            widget
                                        .cuentaBancariaDestinoSeleccionada!
                                        .cuentaNombre ==
                                    'Banco de crédito del Perú'
                                ? 'Banco BCP'
                                : widget
                                    .cuentaBancariaDestinoSeleccionada!
                                    .cuentaNombre,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Inter',
                              color: widget.isDarkMode
                                  ? Colors.white
                                  : AppColors.greenBackground2,
                              height: 18 / 16,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'Moneda: ${widget.cuentaBancariaDestinoSeleccionada!.tipoCambio}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Inter',
                              color: widget.isDarkMode
                                  ? Colors.white
                                  : AppColors.greenBackground2,
                              height: 18 / 16,
                              leadingDistribution: TextLeadingDistribution.even,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Nro de cuenta: ${widget.cuentaBancariaDestinoSeleccionada!.nroCuenta}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Inter',
                          color: widget.isDarkMode
                              ? Colors.white
                              : AppColors.greenBackground2,
                          height: 18 / 16,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  )
                : const SizedBox(height: 0);
  }
}
