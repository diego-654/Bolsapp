import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/widgets/confirm_anular_orden_dialog.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/ordenes_vigentes_response.dart';

class CardOrdVig extends ConsumerWidget {
  const CardOrdVig({
    super.key,
    required this.function,
    required this.ordenVigente,
  });

  final Function function;
  final OrdenVigente ordenVigente;

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final bolsappInicioState = ref.watch(bolsappInicioProvider);
    Color colorDes = isDarkMode ? Colors.white : AppColors.primario300;
    if (ordenVigente.estado == '0') {
      colorDes = const Color(0xFF6FCCDD);
    } else if (ordenVigente.estado == '1') {
      colorDes = const Color(0xFFFFB800);
    } else if (ordenVigente.estado == '2') {
      colorDes = const Color(0xFF52CE8B);
    } else if (ordenVigente.estado == '4' || ordenVigente.estado == '6') {
      colorDes = isDarkMode ? Colors.white : AppColors.primario300;
    } else if (ordenVigente.estado == 'C' ||
        ordenVigente.estado == 'E' ||
        ordenVigente.estado == '8' ||
        ordenVigente.estado == '9') {
      colorDes = const Color(0xFFE7165D);
    }

    return Container(
      height: 150,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 14.4 / 12,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                      children: [
                        const TextSpan(
                          text: 'Cantidad: ',
                        ),
                        TextSpan(
                            text: NumberFormatter.formatString(
                                ordenVigente.cantidad),
                            style: const TextStyle(
                                height: 1, fontWeight: FontWeight.w500)),
                      ]),
                ),
                RichText(
                  text: TextSpan(
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 14.4 / 12,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                      children: [
                        const TextSpan(
                          text: 'Valor: ',
                        ),
                        TextSpan(
                            text: ordenVigente.valor,
                            style: const TextStyle(
                                height: 1, fontWeight: FontWeight.w500)),
                      ]),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: TextSpan(
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 14.4 / 12,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Precio: ',
                      ),
                      TextSpan(
                          text: ordenVigente.tipo == '1'
                              ? 'Mercado'
                              : NumberFormatter.format(ordenVigente.precio),
                          style: const TextStyle(
                              height: 1, fontWeight: FontWeight.w500)),
                    ]),
              ),
              RichText(
                text: TextSpan(
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 14.4 / 12,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Operación: ',
                      ),
                      TextSpan(
                          text: ordenVigente.cv == 'C' ? 'Compra' : 'Venta',
                          style: TextStyle(
                              height: 1,
                              fontWeight: FontWeight.w500,
                              color: ordenVigente.cv == 'C'
                                  ? AppColors.estadoExito
                                  : AppColors.secundariosSec201)),
                    ]),
              ),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: TextSpan(
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 14.4 / 12,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Prec. Ejecutado: ',
                      ),
                      TextSpan(
                          text: NumberFormatter.format(
                              ordenVigente.precEjecutado),
                          style: const TextStyle(
                              height: 1, fontWeight: FontWeight.w500)),
                    ]),
              ),
              RichText(
                text: TextSpan(
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white : AppColors.primario300,
                      height: 14.4 / 12,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Cant. Ejecutada: ',
                      ),
                      TextSpan(
                          text: ordenVigente.cantidadEjecutada,
                          style: const TextStyle(
                              height: 1, fontWeight: FontWeight.w500)),
                    ]),
              ),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          RichText(
            text: TextSpan(
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: colorDes,
                  height: 14.4 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
                children: [
                  const TextSpan(
                    text: 'Estado: ',
                  ),
                  TextSpan(
                      text: ordenVigente.estadoDes,
                      style: const TextStyle(
                          height: 1, fontWeight: FontWeight.w500)),
                ]),
          ),
          const Spacer(),
          Container(
            width: double.infinity,
            height: 1,
            color: AppColors.plomo9,
          ),
          const Spacer(),
          Row(
            children: [
              if (ordenVigente.estadoDes != 'Filled' &&
                  ordenVigente.estadoDes != 'Canceled' &&
                  ordenVigente.estadoDes != 'Expired' &&
                  ordenVigente.estado != '2' &&
                  ordenVigente.estado != '4' &&
                  ordenVigente.estado != '6' &&
                  ordenVigente.estado != '8' &&
                  ordenVigente.estado != 'C' &&
                  ordenVigente.estado != 'A') ...[
                GestureDetector(
                  onTap: () {
                    if (bolsappInicioState.modoCambio == ModoCambio.local) {
                      ref
                          .read(bolsappNegProvider2.notifier)
                          .chooseValorCorebitOrdenVigente(
                              valor: ordenVigente.valor,
                              tipoAccion: ordenVigente.cv == 'V'
                                  ? TipoAccion.vender
                                  : TipoAccion.comprar,
                              cantidad: ordenVigente.cantidad,
                              precio: ordenVigente.precio.toString(),
                              tipoOrden: ordenVigente.tipo,
                              fechaVencimiento: ordenVigente.vigencia,
                              ordenVigente: ordenVigente);
                    } else {
                      ref
                          .read(bolsappNegProvider2.notifier)
                          .chooseValorDetalleOrdenVigente(
                              symbol: ordenVigente.valor,
                              tipoAccion: ordenVigente.cv == 'V'
                                  ? TipoAccion.vender
                                  : TipoAccion.comprar,
                              cantidad: ordenVigente.cantidad,
                              precio: ordenVigente.precio.toString(),
                              tipoOrden: ordenVigente.tipo,
                              fechaVencimiento: ordenVigente.vigencia,
                              ordenVigente: ordenVigente);
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: isDarkMode
                            ? AppColors.primarioDarkPri7.withOpacity(0.32)
                            : AppColors.secundariosSec08.withOpacity(0.32),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/icons/edit-03.svg',
                          height: 20,
                          width: 20,
                          colorFilter: ColorFilter.mode(
                            isDarkMode
                                ? AppColors.secundariosLight02
                                : AppColors.primario300,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return ConfirmacionAnularOrdenDialog(
                          ordenVigente: ordenVigente,
                        );
                      },
                    );
                  },
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: isDarkMode
                          ? AppColors.fondoCloseBlack.withOpacity(0.32)
                          : AppColors.secundariosSec203,
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/icons/x-close.svg',
                        height: 20,
                        width: 20,
                        colorFilter: const ColorFilter.mode(
                          AppColors.secundariosSec201,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
              const Spacer(),
              GestureDetector(
                onTap: () {
                  function();
                },
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: Text(
                        'Más información',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: isDarkMode
                              ? AppColors.secundariosLight02
                              : AppColors.masInfoColor,
                          height: 12 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                    SvgPicture.asset(
                      'assets/icons/portafolio_card_mobile_arrow.svg',
                      height: 20,
                      width: 20,
                      colorFilter: ColorFilter.mode(
                        isDarkMode
                            ? AppColors.secundariosLight02
                            : AppColors.ctaC300,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
