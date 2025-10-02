import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/constants/environment.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/services/socket_service.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/app_bar_cambipoint.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/confirmacion_fuera_horario_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/custom_button.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/input_monto.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/stepper_widget.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/switch_provider.dart';

class CambipointCotizacionScreen extends ConsumerStatefulWidget {
  const CambipointCotizacionScreen({super.key});

  @override
  CambipointCotizacionScreenState createState() =>
      CambipointCotizacionScreenState();
}

class CambipointCotizacionScreenState
    extends ConsumerState<CambipointCotizacionScreen> {
  final socket = SocketService(
    url: Environment.urlSocket,
    failureThreshold: 3,
    resetTimeout: const Duration(seconds: 5),
  );
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref.read(cambipointCambiarProvider.notifier).initData();
      if (!await ref.read(cambipointCambiarProvider.notifier).getHorario()) {
        if (mounted) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) {
              return const ConfirmacionFueraHorarioDialog();
            },
          );
        }
      }
      await ref.read(cambipointCambiarProvider.notifier).getTimer();
      // ref.read(cambipointCambiarProvider.notifier).disconnectWebSocket();

      // socket.onConnected = () => print("WebSocket conectado.");
      // socket.onDisconnected = () => print("WebSocket desconectado.");
      // socket.onMessage = (msg) => print("Mensaje recibido del WebSocket: $msg");
      // socket.onError = (e) => print("Error WebSocket: $e");

      // socket.connect();

      // // Para enviar un mensaje después de conectar
      // Future.delayed(const Duration(seconds: 3), () {
      //   socket.send(
      //     moneda1: '1000',
      //     moneda2: '0',
      //   );
      // });
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = ref.watch(switchProvider).isDarkMode;
    final cambipointCambiarState = ref.watch(cambipointCambiarProvider);
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        ref.read(cambipointCambiarProvider.notifier).disconnectWebSocket();
        ref.read(loaderProvider.notifier).dismissCambipointLoader();
        context.go('/home');
      },
      child: Scaffold(
        appBar: const AppBarCambipoint(
          location: '/home',
        ),
        body: Container(
          color: isDarkMode ? AppColors.greenBackground : Colors.white,
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.only(left: 31, right: 30, top: 32),
                sliver: SliverToBoxAdapter(
                  child: StepperWidget(
                    isDarkMode: isDarkMode,
                    currentStep: 1,
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.only(top: 36, bottom: 30),
                sliver: SliverToBoxAdapter(
                  child: GestureDetector(
                    onTap: () {
                      ref.read(cambipointCambiarProvider.notifier).pauseWebSocket();
                    },
                    child: Center(
                      child: Text(
                        '1. COTIZA AHORA',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Inter',
                          color: isDarkMode
                              ? Colors.white
                              : AppColors.greenBackgroundPopup,
                          height: 22 / 20,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.only(bottom: 16),
                sliver: SliverToBoxAdapter(
                  child:GestureDetector(
                    onTap: () {
                      ref.read(cambipointCambiarProvider.notifier).resumeWebSocket();
                    },
                    child: Center(
                      child: RichText(
                        text: TextSpan(
                          text: 'Tipo de cambio de ',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Inter',
                            color:
                                isDarkMode ? AppColors.green1 : AppColors.green11,
                            height: 18 / 14,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: 'GRUPO CORIL SAB',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Inter',
                                color: isDarkMode
                                    ? AppColors.green1
                                    : AppColors.green11,
                                height: 18 / 14,
                                leadingDistribution: TextLeadingDistribution.even,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                sliver: SliverToBoxAdapter(
                  child: CambioMonedaWidget(
                    isDarkMode: isDarkMode,
                  ),
                ),
              ),
              SliverPadding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                sliver: SliverToBoxAdapter(
                  child: CustomButton(
                    text: 'INICIAR OPERACIÓN',
                    height: 58,
                    fontSize: 16,
                    radius: 8,
                    // isEnabled: cambipointCambiarState.horarioHabilitado,
                    fontWeight: FontWeight.w700,
                    onTap: () async {
                      ref.read(loaderProvider.notifier).showCambipointLoader();
                      // await ref
                      //     .read(cambipointCambiarProvider.notifier)
                      //     .pauseWebSocket();

                      if (cambipointCambiarState.tipoCambio ==
                          TipoCambio.compra) {
                        bool montoMoneda2Valido = await ref
                            .read(cambipointCambiarProvider.notifier)
                            .montoValido(
                                double.tryParse(cambipointCambiarState
                                            .montoMoneda2) ==
                                        null
                                    ? '0'
                                    : cambipointCambiarState.montoMoneda2,
                                double.tryParse(cambipointCambiarState
                                            .montoMoneda1) ==
                                        null
                                    ? '0'
                                    : cambipointCambiarState.montoMoneda1);
                        if (montoMoneda2Valido) {
                          await ref
                              .read(cambipointCambiarProvider.notifier)
                              .changeOperacionEnProceso(true);
                          routerMobile
                              .push('/cambipoint-cotizacion/cuenta-origen');
                        }
                      }

                      if (cambipointCambiarState.tipoCambio ==
                          TipoCambio.venta) {
                        bool montoMoneda1Valido = await ref
                            .read(cambipointCambiarProvider.notifier)
                            .montoValido(
                                double.tryParse(cambipointCambiarState
                                            .montoMoneda1) ==
                                        null
                                    ? '0'
                                    : cambipointCambiarState.montoMoneda1,
                                double.tryParse(cambipointCambiarState
                                            .montoMoneda2) ==
                                        null
                                    ? '0'
                                    : cambipointCambiarState.montoMoneda2);
                        if (montoMoneda1Valido) {
                          await ref
                              .read(cambipointCambiarProvider.notifier)
                              .changeOperacionEnProceso(true);
                          routerMobile
                              .push('/cambipoint-cotizacion/cuenta-origen');
                        }
                      }

                      ref
                          .read(loaderProvider.notifier)
                          .dismissCambipointLoader();
                    },
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class CambioMonedaWidget extends ConsumerStatefulWidget {
  final bool isDarkMode;
  const CambioMonedaWidget({
    super.key,
    required this.isDarkMode,
  });

  @override
  CambioMonedaWidgetState createState() => CambioMonedaWidgetState();
}

class CambioMonedaWidgetState extends ConsumerState<CambioMonedaWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );
  }

  void moverRight() {
    _controller.forward(from: 0.0);
  }

  void moveLeft() {
    _controller.reverse(from: 1.0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cambipointCambiarState = ref.watch(cambipointCambiarProvider);
    return Container(
      width: 366,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 25),
      decoration: BoxDecoration(
        color:
            widget.isDarkMode ? AppColors.greenBackground2 : AppColors.green7,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 318,
            height: 58,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: widget.isDarkMode
                    ? AppColors.greenBackground
                    : AppColors.green12,
                borderRadius: BorderRadius.circular(8)),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      ref
                          .read(cambipointCambiarProvider.notifier)
                          .changeTipoCambio(TipoCambio.compra);
                    },
                    child: Container(
                      height: double.infinity,
                      decoration: BoxDecoration(
                          color: cambipointCambiarState.tipoCambio ==
                                  TipoCambio.compra
                              ? widget.isDarkMode
                                  ? AppColors.green4
                                  : AppColors.green1
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(8)),
                      child: Center(
                        child: Text(
                          'Compra ${cambipointCambiarState.cambioUtilizadoCompra}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Inter',
                            color: cambipointCambiarState.tipoCambio ==
                                    TipoCambio.compra
                                ? widget.isDarkMode
                                    ? Colors.white
                                    : AppColors.green7
                                : widget.isDarkMode
                                    ? AppColors.green8
                                    : Colors.white,
                            height: 18 / 14,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      ref
                          .read(cambipointCambiarProvider.notifier)
                          .changeTipoCambio(TipoCambio.venta);
                    },
                    child: Container(
                      height: double.infinity,
                      decoration: BoxDecoration(
                          color: cambipointCambiarState.tipoCambio ==
                                  TipoCambio.venta
                              ? widget.isDarkMode
                                  ? AppColors.green4
                                  : AppColors.green1
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(8)),
                      child: Center(
                        child: Text(
                          'Venta ${cambipointCambiarState.cambioUtilizadoVenta}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Inter',
                            color: cambipointCambiarState.tipoCambio ==
                                    TipoCambio.venta
                                ? widget.isDarkMode
                                    ? Colors.white
                                    : AppColors.green7
                                : widget.isDarkMode
                                    ? AppColors.green8
                                    : Colors.white,
                            height: 18 / 14,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: 22),
          Stack(
            children: [
              Column(
                children: [
                  Column(
                    verticalDirection:
                        cambipointCambiarState.tipoCambio == TipoCambio.compra
                            ? VerticalDirection.up
                            : VerticalDirection.down,
                    children: [
                      CambioContainer(
                        tipoCambio:
                            cambipointCambiarState.tiposMoneda[0].description,
                        monto: cambipointCambiarState.montoMoneda1,
                        accionText: cambipointCambiarState.tipoCambio ==
                                TipoCambio.venta
                            ? 'Envía'
                            : 'Recibe',
                        onChangedMonto: (value) {
                          ref
                              .read(cambipointCambiarProvider.notifier)
                              .setMontoMoneda1(value);
                        },
                      ),
                      const SizedBox(height: 16),
                      CambioContainer(
                        tipoCambio:
                            cambipointCambiarState.tiposMoneda[1].description,
                        monto: cambipointCambiarState.montoMoneda2,
                        accionText: cambipointCambiarState.tipoCambio ==
                                TipoCambio.compra
                            ? 'Envía'
                            : 'Recibe',
                        onChangedMonto: (value) {
                          ref
                              .read(cambipointCambiarProvider.notifier)
                              .setMontoMoneda2(value);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 27),
                  if (cambipointCambiarState.ahorroPromedio != '')
                    Text(
                      cambipointCambiarState.ahorroPromedio,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Inter',
                        height: 18 / 14,
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                ],
              ),
              Positioned(
                top: 55,
                left: 125,
                child: GestureDetector(
                  onTap: () {
                    final nuevoTipoCambio =
                        cambipointCambiarState.tipoCambio == TipoCambio.compra
                            ? TipoCambio.venta
                            : TipoCambio.compra;
                    setState(() {
                      ref
                          .read(cambipointCambiarProvider.notifier)
                          .changeTipoCambio(nuevoTipoCambio);
                    });
                    if (cambipointCambiarState.tipoCambio ==
                        TipoCambio.compra) {
                      moverRight();
                    } else {
                      moveLeft();
                    }
                  },
                  child: Container(
                    width: 54,
                    height: 54,
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: AppColors.greenBackground.withOpacity(0.5),
                    ),
                    child: Container(
                      width: 36,
                      height: 36,
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: AppColors.green2,
                      ),
                      child: RotationTransition(
                        turns: _controller,
                        child: SvgPicture.asset(
                          'assets/icons/refresh-ccw-05.svg',
                          width: 24,
                          height: 24,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class CambioContainer extends StatelessWidget {
  final String tipoCambio;
  final String monto;
  final Function(String value) onChangedMonto;
  final String accionText;
  const CambioContainer({
    super.key,
    required this.tipoCambio,
    required this.monto,
    required this.accionText,
    required this.onChangedMonto,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 318,
      height: 74,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.white,
        ),
        color: Colors.transparent,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                accionText,
                style: const TextStyle(
                  color: AppColors.green8,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                  height: 18 / 12,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  SvgPicture.asset(
                    tipoCambio == 'PEN'
                        ? 'assets/icons/peru.svg'
                        : 'assets/icons/usa.svg',
                    width: 24,
                    height: 24,
                  ),
                  const SizedBox(width: 9),
                  Text(
                    tipoCambio,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                      height: 20 / 18,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            children: [
              const Spacer(),
              InputMonto(
                monto: monto,
                onChangedMonto: onChangedMonto,
              ),
            ],
          )
        ],
      ),
    );
  }
}
