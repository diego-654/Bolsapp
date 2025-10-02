import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/number_formatter.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/listado_valores_internacional_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_international_deetail_provider.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/provider/bolsapp_neg_provider2.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';
import 'package:sab_bolsapp/features/shared/services/snackbar_service.dart';
import 'package:visibility_detector/visibility_detector.dart';

class ValorCardBolsappInternacional extends ConsumerStatefulWidget {
  const ValorCardBolsappInternacional({
    super.key,
    required this.valorInternational,
    required this.location,
  });

  final Function location;
  final ValorInternacional valorInternational;

  @override
  ValorCardBolsappInternacionalState createState() =>
      ValorCardBolsappInternacionalState();
}

class ValorCardBolsappInternacionalState
    extends ConsumerState<ValorCardBolsappInternacional>
    with AutomaticKeepAliveClientMixin {
  ValorInternacionalDetails? detalle;
  late bool isLoading;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    isLoading = ref
        .read(internationalDetailsCacheProvider.notifier)
        .containsDetail(widget.valorInternational.symbol01);
    obtenerDetalle();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  autoUpdate() {
    obtenerDetalle();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      obtenerDetalle();
    });
  }

  obtenerDetalle() async {
    detalle = await ref
        .read(internationalDetailsCacheProvider.notifier)
        .getDetail(widget.valorInternational.symbol01);
    // print('Nuevo valor: ${widget.valorInternational.symbol01} - buscador item');

    setState(() {
      isLoading = false;
    });
  }

  stopTimer() {
    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final isDarkMode = ref.read(switchProvider).isDarkMode;

    return VisibilityDetector(
      key: Key('${widget.valorInternational.symbol01}-item'),
      onVisibilityChanged: (VisibilityInfo info) {
        if (info.visibleFraction > 0) {
          autoUpdate();
          // print("El widget es visible: ${info.visibleFraction * 100}%");
        } else {
          // print("El widget no es visible");
          stopTimer();
        }
      },
      child: GestureDetector(
        onTap: () {
          if (!isLoading) {
            if (detalle != null) {
              ref
                  .read(bolsappNegProvider2.notifier)
                  .onChangeValorInternacionalDetail(detalle!);
              widget.location();
            }
          } else {
            SnackbarService.showSnackbar(
                context: context,
                message: 'Cargando los datos, por favor espere unos segundos');
          }
        },
        child: Container(
          height: 60,
          width: double.infinity,
          padding: const EdgeInsets.only(left: 0, right: 6),
          decoration: const BoxDecoration(
            color: Colors.transparent,
            border: Border(
              bottom: BorderSide(
                color: AppColors.primarioLight,
                width: 0.8,
              ),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Image.network(
                  'https://www.grupocoril.com/uploads/sab/dma-sab/${widget.valorInternational.symbol01.toLowerCase()}.png',
                  fit: BoxFit.cover,
                  height: 50,
                  width: 50,
                  errorBuilder: (context, error, stackTrace) {
                    return Image.network(
                        'https://financialmodelingprep.com/image-stock/${widget.valorInternational.symbol01.toUpperCase()}.png',
                        fit: BoxFit.cover,
                        height: 50,
                        width: 50, errorBuilder: (context, error, stackTrace) {
                      return Image.network(
                        'https://www.grupocoril.com/uploads/sab/dma-sab/icon-bolsapp-lite.png',
                        fit: BoxFit.cover,
                        height: 50,
                        width: 50,
                      );
                    });
                  },
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.valorInternational.symbol01,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 18 / 15,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(
                      height: 6,
                    ),
                    Text(
                      widget.valorInternational.name01,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color:
                            isDarkMode ? Colors.white : AppColors.primario300,
                        height: 14.4 / 12,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (!isLoading) ...[
                    if (detalle != null) ...[
                      Text(
                        '\$ ${detalle?.c == 0 ? '' : NumberFormatter.format(detalle?.c)}',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color:
                              isDarkMode ? Colors.white : AppColors.primario300,
                          height: 18 / 15,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                      const SizedBox(
                        height: 6,
                      ),
                      Text(
                        '${detalle?.dp == 0 ? '' : NumberFormatter.format(detalle?.dp)}%',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: (detalle!.dp?.isNegative ?? false)
                              ? AppColors.estadosError01
                              : AppColors.estadoExito,
                          height: 12 / 12,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ] else ...[
                      const Text(
                        'Error',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: AppColors.estadosError01,
                          height: 18 / 15,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ],
                  ] else ...[
                    const SizedBox(
                      width: 10,
                      height: 10,
                      child: Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.tabsBolsapp),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
