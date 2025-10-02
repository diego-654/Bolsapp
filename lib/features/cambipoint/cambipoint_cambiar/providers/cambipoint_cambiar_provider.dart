import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/environment.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_ahorro_promedio_response.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_cta_coril_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_horario_cambipoint_response.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_timer_response.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_tipo_moneda_response.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_validar_valor_response.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/services/cambipoint_cambiar_service.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/services/socket_service.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/widget/confirmacion_actualizar_tiempo_dialog.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/models/cambipoint_ctas_bancarias_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/providers/cambipoint_favoritos_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/models/cambipoint_lista_operaciones_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/models/cambipoint_ver_detalle_operacion_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/services/cambipoint_operaciones_service.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';

final cambipointCambiarProvider =
    StateNotifierProvider<CambipointCambiarNotifier, CambipointCambiarState>(
        (ref) {
  return CambipointCambiarNotifier(ref);
});

class CambipointCambiarNotifier extends StateNotifier<CambipointCambiarState> {
  CambipointCambiarNotifier(this.ref) : super(CambipointCambiarState());
  final Ref ref;
  Timer? timer;
  SocketService? socket;

  initData() async {
    ref.read(loaderProvider.notifier).showCambipointLoader();
    state = state.copyWith(
      filterType: FilterType.all,
      cuentasCorilOrigen: const [],
      cuentasCorilDestino: const [],
      cuentaCorilOrigenSeleccionada: () => null,
      cuentaBancariaOrigenSeleccionada: () => null,
      cuentaCorilDestinoSeleccionada: () => null,
      cuentaBancariaDestinoSeleccionada: () => null,
      comprobante: () => null,
      comprobanteName: '',
      cambioUtilizadoCompra: '',
      cambioUtilizadoVenta: '',
      montoMoneda2: '1000',
      tipoCambio: TipoCambio.compra,
      tipoCambioEditado: TipoCambio.compra,
      estaModificando: false,
      operacionEnProceso: false,
    );

    await connectWebSocket();

    await setMontoMoneda2(state.montoMoneda2);
    await getAhorroPromedio();
    ref.read(loaderProvider.notifier).dismissCambipointLoader();
  }

  Future<void> connectWebSocket() async {
    socket = SocketService(
      url: Environment.urlSocket,
      failureThreshold: 3,
      resetTimeout: const Duration(seconds: 5),
    );

    socket?.connect();

    socket?.onMessage = (message) {
      try {
        final data = jsonDecode(message);
        _handleExchangeRateUpdate(data);
        print('MESSAGE RECEIVED WebSocket: $data');
      } catch (e) {
        print('Error al decodificar mensaje: $e');
      }
    };

    Future.delayed(const Duration(seconds: 3), () {
      socket?.send(
        // operationType: state.tipoCambio == TipoCambio.compra ? 'BUY' : 'SELL'
        moneda2: state.montoMoneda2,
        moneda1: '0',
      );
    });
  }

  void disconnectWebSocket() {
    socket?.disconnect();
  }

  Future<void> pauseWebSocket() async {
    socket?.pause();
  }

  Future<void> resumeWebSocket() async {
    socket?.resume();
  }

  Future<void> restartWebSocket() async {
    await pauseWebSocket();
    await resumeWebSocket();
  }

