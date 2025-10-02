import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/constants/environment.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_cta_coril_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/models/cambipoint_validar_valor_response.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/providers/cambipoint_cambiar_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_cambiar/services/cambipoint_cambiar_service.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/models/cambipoint_ctas_bancarias_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/providers/cambipoint_favoritos_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/models/cambipoint_lista_operaciones_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/models/cambipoint_registrar_operaciones_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/models/cambipoint_ver_detalle_operacion_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/services/cambipoint_operaciones_service.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

final cambipointOperacionesProvider = StateNotifierProvider<
    CambipointOperacionesNotifier, CambipointOperacionesState>((ref) {
  return CambipointOperacionesNotifier(ref);
});

class CambipointOperacionesNotifier
    extends StateNotifier<CambipointOperacionesState> {
  CambipointOperacionesNotifier(this.ref) : super(CambipointOperacionesState());
  final Ref ref;
  WebSocketChannel? _channel;

  initData() async {
    state = state.copyWith(
      operacionId: () => null,
      estadoFilterSeleccionado: () => null,
      tipoFilterSeleccionado: () => null,
      fechaDesde: () => null,
      fechaHasta: () => null,
      operacionesProcesadas: [],
    );
    await getEstados();
  }

  Future<void> connectWebSocket() async {
    try {
      // Cerrar conexión existente si hay una
      disconnectWebSocket();

      final uri = Uri.parse(
        Environment.urlSocket,
      );

      print('Conectando a WebSocket: $uri');

      _channel = IOWebSocketChannel.connect(
        uri,
        headers: {
          "Sec-WebSocket-Version": "13",
          // "Sec-WebSocket-Key": "JcOet+S8WkCcVIh/GnGemA==",
          "Connection": "Upgrade",
          "Upgrade": "websocket",
          "Authorization": Environment.userAuthorization,
          "Sec-WebSocket-Extensions":
              "permessage-deflate; client_max_window_bits",
          "Host": "apps2.grupocoril.com",
        },
      );
      // Escuchar eventos de conexión
      await _channel?.ready;
      //print('Conexión WebSocket establecida');

      _channel?.sink.add(jsonEncode({
        'baseCurrency': 'USD',
        'quoteCurrency': 'PEN',
        'operationType': state.tipoCambio == TipoCambio.compra ? 'BUY' : 'SELL',
        'baseAmount': state.montoMoneda2,
        'quoteAmount': '0',
      }));

      // Escuchar mensajes entrantes
      _channel?.stream.listen((message) {
        _handleExchangeRateUpdate(message);
      });
    } catch (e) {
      //print('Error al conectar WebSocket: $e');
      // Intentar reconectar después de 5 segundos
      Timer(const Duration(seconds: 5), connectWebSocket);
    }
  }

  void _handleExchangeRateUpdate(dynamic data) {
    // reinicializar el futuro
    try {
      final operacionEnProceso = state.operacionSeleccionada != null;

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

      if ((bidRate ?? 0) != 0 || (askRate ?? 0) != 0) {
        print('Actualizando tasa de cambio: $rateData, del WebSocket');
        state = state.copyWith(
          cambioUtilizadoCompra: bidRate != null
              ? 'S/${bidRate.toStringAsFixed(3)}'
              : state.cambioUtilizadoCompra,
          cambioUtilizadoVenta: askRate != null
              ? 'S/${askRate.toStringAsFixed(3)}'
              : state.cambioUtilizadoVenta,
        );
      }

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
        setMonto1: (value) => state = state.copyWith(montoMoneda1: value),
        setMonto2: (value) => state = state.copyWith(montoMoneda2: value),
        cambioCompraUtilizado: cambioCompraUtilizado,
        cambioVentaUtilizado: cambioVentaUtilizado,
      );

      // Actualizar montos editados
      actualizarMontos(
        isChangingMonto1: state.isChangingMontoMoneda1Editado,
        isChangingMonto2: state.isChangingMontoMoneda2Editado,
        tipoCambio: state.tipoCambioEditado,
        monto1: state.montoMoneda1Editado,
        monto2: state.montoMoneda2Editado,
        setMonto1: (value) =>
            state = state.copyWith(montoMoneda1Editado: value),
        setMonto2: (value) =>
            state = state.copyWith(montoMoneda2Editado: value),
        cambioCompraUtilizado: cambioCompraUtilizado,
        cambioVentaUtilizado: cambioVentaUtilizado,
      );

      if (state.isChangingMontoMoneda2) {
        print(
          'Monto moneda 2: ${state.montoMoneda2}, monto moneda 1: ${state.montoMoneda1}, tipo de cambio: ${state.cambioUtilizadoCompra}, ${state.cambioUtilizadoVenta}',
        );
      }

      if (operacionEnProceso) {
        disconnectWebSocket();
      }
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
    required void Function(String) setMonto1,
    required void Function(String) setMonto2,
    required double cambioCompraUtilizado,
    required double cambioVentaUtilizado,
  }) {
    if (isChangingMonto1) {
      final double monto1Value = double.tryParse(monto1) ?? 0;
      final double rate = tipoCambio == TipoCambio.compra
          ? cambioCompraUtilizado
          : cambioVentaUtilizado;
      if (rate != 0) {
        setMonto2((monto1Value / rate).toStringAsFixed(2));
      }
    }
    if (isChangingMonto2) {
      final double monto2Value = double.tryParse(monto2) ?? 0;
      final double rate = tipoCambio == TipoCambio.compra
          ? cambioCompraUtilizado
          : cambioVentaUtilizado;
      setMonto1((monto2Value * rate).toStringAsFixed(2));
    }
  }

  disconnectWebSocket() {
    print('Desconectando WebSocket');
    _channel?.sink.close();
  }

  toggleFavorite() async {
    ref.read(loaderProvider.notifier).showCambipointLoader();
    await ref.read(cambipointFavoritosProvider.notifier).toggleFavorito(
          state.operacionSeleccionada?.idOperation.toString() ?? '',
          state.operacionSeleccionada?.transactionType == 'COMPRA' ? 'C' : 'V',
          state.operacionSeleccionada?.transactionType == 'COMPRA'
              ? double.parse(state.cambioUtilizadoCompra.replaceAll('S/', ''))
              : double.parse(state.cambioUtilizadoVenta.replaceAll('S/', '')),
          state.operacionSeleccionada?.transactionType == 'COMPRA' ? '2' : '1',
          state.operacionSeleccionada?.transactionType == 'COMPRA'
              ? 'USD'
              : 'PEN',
          state.operacionSeleccionada?.transactionType == 'COMPRA'
              ? double.parse(state.montoMoneda2)
              : double.parse(state.montoMoneda1),
          state.operacionSeleccionada?.transactionType == 'COMPRA' ? '1' : '2',
          state.operacionSeleccionada?.transactionType == 'COMPRA'
              ? 'PEN'
              : 'USD',
          state.operacionSeleccionada?.transactionType == 'COMPRA'
              ? double.parse(state.montoMoneda1)
              : double.parse(state.montoMoneda2),
        );
    await verDetalleOperacion();
    if (state.operacionSeleccionada?.favoriteFlag == '1') {
      ref.read(snackbarProvider.notifier).showSnackbar(
          'Agregaste operación a favoritos con éxito.',
          SnackbarType.cambipoint);
    } else {
      ref.read(snackbarProvider.notifier).showSnackbar(
          'Se ha eliminado de favoritos con éxito.', SnackbarType.cambipoint);
    }
    ref.read(loaderProvider.notifier).dismissCambipointLoader();
  }

  Future<void> addOperacion(
    double exchangeRate,
    String typeOperation,
    String typeDepositCurrency,
    double depositAmount,
    String typeRewardCurrency,
    double rewardAmount,
  ) async {
    ref.read(loaderProvider.notifier).showCambipointLoader();
    await ref.read(bolsappInicioProvider.notifier).buscarPass();
    final String sabCode = ref.read(bolsappInicioProvider).ccli01;

    try {
      final RegistrarOperacionResponse response =
          await CambipointOperacionesService.addOperacion(
        sabCode: sabCode,
        exchangeRate: exchangeRate,
        typeOperation: typeOperation,
        typeDepositCurrency: typeDepositCurrency,
        depositAmount: depositAmount,
        typeRewardCurrency: typeRewardCurrency,
        rewardAmount: rewardAmount,
        userRegistration: Environment.userRegistration,
        environment: 'T',
        channel: 'APP',
        portfolio: 'INT',
        originBankAccountType: "I",
        originBankCode: "0",
        shortNameBankOrigin: "SAB",
        fullNameBankOrigin: "Grupo coril SAB",
        bankAccountNumberOrigin: "0",
        paymentMethodCodeOrigin: "2",
        destinationBankAccountType: "I",
        destinationBankCode: "0",
        shortNameBankDestination: "SAB",
        fullNameBankDestination: "Grupo coril SAB",
        bankAccountNumberDestination: "0",
        paymentMethodCodeDestination: "2",
      );

      if (response.success == false) {
        ref.read(loaderProvider.notifier).dismissCambipointLoader();
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar(response.msg, SnackbarType.info);
        return;
      }

      state = state.copyWith(
        operacionesProcesadas: [],
      );

      await getEstados();
      await getOperaciones();

      for (var i = 0; i < state.operaciones.length; i++) {
        if (state.operaciones[i].idOperation.toString() ==
            response.operationId) {
          ref
              .read(cambipointCambiarProvider.notifier)
              .setOperacion(state.operaciones[i]);
          break;
        }
      }

      routerMobile.go('/cambipoint-cotizacion/exito-operacion');
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(_.message, SnackbarType.info);
    }
    ref.read(loaderProvider.notifier).dismissCambipointLoader();
  }

  Future<void> getOperaciones() async {
    if (state.operacionesProcesadas.isNotEmpty) return;
    ref.read(loaderProvider.notifier).showCambipointLoader();
    await ref.read(bolsappInicioProvider.notifier).buscarPass();
    final String sabCode = ref.read(bolsappInicioProvider).ccli01;
    try {
      final ListaOperacionResponse response =
          await CambipointOperacionesService.getOperaciones(
        sabCode: sabCode,
        typeOperation: state.tipoFilterSeleccionado?.id == '1'
            ? 'C'
            : state.tipoFilterSeleccionado?.id == '2'
                ? 'V'
                : '',
        dateFrom: state.fechaDesde != null
            ? '${state.fechaDesde!.year}-${state.fechaDesde!.month.toString().padLeft(2, '0')}-${state.fechaDesde!.day.toString().padLeft(2, '0')}'
            : '',
        dateTo: state.fechaHasta != null
            ? '${state.fechaHasta!.year}-${state.fechaHasta!.month.toString().padLeft(2, '0')}-${state.fechaHasta!.day.toString().padLeft(2, '0')}'
            : '',
        status: state.estadoFilterSeleccionado != null
            ? '${state.estadoFilterSeleccionado!.internalStatus}'
            : '',
        situation: state.estadoFilterSeleccionado != null
            ? '${state.estadoFilterSeleccionado!.situation}'
            : '',
      );

      state = state.copyWith(
        operaciones: response.operaciones,
        operacionesProcesadas: response.operaciones,
      );
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(_.message, SnackbarType.info);
    }
    ref.read(loaderProvider.notifier).dismissCambipointLoader();
  }

  Future<void> getCuentasCorilOrigen(
    Operacion operacion,
  ) async {
    try {
      final String numDocument = ref.read(loginProvider).numeroDocumento;
      final String typeDocument =
          ref.read(loginProvider).tipoDocumento?.descripcion ?? '';
      final CuentasCorilResponse response =
          await CambipointCambiarService.getCuentasCoril(
        companyDocumentNumber: '',
        personalDocumentNumber: numDocument,
        typeOfDocument: typeDocument == 'D.N.I.' ? '1' : '2',
        typeOfCurrency: operacion.transactionType == 'COMPRA' ? '2' : '1',
        amount: double.parse(operacion.depositAmount),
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

  Future<void> getCuentasCorilDestino(
    Operacion operacion,
  ) async {
    try {
      final String numDocument = ref.read(loginProvider).numeroDocumento;
      final String typeDocument =
          ref.read(loginProvider).tipoDocumento?.descripcion ?? '';
      final CuentasCorilResponse response =
          await CambipointCambiarService.getCuentasCoril(
        companyDocumentNumber: '',
        personalDocumentNumber: numDocument,
        typeOfDocument: typeDocument == 'D.N.I.' ? '1' : '2',
        typeOfCurrency: operacion.transactionType == 'VENTA' ? '2' : '1',
        amount: double.parse(operacion.remunerationAmount),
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

  Future<void> verDetalleOperacion() async {
    ref.read(loaderProvider.notifier).showCambipointLoader();
    await ref.read(bolsappInicioProvider.notifier).buscarPass();
    final String sabCode = ref.read(bolsappInicioProvider).ccli01;

    try {
      final VerDetalleOperacionResponse response =
          await CambipointOperacionesService.detalleOperacion(
        sabCode: sabCode,
        operacionId: state.operacionId ?? '',
      );

      await getCuentasCorilOrigen(response.operaciones.first);
      await getCuentasCorilDestino(response.operaciones.first);

      // obten la cuenta de origen que tenga el mismo id que la cuenta deposito del response
      for (var i = 0; i < state.cuentasCorilOrigen.length; i++) {
        if (state.cuentasCorilOrigen[i].codigoSab ==
            response.operaciones.first.sabCode) {
          state = state.copyWith(
            cuentaCorilOrigenSeleccionada: () => state.cuentasCorilOrigen[i],
          );
          break;
        }
      }
      // y la cuenta de destino que tenga el mismo id que la cuenta retribucion del response
      for (var i = 0; i < state.cuentasCorilDestino.length; i++) {
        if (state.cuentasCorilDestino[i].codigoSab ==
            response.operaciones.first.sabCode) {
          state = state.copyWith(
            cuentaCorilDestinoSeleccionada: () => state.cuentasCorilDestino[i],
          );
          break;
        }
      }

      state = state.copyWith(
        operacionSeleccionada: response.operaciones.first,
        montoMoneda1: response.operaciones.first.depositCurrency == 'PEN'
            ? response.operaciones.first.depositAmount
            : response.operaciones.first.remunerationAmount,
        montoMoneda1Editado: response.operaciones.first.depositCurrency == 'PEN'
            ? response.operaciones.first.depositAmount
            : response.operaciones.first.remunerationAmount,
        montoMoneda2: response.operaciones.first.remunerationCurrency == 'USD'
            ? response.operaciones.first.remunerationAmount
            : response.operaciones.first.depositAmount,
        montoMoneda2Editado:
            response.operaciones.first.remunerationCurrency == 'USD'
                ? response.operaciones.first.remunerationAmount
                : response.operaciones.first.depositAmount,
        tipoCambio: response.operaciones.first.transactionType == 'COMPRA'
            ? TipoCambio.compra
            : TipoCambio.venta,
        tipoCambioEditado:
            response.operaciones.first.transactionType == 'COMPRA'
                ? TipoCambio.compra
                : TipoCambio.venta,
      );
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(_.message, SnackbarType.info);
    }
    ref.read(loaderProvider.notifier).dismissCambipointLoader();
  }

  Future<void> getEstados() async {
    if (state.filtrosEstado.isNotEmpty) return;
    ref.read(loaderProvider.notifier).showCambipointLoader();
    try {
      final List<Estado> response =
          await CambipointOperacionesService.getEstatusOperacion();
      state = state.copyWith(
        filtrosEstado: response,
      );
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(_.message, SnackbarType.info);
    }
    ref.read(loaderProvider.notifier).dismissCambipointLoader();
  }

  Estado getEstado(String transactionStatus) {
    final Estado estado = state.filtrosEstado.firstWhere(
      (element) => element.nombre == transactionStatus,
    );
    //print('Estado: ${estado.nombre}');
    return estado;
  }

  setOperacionId(String? operacionId) {
    state = state.copyWith(operacionId: () => operacionId);
  }

  setFecha(DateTime fecha) {
    state = state.copyWith(fecha: fecha);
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

    if (_channel == null || _channel!.closeCode != null) {
      // print('El canal no está conectado, reconectando...');
      await connectWebSocket();
    }

    try {
      // Enviar solicitud de actualización
      _channel?.sink.add(jsonEncode({
        'baseCurrency': 'USD',
        'quoteCurrency': 'PEN',
        'operationType': state.tipoCambio == TipoCambio.compra
            ? 'BUY'
            : 'SELL',
        'baseAmount': '0',
        'quoteAmount': state.montoMoneda1,
      }));
    } catch (e) {
      await connectWebSocket();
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

    if (_channel == null || _channel!.closeCode != null) {
      await connectWebSocket();
    }

    try {
      // Enviar solicitud de actualización
      _channel?.sink.add(jsonEncode({
        'baseCurrency': 'USD',
        'quoteCurrency': 'PEN',
        'operationType': state.tipoCambio == TipoCambio.compra
            ? 'BUY'
            : 'SELL',
        'baseAmount': montoMoneda2,
        'quoteAmount': '0',
      }));
    } catch (e) {
      // Reconectar si hay error
      await connectWebSocket();
      // Volver a intentar
      await setMontoMoneda2(montoMoneda2);
    }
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

    if (_channel == null || _channel!.closeCode != null) {
      // print('El canal no está conectado, reconectando...');
      await connectWebSocket();
    }

    try {
      // Enviar solicitud de actualización
      _channel?.sink.add(jsonEncode({
        'baseCurrency': 'USD',
        'quoteCurrency': 'PEN',
        'operationType': state.tipoCambioEditado == TipoCambio.compra
            ? 'BUY'
            : 'SELL',
        'baseAmount': '0',
        'quoteAmount': state.montoMoneda1Editado,
      }));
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

    if (_channel == null || _channel!.closeCode != null) {
      // print('El canal no está conectado, reconectando...');
      await connectWebSocket();
    }

    try {
      // Enviar solicitud de actualización
      _channel?.sink.add(jsonEncode({
        'baseCurrency': 'USD',
        'quoteCurrency': 'PEN',
        'operationType': state.tipoCambioEditado == TipoCambio.compra
            ? 'BUY'
            : 'SELL',
        'baseAmount': state.montoMoneda2Editado,
        'quoteAmount': '0',
      }));
    } catch (e) {
      // Reconectar si hay error
      await connectWebSocket();
      // Volver a intentar
      await setMontoMoneda2Editado(montoMoneda2Editado);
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

  updateCambioUtilizado() async {
    if (state.tipoCambio == TipoCambio.venta) {
      await setMontoMoneda1(state.montoMoneda1);
    } else {
      await setMontoMoneda2(state.montoMoneda2);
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
    state = state.copyWith(tipoCambio: state.tipoCambioEditado);
    if (state.tipoCambio == TipoCambio.venta) {
      setMontoMoneda1(state.montoMoneda1);
    } else {
      setMontoMoneda2(state.montoMoneda2);
    }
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

  void selectEstadoFilter(Estado estado) {
    state = state.copyWith(
      estadoFilterSeleccionado: () => estado,
      operacionesProcesadas: [],
    );
  }

  void selectTipoFilter(Tipo tipo) {
    state = state.copyWith(
      tipoFilterSeleccionado: () => tipo,
      operacionesProcesadas: [],
    );
  }

  void clearEstadoFilter() {
    state = state.copyWith(
      estadoFilterSeleccionado: () => null,
      operacionesProcesadas: [],
    );
  }

  void clearTipoFilter() {
    state = state.copyWith(
      tipoFilterSeleccionado: () => null,
      operacionesProcesadas: [],
    );
  }

  void setFechaDesde(DateTime? fechaDesde) {
    state = state.copyWith(
      fechaDesde: () => fechaDesde,
      fechaDesdeString: fechaDesde != null
          ? '${fechaDesde.toString().substring(8, 10)}/${fechaDesde.toString().substring(5, 7)}/${fechaDesde.toString().substring(2, 4)}'
          : '',
      operacionesProcesadas: [],
    );
  }

  void setFechaHasta(DateTime? fechaHasta) {
    state = state.copyWith(
      fechaHasta: () => fechaHasta,
      fechaHastaString: fechaHasta != null
          ? '${fechaHasta.toString().substring(8, 10)}/${fechaHasta.toString().substring(5, 7)}/${fechaHasta.toString().substring(2, 4)}'
          : '',
      operacionesProcesadas: [],
    );
  }

  void clearFechaDesde() {
    state = state.copyWith(
      fechaDesde: () => null,
      fechaDesdeString: '',
      operacionesProcesadas: [],
    );
  }

  void clearFechaHasta() {
    state = state.copyWith(
      fechaHasta: () => null,
      fechaHastaString: '',
      operacionesProcesadas: [],
    );
  }

  void clearFechaFilter() {
    state = state.copyWith(
      fechaDesde: () => null,
      fechaHasta: () => null,
      fechaDesdeString: '',
      fechaHastaString: '',
    );
  }
}

class CambipointOperacionesState {
  final List<Operacion> operaciones;
  final List<Operacion> operacionesProcesadas;
  final String? operacionId;
  final Operacion? operacionSeleccionada;
  final DateTime? fecha;
  final String montoMoneda1;
  final String montoMoneda2;
  final String montoMoneda2Editado;
  final String montoMoneda1Editado;
  final bool isChangingMontoMoneda1;
  final bool isChangingMontoMoneda1Editado;
  final bool isChangingMontoMoneda2;
  final bool isChangingMontoMoneda2Editado;
  final String ahorroPromedio;
  final TipoCambio tipoCambio;
  final TipoCambio tipoCambioEditado;
  final Estado? estado;
  final Estado? estadoFilterSeleccionado;
  final Tipo? tipoFilterSeleccionado;
  final List<CuentaCoril> cuentasCorilOrigen;
  final CuentaCoril? cuentaCorilOrigenSeleccionada;
  final List<CuentaCoril> cuentasCorilDestino;
  final CuentaCoril? cuentaCorilDestinoSeleccionada;
  final CuentaBancaria? cuentaBancariaOrigenSeleccionada;
  final CuentaBancaria? cuentaBancariaDestinoSeleccionada;
  final String cambioUtilizadoCompra;
  final String cambioUtilizadoVenta;
  final Uint8List? comprobante;
  final String comprobanteName;
  final DateTime? fechaDesde;
  final DateTime? fechaHasta;
  final String fechaDesdeString;
  final String fechaHastaString;
  final List<Estado> filtrosEstado;

  CambipointOperacionesState({
    this.operaciones = const [],
    this.operacionesProcesadas = const [],
    this.operacionId,
    this.operacionSeleccionada,
    this.fecha,
    this.montoMoneda1 = '0',
    this.montoMoneda1Editado = '0',
    this.montoMoneda2 = '0',
    this.montoMoneda2Editado = '0',
    this.isChangingMontoMoneda1 = false,
    this.isChangingMontoMoneda1Editado = false,
    this.isChangingMontoMoneda2 = false,
    this.isChangingMontoMoneda2Editado = false,
    this.ahorroPromedio = '',
    this.tipoCambio = TipoCambio.compra,
    this.tipoCambioEditado = TipoCambio.compra,
    this.estado,
    this.estadoFilterSeleccionado,
    this.tipoFilterSeleccionado,
    this.cuentasCorilOrigen = const [],
    this.cuentaCorilOrigenSeleccionada,
    this.cuentasCorilDestino = const [],
    this.cuentaCorilDestinoSeleccionada,
    this.cuentaBancariaOrigenSeleccionada,
    this.cuentaBancariaDestinoSeleccionada,
    this.cambioUtilizadoCompra = '',
    this.cambioUtilizadoVenta = '',
    this.comprobante,
    this.comprobanteName = '',
    this.fechaDesde,
    this.fechaHasta,
    this.fechaDesdeString = '',
    this.fechaHastaString = '',
    this.filtrosEstado = const [],
  });

  List<Tipo> get filtrosTipo {
    return [
      Tipo(
        id: '1',
        nombre: 'COMPRA',
      ),
      Tipo(
        id: '2',
        nombre: 'VENTA',
      ),
    ];
  }

  CambipointOperacionesState copyWith({
    List<Operacion>? operaciones,
    List<Operacion>? operacionesProcesadas,
    ValueGetter<String?>? operacionId,
    Operacion? operacionSeleccionada,
    DateTime? fecha,
    String? montoMoneda1,
    String? montoMoneda1Editado,
    String? montoMoneda2,
    String? montoMoneda2Editado,
    bool? isChangingMontoMoneda1,
    bool? isChangingMontoMoneda1Editado,
    bool? isChangingMontoMoneda2,
    bool? isChangingMontoMoneda2Editado,
    String? ahorroPromedio,
    TipoCambio? tipoCambio,
    TipoCambio? tipoCambioEditado,
    Estado? estado,
    ValueGetter<Estado?>? estadoFilterSeleccionado,
    ValueGetter<Tipo?>? tipoFilterSeleccionado,
    String? comprobanteName,
    List<CuentaCoril>? cuentasCorilOrigen,
    ValueGetter<CuentaCoril?>? cuentaCorilOrigenSeleccionada,
    List<CuentaCoril>? cuentasCorilDestino,
    ValueGetter<CuentaCoril?>? cuentaCorilDestinoSeleccionada,
    ValueGetter<CuentaBancaria?>? cuentaBancariaOrigenSeleccionada,
    ValueGetter<CuentaBancaria?>? cuentaBancariaDestinoSeleccionada,
    String? cambioUtilizadoCompra,
    String? cambioUtilizadoVenta,
    ValueGetter<Uint8List?>? comprobante,
    ValueGetter<DateTime?>? fechaDesde,
    ValueGetter<DateTime?>? fechaHasta,
    String? fechaDesdeString,
    String? fechaHastaString,
    List<Estado>? filtrosEstado,
  }) {
    return CambipointOperacionesState(
      operaciones: operaciones ?? this.operaciones,
      operacionesProcesadas:
          operacionesProcesadas ?? this.operacionesProcesadas,
      operacionId: operacionId != null ? operacionId() : this.operacionId,
      operacionSeleccionada:
          operacionSeleccionada ?? this.operacionSeleccionada,
      fecha: fecha ?? this.fecha,
      montoMoneda1: montoMoneda1 ?? this.montoMoneda1,
      montoMoneda2Editado: montoMoneda2Editado ?? this.montoMoneda2Editado,
      montoMoneda2: montoMoneda2 ?? this.montoMoneda2,
      montoMoneda1Editado: montoMoneda1Editado ?? this.montoMoneda1Editado,
      isChangingMontoMoneda1:
          isChangingMontoMoneda1 ?? this.isChangingMontoMoneda1,
      isChangingMontoMoneda1Editado:
          isChangingMontoMoneda1Editado ?? this.isChangingMontoMoneda1Editado,
      isChangingMontoMoneda2:
          isChangingMontoMoneda2 ?? this.isChangingMontoMoneda2,
      isChangingMontoMoneda2Editado:
          isChangingMontoMoneda2Editado ?? this.isChangingMontoMoneda2Editado,
      ahorroPromedio: ahorroPromedio ?? this.ahorroPromedio,
      tipoCambio: tipoCambio ?? this.tipoCambio,
      tipoCambioEditado: tipoCambioEditado ?? this.tipoCambioEditado,
      estado: estado ?? this.estado,
      estadoFilterSeleccionado: estadoFilterSeleccionado != null
          ? estadoFilterSeleccionado()
          : this.estadoFilterSeleccionado,
      tipoFilterSeleccionado: tipoFilterSeleccionado != null
          ? tipoFilterSeleccionado()
          : this.tipoFilterSeleccionado,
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
      cambioUtilizadoCompra:
          cambioUtilizadoCompra ?? this.cambioUtilizadoCompra,
      cambioUtilizadoVenta: cambioUtilizadoVenta ?? this.cambioUtilizadoVenta,
      comprobanteName: comprobanteName ?? this.comprobanteName,
      fechaDesde: fechaDesde != null ? fechaDesde() : this.fechaDesde,
      fechaHasta: fechaHasta != null ? fechaHasta() : this.fechaHasta,
      fechaDesdeString: fechaDesdeString ?? this.fechaDesdeString,
      fechaHastaString: fechaHastaString ?? this.fechaHastaString,
      filtrosEstado: filtrosEstado ?? this.filtrosEstado,
    );
  }
}

class Estado {
  final String id;
  final String nombre;
  final String? internalStatus;
  final String? situation;
  final Color colorLightMode;
  final Color colorDarkMode;

  Estado({
    required this.id,
    required this.nombre,
    this.internalStatus,
    this.situation,
    required this.colorLightMode,
    required this.colorDarkMode,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Estado && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class Tipo {
  final String id;
  final String nombre;

  Tipo({
    required this.id,
    required this.nombre,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Tipo && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
