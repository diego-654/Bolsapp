import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/widgets/confirmacion_actualizar_cambio_dialog.dart';

class OperacionCard extends ConsumerStatefulWidget {
  const OperacionCard({
    super.key,
    required this.isDarkMode,
    required this.operacionId,
    required this.fecha,
    required this.montoMoneda1,
    required this.montoMoneda2,
    required this.tipoCambio,
    required this.cambioUtilizado,
    required this.status,
    required this.situationCode,
    required this.onTap,
    required this.tieneSaldo,
    // this.nuevaOperacion = false,
  });

  final bool isDarkMode;
  final String operacionId;
  final String fecha;
  final double montoMoneda1;
  final double montoMoneda2;
  final String tipoCambio;
  final String cambioUtilizado;
  final String status;
  final String situationCode;
  final VoidCallback onTap;
  final bool tieneSaldo;
  // final bool nuevaOperacion;

  @override
  _OperacionCardState createState() => _OperacionCardState();
}

class _OperacionCardState extends ConsumerState<OperacionCard> {
  late Estado estado;

  @override
  void initState() {
    super.initState();
    final List<Estado> estados =
        ref.read(cambipointOperacionesProvider).filtrosEstado;

    estado = estados.firstWhere(
      (estado) =>
          estado.situation == widget.situationCode &&
          estado.internalStatus == widget.status,
      orElse: () => Estado(
        nombre: 'Desconocido',
        situation: widget.situationCode,
        internalStatus: widget.status,
        colorLightMode: Colors.grey,
        colorDarkMode: Colors.grey,
        id: '',
      ),
    );

    //print('Estado: ${estado.nombre}, estados: ${estados.map((e) => e.nombre)}');
  }

  @override
  Widget build(BuildContext context) {
    final cambipointCambiarState = ref.watch(cambipointCambiarProvider);

    return Container(
      width: 366,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: widget.isDarkMode
              ? AppColors.greenBackground2
              : AppColors.green20,
        ),
        color: widget.isDarkMode ? AppColors.greenBackground2 : Colors.white,
      ),
      child: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 8),
            child: GestureDetector(
              onTap: cambipointCambiarState.horarioHabilitado && widget.tieneSaldo
                  ? () {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) {
                          return ConfirmacionActualizarCambioDialog(
                            operacionId: widget.operacionId,
                          );
                        },
                      );
                    }
                  : () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.fecha,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      color: widget.isDarkMode
                          ? Colors.white
                          : AppColors.greenBackground2,
                      height: 14 / 13,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                  if (widget.situationCode != "3" && widget.status != "REG")
                    Text(
                      'Repetir operación',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Inter',
                        color: cambipointCambiarState.horarioHabilitado && widget.tieneSaldo
                            ? (widget.isDarkMode
                                ? AppColors.green2
                                : AppColors.green10)
                            : (widget.isDarkMode
                                ? AppColors.green18
                                : AppColors.green16),
                        height: 14 / 13,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: widget.onTap,
            child: Column(
              children: [
                Divider(
                  color:
                      widget.isDarkMode ? AppColors.green24 : AppColors.green20,
                  thickness: 1,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      top: 22, left: 8, right: 15, bottom: 26),
                  child: Row(
                    children: [
                      Column(
                        children: [
                          SvgPicture.asset(
                            'assets/icons/point-icon.svg',
                            width: 4,
                            height: 4,
                            colorFilter: ColorFilter.mode(
                              widget.isDarkMode
                                  ? AppColors.green15
                                  : AppColors.greenBackground2,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: SvgPicture.asset(
                              'assets/icons/operacion-arrow.svg',
                              width: 10,
                              height: 14,
                              colorFilter: ColorFilter.mode(
                                widget.isDarkMode
                                    ? AppColors.green2
                                    : AppColors.green10,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          SvgPicture.asset(
                            'assets/icons/point-icon.svg',
                            width: 4,
                            height: 4,
                            colorFilter: ColorFilter.mode(
                              widget.isDarkMode
                                  ? AppColors.green15
                                  : AppColors.greenBackground2,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  widget.tipoCambio == 'COMPRA'
                                      ? 'Enviaste: \$${widget.montoMoneda1}'
                                      : 'Enviaste: S/${widget.montoMoneda1}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                    color: widget.isDarkMode
                                        ? Colors.white
                                        : AppColors.greenBackground2,
                                    height: 16 / 14,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                                Text(
                                  'Cambio: S/${double.tryParse(widget.cambioUtilizado)?.toStringAsFixed(3)}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                    color: widget.isDarkMode
                                        ? Colors.white
                                        : AppColors.greenBackground2,
                                    height: 16 / 14,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  widget.tipoCambio == 'VENTA'
                                      ? 'Recibiste: \$${widget.montoMoneda2}'
                                      : 'Recibiste: S/${widget.montoMoneda2}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                    color: widget.isDarkMode
                                        ? Colors.white
                                        : AppColors.greenBackground2,
                                    height: 16 / 14,
                                    leadingDistribution:
                                        TextLeadingDistribution.even,
                                  ),
                                ),
                                // widget.nuevaOperacion
                                //     ? Row(
                                //         children: [
                                //           Text(
                                //             'Estado: ',
                                //             style: TextStyle(
                                //               fontSize: 14,
                                //               fontWeight: FontWeight.w500,
                                //               color: widget.isDarkMode
                                //                   ? Colors.white
                                //                   : AppColors.greenBackground2,
                                //               height: 16 / 14,
                                //               leadingDistribution:
                                //                   TextLeadingDistribution.even,
                                //             ),
                                //           ),
                                //           Text(
                                //             'En proceso',
                                //             style: TextStyle(
                                //               fontSize: 14,
                                //               fontWeight: FontWeight.w500,
                                //               color: widget.isDarkMode
                                //                   ? AppColors.filtro1
                                //                   : AppColors.filtro5,
                                //               height: 16 / 14,
                                //               leadingDistribution:
                                //                   TextLeadingDistribution.even,
                                //             ),
                                //           ),
                                //         ],
                                //       )
                                RichText(
                                  text: TextSpan(
                                    text: 'Estado: ',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Inter',
                                      color: widget.isDarkMode
                                          ? Colors.white
                                          : AppColors.greenBackground2,
                                      height: 16 / 14,
                                      leadingDistribution:
                                          TextLeadingDistribution.even,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: estado.nombre,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: 'Inter',
                                          // color: Colors.green,
                                          color: widget.isDarkMode
                                              ? estado.colorDarkMode
                                              : estado.colorLightMode,
                                          height: 16 / 14,
                                          leadingDistribution:
                                              TextLeadingDistribution.even,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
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