  void _handleExchangeRateUpdate(dynamic data) {
    // reinicializar el futuro
    try {
      Map<String, dynamic> rateData;
      if (data is String) {
        rateData = jsonDecode(data) as Map<String, dynamic>;
      } else if (data is Map<String, dynamic>) {
        rateData = data;
      } else {
        return;
      }

      final double? bidRate = (rateData['bidRate'] as num?)?.toDouble();
      final double? askRate = (rateData['askRate'] as num?)?.toDouble();

      // if ((bidRate ?? 0) != 0 || (askRate ?? 0) != 0) {
      //   state = state.copyWith(
      //     cambioUtilizadoCompra: bidRate != null
      //         ? 'S/${bidRate.toStringAsFixed(3)}'
      //         : state.cambioUtilizadoCompra,
      //     cambioUtilizadoVenta: askRate != null
      //         ? 'S/${askRate.toStringAsFixed(3)}'
      //         : state.cambioUtilizadoVenta,
      //   );
      // }

      final double cambioCompraUtilizado = (bidRate == null || bidRate == 0)
          ? double.tryParse(state.cambioUtilizadoCompra.replaceAll('S/', '')) ??
              0
          : bidRate;
      final double cambioVentaUtilizado = (askRate == null || askRate == 0)
          ? double.tryParse(state.cambioUtilizadoVenta.replaceAll('S/', '')) ??
              0
          : askRate;

      // Actualizar montos principales
      actualizarMontos(
        isChangingMonto1: state.isChangingMontoMoneda1,
        isChangingMonto2: state.isChangingMontoMoneda2,
        tipoCambio: state.tipoCambio,
        monto1: state.montoMoneda1,
        monto2: state.montoMoneda2,
        cambioCompraUtilizado: cambioCompraUtilizado,
        cambioVentaUtilizado: cambioVentaUtilizado,
        setCambioUtilizadoCompra: (value) => state = state.copyWith(
          cambioUtilizadoCompra: value,
          cambioUtilizadoCompraEditado: value,
        ),
        setCambioUtilizadoVenta: (value) => state = state.copyWith(
          cambioUtilizadoVenta: value,
          cambioUtilizadoVentaEditado: value,
        ),
        setMonto1: (value) => state = state.copyWith(montoMoneda1: value),
        setMonto2: (value) => state = state.copyWith(montoMoneda2: value),
      );

      // Actualizar montos editados
      actualizarMontos(
        isChangingMonto1: state.isChangingMontoMoneda1Editado,
        isChangingMonto2: state.isChangingMontoMoneda2Editado,
        tipoCambio: state.tipoCambioEditado,
        monto1: state.montoMoneda1Editado,
        monto2: state.montoMoneda2Editado,
        cambioCompraUtilizado: cambioCompraUtilizado,
        cambioVentaUtilizado: cambioVentaUtilizado,
        setCambioUtilizadoCompra: (value) =>
            state = state.copyWith(cambioUtilizadoCompraEditado: value),
        setCambioUtilizadoVenta: (value) =>
            state = state.copyWith(cambioUtilizadoVentaEditado: value),
        setMonto1: (value) =>
            state = state.copyWith(montoMoneda1Editado: value),
        setMonto2: (value) =>
            state = state.copyWith(montoMoneda2Editado: value),
      );

      if (state.isChangingMontoMoneda2) {
        print(
          'Monto moneda 2: ${state.montoMoneda2}, monto moneda 1: ${state.montoMoneda1}, tipo de cambio: ${state.cambioUtilizadoCompra}, ${state.cambioUtilizadoVenta}',
        );
      }

      getAhorroPromedio();
    } catch (e) {
      print('Error al procesar actualización de tasa: $e');
    }
  }

  void actualizarMontos({
    required bool isChangingMonto1,
    required bool isChangingMonto2,
    required TipoCambio tipoCambio,
    required String monto1,
    required String monto2,
    required double cambioCompraUtilizado,
    required double cambioVentaUtilizado,
    required void Function(String) setCambioUtilizadoCompra,
    required void Function(String) setCambioUtilizadoVenta,
    required void Function(String) setMonto1,
    required void Function(String) setMonto2,
  }) {
    if (isChangingMonto1) {
      final double monto1Value = double.tryParse(monto1) ?? 0;
      final double rate = tipoCambio == TipoCambio.compra
          ? cambioCompraUtilizado
          : cambioVentaUtilizado;
      if (rate != 0) {
        setMonto2((monto1Value / rate).toStringAsFixed(2));
        setCambioUtilizadoCompra(
          'S/${cambioCompraUtilizado.toStringAsFixed(3)}',
        );
        setCambioUtilizadoVenta(
          'S/${cambioVentaUtilizado.toStringAsFixed(3)}',
        );
      }
    }
    if (isChangingMonto2) {
      final double monto2Value = double.tryParse(monto2) ?? 0;
      final double rate = tipoCambio == TipoCambio.compra
          ? cambioCompraUtilizado
          : cambioVentaUtilizado;
      setMonto1((monto2Value * rate).toStringAsFixed(2));
      setCambioUtilizadoCompra(
        'S/${cambioCompraUtilizado.toStringAsFixed(3)}',
      );
      setCambioUtilizadoVenta(
        'S/${cambioVentaUtilizado.toStringAsFixed(3)}',
      );
    }
  }

  Future<void> getTimer() async {
    try {
      final TimerResponse response = await CambipointCambiarService.getData(
        transaction: state.tipoCambio == TipoCambio.compra ? 'C' : 'V',
        fxRateBuy:
            double.tryParse(state.cambioUtilizadoCompra.replaceAll('S/', '')) ??
                0,
        fxRateSell:
            double.tryParse(state.cambioUtilizadoVenta.replaceAll('S/', '')) ??
                0,
        amount: state.tipoCambio == TipoCambio.compra
            ? double.parse(state.montoMoneda2)
            : double.parse(state.montoMoneda1),
      );

      if (response.success) {
        state = state.copyWith(
          cambioUtilizadoTime:
              response.data.first.validUntilMilliseconds.toDouble(),
        );
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(_.message, SnackbarType.info);
    }
  }

  void startTimer() {
    final duration = Duration(milliseconds: state.cambioUtilizadoTime.toInt());
    timer?.cancel();

    _updateCotizacionTime(duration);

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final remainingTime = duration - Duration(seconds: timer.tick);

      if (remainingTime <= Duration.zero) {
        stopTimer();
        timer.cancel();
        _showExpiredDialog();
        return;
      }

      _updateCotizacionTime(remainingTime);
    });
  }

  void _updateCotizacionTime(Duration remainingTime) {
    final minutes = remainingTime.inMinutes.toString().padLeft(2, '0');
    final seconds = (remainingTime.inSeconds % 60).toString().padLeft(2, '0');
    final formattedTime = '$minutes:$seconds';

    state = state.copyWith(cotizacionTime: formattedTime);
  }

  void _showExpiredDialog() {
    final context = rootNavigatorKey.currentContext;
    if (context == null) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return ConfirmacionActualizarTiempoDialog(
            estaModificando: state.estaModificando);
      },
    );
  }

  stopTimer() {
    timer?.cancel();
  }

  changeTipoCambio(TipoCambio tipoCambio,
      [String cambioUtilizadoCompra = '', String cambioUtilizadoVenta = '']) {
    state = state.copyWith(
      tipoCambio: tipoCambio,
      cambioUtilizadoCompra: cambioUtilizadoCompra == ''
          ? state.cambioUtilizadoCompra
          : cambioUtilizadoCompra,
      cambioUtilizadoVenta: cambioUtilizadoVenta == ''
          ? state.cambioUtilizadoVenta
          : cambioUtilizadoVenta,
    );

    if (state.isChangingMontoMoneda2) {
      setMontoMoneda2(state.montoMoneda2);
    } else {
      setMontoMoneda1(state.montoMoneda1);
    }
    getAhorroPromedio();
  }

  changeFilterType(FilterType filterType) {
    state = state.copyWith(filterType: filterType);
  }

  changeCuentaCorilOrigenSeleccionada(CuentaCoril cuentaCoril) async {
    state = state.copyWith(
      cuentaCorilOrigenSeleccionada: () => cuentaCoril,
      cuentaCorilDestinoSeleccionada: () => cuentaCoril,
      cuentaBancariaOrigenSeleccionada: () => null,
    );
  }

  changeCuentaBancariaOrigenSeleccionada(CuentaBancaria cuentaBancaria) async {
    state = state.copyWith(
      cuentaBancariaOrigenSeleccionada: () => cuentaBancaria,
      cuentaCorilOrigenSeleccionada: () => null,
    );
  }

  changeCuentaCorilDestinoSeleccionada(CuentaCoril cuentaCoril) async {
    state = state.copyWith(
      cuentaCorilDestinoSeleccionada: () => cuentaCoril,
      cuentaBancariaDestinoSeleccionada: () => null,
    );
  }

  changeCuentaBancariaDestinoSeleccionada(CuentaBancaria cuentaBancaria) async {
    state = state.copyWith(
      cuentaBancariaDestinoSeleccionada: () => cuentaBancaria,
      cuentaCorilDestinoSeleccionada: () => null,
    );
  }

  subirComprobante(Uint8List imageBytes, String imageName) {
    state = state.copyWith(
      comprobante: () => imageBytes,
      comprobanteName: imageName,
    );
  }

  eliminarComprobante() {
    state = state.copyWith(
      comprobante: () => null,
      comprobanteName: '',
    );
  }

  addOperacion() async {
    await ref.read(cambipointOperacionesProvider.notifier).addOperacion(
          state.tipoCambio == TipoCambio.compra
              ? double.parse(state.cambioUtilizadoCompra.replaceAll('S/', ''))
              : double.parse(state.cambioUtilizadoVenta.replaceAll('S/', '')),
          state.tipoCambio == TipoCambio.compra ? 'C' : 'V',
          state.tipoCambio == TipoCambio.compra ? '2' : '1',
          state.tipoCambio == TipoCambio.compra
              ? double.parse(state.montoMoneda2)
              : double.parse(state.montoMoneda1),
          state.tipoCambio == TipoCambio.compra ? '1' : '2',
          state.tipoCambio == TipoCambio.compra
              ? double.parse(state.montoMoneda1)
              : double.parse(state.montoMoneda2),
        );
  }

  toggleFavorite() async {
    ref.read(loaderProvider.notifier).showCambipointLoader();
    if (state.operacion == null) return;
    await ref.read(cambipointFavoritosProvider.notifier).toggleFavorito(
          state.operacion!.idOperation.toString(),
          state.operacion!.transactionType == 'COMPRA' ? 'C' : 'V',
          double.parse(
              double.parse(state.operacion!.exchangeRate).toStringAsFixed(3)),
          state.operacion!.depositCurrencyCode,
          state.operacion!.depositCurrency,
          double.parse(state.operacion!.depositAmount),
          state.operacion!.remunerationCurrencyCode,
          state.operacion!.remunerationCurrency,
          double.parse(state.operacion!.remunerationAmount),
        );

    await verDetalleOperacion();

    ref.read(loaderProvider.notifier).dismissCambipointLoader();
    if (state.operacion!.favoriteFlag == '1') {
      ref.read(snackbarProvider.notifier).showSnackbar(
          'Agregaste operación a favoritos con éxito.',
          SnackbarType.cambipoint);
    } else {
      ref.read(snackbarProvider.notifier).showSnackbar(
          'Se ha eliminado de favoritos con éxito.', SnackbarType.cambipoint);
    }
  }

  Future<void> verDetalleOperacion() async {
    ref.read(loaderProvider.notifier).showCambipointLoader();
    await ref.read(bolsappInicioProvider.notifier).buscarPass();
    final String sabCode = ref.read(bolsappInicioProvider).ccli01;

    try {
      final VerDetalleOperacionResponse response =
          await CambipointOperacionesService.detalleOperacion(
        sabCode: sabCode,
        operacionId: state.operacion?.idOperation.toString() ?? '',
      );

      state = state.copyWith(
        operacion: () => response.operaciones.first,
      );
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(_.message, SnackbarType.info);
    }
    ref.read(loaderProvider.notifier).dismissCambipointLoader();
  }

  // Modifica setMontoMoneda1
  Future<void> setMontoMoneda1(String montoMoneda1) async {
    state = state.copyWith(
      montoMoneda1: montoMoneda1,
      isChangingMontoMoneda1: true,
      isChangingMontoMoneda2: false,
      isChangingMontoMoneda1Editado: false,
      isChangingMontoMoneda2Editado: false,
    );

    if (montoMoneda1.isEmpty) return;

    if (double.tryParse(montoMoneda1) == null) return;

    // if (socket?.channel == null || socket?.channel!.closeCode != null) {
    //   // print('El canal no está conectado, reconectando...');
    //   await connectWebSocket();
    // }

    try {
      // Enviar solicitud de actualización
      socket?.send(moneda1: state.montoMoneda1, moneda2: '0');
    } catch (e) {
      // await connectWebSocket();
      // Volver a intentar
      await setMontoMoneda1(montoMoneda1);
    }
  }

  // Modifica setMontoMoneda2 de manera similar
  Future<void> setMontoMoneda2(String montoMoneda2) async {
    state = state.copyWith(
      montoMoneda2: montoMoneda2,
      isChangingMontoMoneda2: true,
      isChangingMontoMoneda1: false,
      isChangingMontoMoneda1Editado: false,
      isChangingMontoMoneda2Editado: false,
    );

    if (montoMoneda2.isEmpty) return;

    if (double.tryParse(montoMoneda2) == null) return;

    // if (socket?.channel == null || socket?.channel!.closeCode != null) {
    //   // print('El canal no está conectado, reconectando...');
    //   await connectWebSocket();
    // }

    try {
      // Enviar solicitud de actualización
      socket?.send(moneda1: '0', moneda2: state.montoMoneda2);
    } catch (e) {
      // Reconectar si hay error
      await connectWebSocket();
      // Volver a intentar
      await setMontoMoneda2(montoMoneda2);
    }
  }

  updateCambioUtilizado() async {
    if (state.tipoCambio == TipoCambio.venta) {
      await setMontoMoneda1(state.montoMoneda1);
      await setMontoMoneda1Editado(state.montoMoneda1Editado);
    } else {
      await setMontoMoneda2(state.montoMoneda2);
      await setMontoMoneda2Editado(state.montoMoneda2Editado);
    }
  }

  changeEstaModificando(bool estaModificando) {
    state = state.copyWith(estaModificando: estaModificando);
  }

  Future<void> setMontoMoneda1Editado(String montoMoneda1Editado) async {
    state = state.copyWith(
      montoMoneda1Editado: montoMoneda1Editado,
      isChangingMontoMoneda1Editado: true,
      isChangingMontoMoneda2Editado: false,
      isChangingMontoMoneda1: false,
      isChangingMontoMoneda2: false,
    );

    if (montoMoneda1Editado.isEmpty) return;

    if (double.tryParse(montoMoneda1Editado) == null) return;

    // if (socket?.channel == null || socket?.channel!.closeCode != null) {
    //   // print('El canal no está conectado, reconectando...');
    //   await connectWebSocket();
    // }

    try {
      // Enviar solicitud de actualización
      socket?.send(moneda1: state.montoMoneda1Editado, moneda2: '0');
    } catch (e) {
      // Reconectar si hay error
      await connectWebSocket();
      // Volver a intentar
      await setMontoMoneda1Editado(montoMoneda1Editado);
    }
  }

  Future<void> setMontoMoneda2Editado(String montoMoneda2Editado) async {
    state = state.copyWith(
      montoMoneda2Editado: montoMoneda2Editado,
      isChangingMontoMoneda2Editado: true,
      isChangingMontoMoneda1Editado: false,
      isChangingMontoMoneda1: false,
      isChangingMontoMoneda2: false,
    );

    if (montoMoneda2Editado.isEmpty) return;

    if (double.tryParse(montoMoneda2Editado) == null) return;

    // if (socket?.channel == null || socket?.channel!.closeCode != null) {
    //   // print('El canal no está conectado, reconectando...');
    //   await connectWebSocket();
    // }

    try {
      // Enviar solicitud de actualización
      socket?.send(moneda1: '0', moneda2: state.montoMoneda2Editado);
    } catch (e) {
      // Reconectar si hay error
      await connectWebSocket();
      // Volver a intentar
      await setMontoMoneda2Editado(montoMoneda2Editado);
    }
  }

  changeTipoCambioEditado(TipoCambio tipoCambio) {
    state = state.copyWith(tipoCambioEditado: tipoCambio);
    if (state.isChangingMontoMoneda2) {
      setMontoMoneda2Editado(state.montoMoneda2Editado);
    } else {
      setMontoMoneda1Editado(state.montoMoneda1Editado);
    }
  }

  editarMontoMoneda1() {
    setMontoMoneda1(state.montoMoneda1Editado);
  }

  editarMontoMoneda2() {
    setMontoMoneda2(state.montoMoneda2Editado);
  }

  editarTipoCambio() {
    changeTipoCambio(
      state.tipoCambioEditado,
      state.cambioUtilizadoCompraEditado,
      state.cambioUtilizadoVentaEditado,
    );
  }

  changeOperacionEnProceso(bool operacionEnProceso) {
    state = state.copyWith(operacionEnProceso: operacionEnProceso);
  }

  changeNuevaOperacion(bool nuevaOperacion) {
    state = state.copyWith(nuevaOperacion: nuevaOperacion);
  }

  Future<void> getTipoMoneda() async {
    try {
      final TipoMonedaResponse response =
          await CambipointCambiarService.getTipoMoneda();

      state = state.copyWith(
        tiposMoneda: response.data,
      );
    } catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    }
  }

  Future<bool> getHorario() async {
    ref.read(loaderProvider.notifier).showCambipointLoader();
    try {
      final HorarioCambipointResponse response =
          await CambipointCambiarService.horarioCambipoint();

      ref.read(loaderProvider.notifier).dismissCambipointLoader();

      state = state.copyWith(
        horarioHabilitado: response.data[0].codigo == 1 ? true : false,
      );

      return response.data[0].codigo == 1 ? true : false;
    } on ServiceException catch (_) {
      ref.read(loaderProvider.notifier).dismissCambipointLoader();
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
      return false;
    }
  }

  Future<bool> montoValido(String amount, String destinationAmount) async {
    final String transaction = state.tipoCambio == state.tipoCambioEditado
        ? state.tipoCambio == TipoCambio.compra
            ? 'C'
            : 'V'
        : state.tipoCambioEditado == TipoCambio.compra
            ? 'C'
            : 'V';
    try {
      final ValidarValorResponse response =
          await CambipointCambiarService.validarValores(
        amount: double.parse(amount),
        transaction: transaction,
        currency: transaction == 'C' ? '2' : '1',
        destinationCurrency: transaction == 'C' ? '1' : '2',
        destinationAmount: double.parse(destinationAmount),
        exchangeRate: transaction == 'C'
            ? double.parse(state.cambioUtilizadoCompra.replaceAll('S/', ''))
            : double.parse(state.cambioUtilizadoVenta.replaceAll('S/', '')),
      );
      if (!response.success) {
        ref.read(loaderProvider.notifier).dismissLoader();
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar(response.msg, SnackbarType.info);
      }

      return response.success;
    } on ServiceException catch (_) {
      ref.read(loaderProvider.notifier).dismissLoader();
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
      return false;
    }
  }

  Future<void> getAhorroPromedio() async {
    try {
      final AhorroPromedioResponse response =
          await CambipointCambiarService.getAhorroPromedio(
        amount: state.tipoCambio == TipoCambio.compra
            ? double.parse(state.montoMoneda2)
            : double.parse(state.montoMoneda1),
        transaction: state.tipoCambio == TipoCambio.compra ? 'C' : 'V',
      );
      if (response.success) {
        state = state.copyWith(
          ahorroPromedio: response.msg,
        );
        return;
      }
      state = state.copyWith(ahorroPromedio: '');
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    }
  }

  Future<void> getCuentasCorilOrigen() async {
    try {
      final String numDocument = ref.read(loginProvider).numeroDocumento;
      final String typeDocument =
          ref.read(loginProvider).tipoDocumento?.descripcion ?? '';
      final CuentasCorilResponse response =
          await CambipointCambiarService.getCuentasCoril(
        companyDocumentNumber: '',
        personalDocumentNumber: numDocument,
        typeOfDocument: typeDocument == 'D.N.I.' ? '1' : '2',
        typeOfCurrency: state.tipoCambio == TipoCambio.compra ? '2' : '1',
        amount: state.tipoCambio == TipoCambio.compra
            ? double.parse(state.montoMoneda2)
            : double.parse(state.montoMoneda1),
      );
      if (response.success) {
        state = state.copyWith(
          cuentasCorilOrigen: response.data,
        );
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    }
  }

  Future<void> getCuentasCorilDestino() async {
    try {
      final String numDocument = ref.read(loginProvider).numeroDocumento;
      final String typeDocument =
          ref.read(loginProvider).tipoDocumento?.descripcion ?? '';
      final CuentasCorilResponse response =
          await CambipointCambiarService.getCuentasCoril(
        companyDocumentNumber: '',
        personalDocumentNumber: numDocument,
        typeOfDocument: typeDocument == 'D.N.I.' ? '1' : '2',
        typeOfCurrency: state.tipoCambio == TipoCambio.venta ? '2' : '1',
        amount: state.tipoCambio == TipoCambio.venta
            ? double.parse(state.montoMoneda2)
            : double.parse(state.montoMoneda1),
      );
      if (response.success) {
        state = state.copyWith(
          cuentasCorilDestino: response.data,
        );
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    }
  }

  Future<void> funcionEspera() async {
    try {
      await Future.wait([
        getTipoMoneda(),
      ]);

      routerMobile.go('/cambipoint-cambiar');
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
      AppRouter.pop('');
    }
  }

  setOperacion(Operacion operacion) {
    state = state.copyWith(operacion: () => operacion);
  }
}

enum TipoCambio { compra, venta }

class CambipointState {
  final bool cambipointHabilitado;

  CambipointState({
    this.cambipointHabilitado = true,
  });

  CambipointState copyWith({
    bool? cambipointHabilitado,
  }) {
    return CambipointState(
      cambipointHabilitado: cambipointHabilitado ?? this.cambipointHabilitado,
    );
  }
}

enum FilterType { all, coril, bancario }

class CambipointCambiarState {
  final TipoCambio tipoCambio;
  final TipoCambio tipoCambioEditado;
  final List<TipoMoneda> tiposMoneda;
  final String cotizacionTime;
  final double cambioUtilizadoTime;
  final FilterType filterType;
  final String cambioUtilizadoCompra;
  final String cambioUtilizadoVenta;
  final String cambioUtilizadoCompraEditado;
  final String cambioUtilizadoVentaEditado;
  final String montoMoneda1;
  final String montoMoneda1Editado;
  final bool isChangingMontoMoneda1;
  final bool isChangingMontoMoneda1Editado;
  final String montoMoneda2;
  final String montoMoneda2Editado;
  final bool isChangingMontoMoneda2;
  final bool isChangingMontoMoneda2Editado;
  final String ahorroPromedio;
  final List<CuentaCoril> cuentasCorilOrigen;
  final CuentaCoril? cuentaCorilOrigenSeleccionada;
  final List<CuentaCoril> cuentasCorilDestino;
  final CuentaCoril? cuentaCorilDestinoSeleccionada;
  final CuentaBancaria? cuentaBancariaOrigenSeleccionada;
  final CuentaBancaria? cuentaBancariaDestinoSeleccionada;
  final Uint8List? comprobante;
  final String comprobanteName;
  final bool estaModificando;
  final bool operacionEnProceso;
  final bool horarioHabilitado;
  final Operacion? operacion;
  final bool nuevaOperacion;
  final String montoPrueba1;
  final String montoPrueba2;

  CambipointCambiarState({
    this.tipoCambio = TipoCambio.venta,
    this.tipoCambioEditado = TipoCambio.venta,
    this.tiposMoneda = const [],
    this.cotizacionTime = '05:00',
    this.cambioUtilizadoTime = 0,
    this.filterType = FilterType.all,
    this.cambioUtilizadoCompra = '',
    this.cambioUtilizadoVenta = '',
    this.cambioUtilizadoCompraEditado = '',
    this.cambioUtilizadoVentaEditado = '',
    this.montoMoneda1 = '0',
    this.montoMoneda1Editado = '0',
    this.isChangingMontoMoneda1 = false,
    this.isChangingMontoMoneda1Editado = false,
    this.montoMoneda2 = '0',
    this.montoMoneda2Editado = '0',
    this.isChangingMontoMoneda2 = false,
    this.isChangingMontoMoneda2Editado = false,
    this.ahorroPromedio = '',
    this.cuentasCorilOrigen = const [],
    this.cuentaCorilOrigenSeleccionada,
    this.cuentasCorilDestino = const [],
    this.cuentaCorilDestinoSeleccionada,
    this.cuentaBancariaOrigenSeleccionada,
    this.cuentaBancariaDestinoSeleccionada,
    this.comprobante,
    this.comprobanteName = '',
    this.estaModificando = false,
    this.operacionEnProceso = false,
    this.horarioHabilitado = true,
    this.operacion,
    this.nuevaOperacion = false,
    this.montoPrueba1 = '',
    this.montoPrueba2 = '',
  });

  CambipointCambiarState copyWith({
    TipoCambio? tipoCambio,
    TipoCambio? tipoCambioEditado,
    List<TipoMoneda>? tiposMoneda,
    String? cotizacionTime,
    double? cambioUtilizadoTime,
    FilterType? filterType,
    String? cambioUtilizadoCompra,
    String? cambioUtilizadoVenta,
    String? cambioUtilizadoCompraEditado,
    String? cambioUtilizadoVentaEditado,
    String? montoMoneda1,
    String? montoMoneda1Editado,
    bool? isChangingMontoMoneda1,
    bool? isChangingMontoMoneda1Editado,
    String? montoMoneda2,
    String? montoMoneda2Editado,
    bool? isChangingMontoMoneda2,
    bool? isChangingMontoMoneda2Editado,
    String? ahorroPromedio,
    String? comprobanteName,
    bool? estaModificando,
    bool? operacionEnProceso,
    List<CuentaCoril>? cuentasCorilOrigen,
    ValueGetter<CuentaCoril?>? cuentaCorilOrigenSeleccionada,
    List<CuentaCoril>? cuentasCorilDestino,
    ValueGetter<CuentaCoril?>? cuentaCorilDestinoSeleccionada,
    ValueGetter<CuentaBancaria?>? cuentaBancariaOrigenSeleccionada,
    ValueGetter<CuentaBancaria?>? cuentaBancariaDestinoSeleccionada,
    ValueGetter<Uint8List?>? comprobante,
    bool? horarioHabilitado,
    ValueGetter<Operacion?>? operacion,
    bool? nuevaOperacion,
    String? montoPrueba1,
    String? montoPrueba2,
  }) {
    return CambipointCambiarState(
      tipoCambio: tipoCambio ?? this.tipoCambio,
      tipoCambioEditado: tipoCambioEditado ?? this.tipoCambioEditado,
      tiposMoneda: tiposMoneda ?? this.tiposMoneda,
      cotizacionTime: cotizacionTime ?? this.cotizacionTime,
      cambioUtilizadoTime: cambioUtilizadoTime ?? this.cambioUtilizadoTime,
      filterType: filterType ?? this.filterType,
      cuentasCorilOrigen: cuentasCorilOrigen ?? this.cuentasCorilOrigen,
      cuentaCorilOrigenSeleccionada: cuentaCorilOrigenSeleccionada != null
          ? cuentaCorilOrigenSeleccionada()
          : this.cuentaCorilOrigenSeleccionada,
      cuentasCorilDestino: cuentasCorilDestino ?? this.cuentasCorilDestino,
      cuentaCorilDestinoSeleccionada: cuentaCorilDestinoSeleccionada != null
          ? cuentaCorilDestinoSeleccionada()
          : this.cuentaCorilDestinoSeleccionada,
      cuentaBancariaOrigenSeleccionada: cuentaBancariaOrigenSeleccionada != null
          ? cuentaBancariaOrigenSeleccionada()
          : this.cuentaBancariaOrigenSeleccionada,
      cuentaBancariaDestinoSeleccionada:
          cuentaBancariaDestinoSeleccionada != null
              ? cuentaBancariaDestinoSeleccionada()
              : this.cuentaBancariaDestinoSeleccionada,
      comprobante: comprobante != null ? comprobante() : this.comprobante,
      estaModificando: estaModificando ?? this.estaModificando,
      operacionEnProceso: operacionEnProceso ?? this.operacionEnProceso,
      comprobanteName: comprobanteName ?? this.comprobanteName,
      cambioUtilizadoCompra:
          cambioUtilizadoCompra ?? this.cambioUtilizadoCompra,
      cambioUtilizadoVenta: cambioUtilizadoVenta ?? this.cambioUtilizadoVenta,
      cambioUtilizadoCompraEditado:
          cambioUtilizadoCompraEditado ?? this.cambioUtilizadoCompraEditado,
      cambioUtilizadoVentaEditado:
          cambioUtilizadoVentaEditado ?? this.cambioUtilizadoVentaEditado,
      montoMoneda1: montoMoneda1 ?? this.montoMoneda1,
      montoMoneda2: montoMoneda2 ?? this.montoMoneda2,
      montoMoneda1Editado: montoMoneda1Editado ?? this.montoMoneda1Editado,
      montoMoneda2Editado: montoMoneda2Editado ?? this.montoMoneda2Editado,
      isChangingMontoMoneda1:
          isChangingMontoMoneda1 ?? this.isChangingMontoMoneda1,
      isChangingMontoMoneda1Editado:
          isChangingMontoMoneda1Editado ?? this.isChangingMontoMoneda1Editado,
      isChangingMontoMoneda2:
          isChangingMontoMoneda2 ?? this.isChangingMontoMoneda2,
      isChangingMontoMoneda2Editado:
          isChangingMontoMoneda2Editado ?? this.isChangingMontoMoneda2Editado,
      ahorroPromedio: ahorroPromedio ?? this.ahorroPromedio,
      horarioHabilitado: horarioHabilitado ?? this.horarioHabilitado,
      operacion: operacion != null ? operacion() : this.operacion,
      nuevaOperacion: nuevaOperacion ?? this.nuevaOperacion,
      montoPrueba1: montoPrueba1 ?? this.montoPrueba1,
      montoPrueba2: montoPrueba2 ?? this.montoPrueba2,
    );
  }
}
