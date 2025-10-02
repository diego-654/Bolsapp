import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/models/crear_orden_response.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/models/tipos_vigencia_response.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/models/valor_negociacion_response.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/services/valor_negociacion_service.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/shared/models/dias_feriados_response.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/shared/models/negociacion_precio_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/moneda_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/shared/services/negociacion_service.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/models/tipo_ordenes_response.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/services/situacion_ordenes_service.dart';
import 'package:flutter/material.dart';

final ordnInmeProvider =
    StateNotifierProvider<OrdnInmeNotifier, OrdnInmeState>((ref) {
  return OrdnInmeNotifier(ref);
});

class OrdnInmeNotifier extends StateNotifier<OrdnInmeState> {
  OrdnInmeNotifier(this.ref) : super(OrdnInmeState());
  final Ref ref;

  initData() {
    state = state.copyWith(
      valorBuscado: '',
      filtroBuscador: 'Todos',
      valoresNegociacion: [],
    );
  }

  initDataIngresoOrden() {
    state = state.copyWith(
        negociacionPrecio: () => null,
        cantidadOrden: '',
        precioOrden: '',
        enCartera: '',
        fechaVencimiento: () => null,
        tipoVigencia: () => null,
        tiposOrdenes: [],
        tiposVigencia: [],
        diasFeriados: []);
  }

  Timer? _debounceTimer;

  changeValorBuscado(String valorBuscado) async {
    state = state.copyWith(
      valorBuscado: valorBuscado,
    );

    final valor = state.valorBuscado;

    if (_debounceTimer?.isActive ?? false) _debounceTimer?.cancel();
    _debounceTimer = Timer(
      const Duration(milliseconds: 1000),
      () {
        if (valor != state.valorBuscado) return;

        obtenerNegociacionValores();
      },
    );
  }

  changeFiltroBuscador(String filtroBuscador) {
    state = state.copyWith(filtroBuscador: filtroBuscador);
  }

  changeTipoAccion(TipoAccion tipoAccion) {
    state = state.copyWith(tipoAccion: tipoAccion);
  }

  changeEnCartera(String enCartera) {
    state = state.copyWith(enCartera: enCartera);
  }

  obtenerNegociacionValores() async {
    final valor = state.valorBuscado;

    try {
      final ValoresNegociacionResponse response =
          await ValorNegociacionService.getValorNegociacion(
        nombreValor: state.valorBuscado,
        // Desde ahora se mostraran todas las monedas
        // tipoMoneda: tipoMoneda == TipoMoneda.pen ? 'SOL' : 'USD',
        tipoMoneda: '',
      );

      if (valor == state.valorBuscado) {
        if (response.data.isEmpty) {
          ref
              .read(snackbarProvider.notifier)
              .showSnackbar("No hay valores disponibles", SnackbarType.info);
        } else {
          state =
              state.copyWith(valoresNegociacion: response.data, currentPage: 1);
        }
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
  }

  getTipoOrden(TipoInstrumento tipoOrden) async {
    state = state.copyWith(
      tipoOrden: () => tipoOrden,
    );
  }

  changeTipoVigencia(TipoVigencia tipoVigencia) async {
    state = state.copyWith(
      tipoVigencia: () => tipoVigencia,
    );
  }

  changeCantidadOrden(String cantidadOrden) async {
    state = state.copyWith(
      cantidadOrden: cantidadOrden,
    );
  }

  changePrecioOrden(String precioOrden) async {
    state = state.copyWith(
      precioOrden: precioOrden,
    );
  }

  changeFechaVencimiento(DateTime fechaVencimiento) async {
    state = state.copyWith(
      fechaVencimiento: () => fechaVencimiento,
    );
  }

  changeValorNegociacion(ValorNegociacion valorNegociacion) {
    state = state.copyWith(
      valorNegociacion: () => valorNegociacion,
    );
  }

  changeNegociacionPrecio(NegociacionPrecio negociacionPrecio) async {
    state = state.copyWith(
      negociacionPrecio: () => negociacionPrecio,
    );
  }

  getTiposInstrumento() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final TiposInstrumentoResponse response =
          await SituacionOrdenesService.getTiposInstrumento();

      state = state.copyWith(
        tiposOrdenes: response.data,
      );
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  crearOrden() async {
    ref.read(loaderProvider.notifier).showLoader();
    TipoMoneda tipoMoneda = ref.read(monedaProvider).tipoMoneda;
    final Portafolio? portafolio = ref.read(portafolioProvider).portafolio;

    try {
      //cambio codCliente por CodSab
      final CrearOrdenResponse response =
          await ValorNegociacionService.crearOrden(
        tipoOrden: state.tipoAccion == TipoAccion.comprar ? 'compra' : 'venta',
        cantidad: int.parse(state.cantidadOrden ?? '0'),
        codigoCliente: int.parse(portafolio?.codigoSab.toString() ?? '0'),
        plazoVigencia: state.tipoVigencia?.codigo == 'DAY'
            ? 1
            : state.fechaVencimiento?.difference(DateTime.now()).inDays ?? 1,
        titulo: state.valorNegociacion?.titulo ?? '',
        tipoMercadoID: state.valorNegociacion?.tipoMercado ?? '',
        tipoPrecio: state.negociacionPrecio?.valor == 'Precio Fijo'
            ? 'fijo'
            : state.negociacionPrecio?.valor == 'Precio Mercado'
                ? 'mercado'
                : '',
        fechaRegistro: DateFormat('yyyy-MM-dd')
            .format(DateTime.now().toUtc().add(const Duration(hours: -5))),
        observaciones: "",
        horaRegistro: DateFormat('HH:mm:ss')
            .format(DateTime.now().toUtc().add(const Duration(hours: -5))),
        usuarioRegistro: "",
        precio: double.parse(state.precioOrden ?? '0'),
        // TODO: corregir es el tipo de moneda del valor
        tipoOperacion: tipoMoneda == TipoMoneda.pen ? 'SOL' : 'USD',
      );
      if (response.status == true) {
        AppRouter.push('/ord-no-inme/orden-exito');
      } else {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('No se pudo registrar la orden', SnackbarType.info);
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  getTiposVigencia() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final TiposVigenciaResponse response =
          await ValorNegociacionService.getTiposVigencia();

      state = state.copyWith(
        tiposVigencia: response.data,
      );
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  getNegociacionPrecios() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final NegociacionPreciosResponse response =
          await NegociacionesService.getNegociacionPrecios();

      state = state.copyWith(
        negociacionPrecios: response.data,
      );
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  getDiasFeriados() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final DiasFeriadosResponse response =
          await NegociacionesService.getDiasFeriados();

      if (response.success) {
        for (var item in response.data) {
          DateTime fecha = item.fecha;
          state = state.copyWith(
            diasFeriados: [...state.diasFeriados, fecha],
          );
        }
      } else {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Error', SnackbarType.info);
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  changeCurrentPage(int currentPage) {
    state = state.copyWith(currentPage: currentPage);
  }
}

enum TipoAccion { comprar, vender }

class OrdnInmeState {
  final String valorBuscado;
  final String filtroBuscador;
  final String? cantidadOrden;
  final String? precioOrden;
  final String enCartera;
  final List<ValorNegociacion> valoresNegociacion;
  final List<TipoInstrumento> tiposOrdenes;
  final List<TipoVigencia> tiposVigencia;
  final TipoInstrumento? tipoOrden;
  final TipoVigencia? tipoVigencia;
  final TipoAccion? tipoAccion;
  final List<NegociacionPrecio> negociacionPrecios;
  final NegociacionPrecio? negociacionPrecio;
  final DateTime? fechaVencimiento;
  final ValorNegociacion? valorNegociacion;
  final List<DateTime> diasFeriados;
  final int currentPage;

  OrdnInmeState({
    this.valorBuscado = '',
    this.filtroBuscador = '',
    this.precioOrden = '',
    this.valoresNegociacion = const [],
    this.tiposOrdenes = const [],
    this.tiposVigencia = const [],
    this.tipoOrden,
    this.cantidadOrden = '',
    this.tipoVigencia,
    this.tipoAccion,
    this.negociacionPrecios = const [],
    this.negociacionPrecio,
    this.fechaVencimiento,
    this.enCartera = '',
    this.valorNegociacion,
    this.diasFeriados = const [],
    this.currentPage = 1,
  });

  OrdnInmeState copyWith({
    String? valorBuscado,
    String? filtroBuscador,
    String? cantidadOrden,
    String? precioOrden,
    List<ValorNegociacion>? valoresNegociacion,
    List<TipoVigencia>? tiposVigencia,
    List<TipoInstrumento>? tiposOrdenes,
    ValueGetter<TipoInstrumento?>? tipoOrden,
    ValueGetter<TipoVigencia?>? tipoVigencia,
    TipoAccion? tipoAccion,
    List<NegociacionPrecio>? negociacionPrecios,
    ValueGetter<NegociacionPrecio?>? negociacionPrecio,
    ValueGetter<DateTime?>? fechaVencimiento,
    ValueGetter<ValorNegociacion?>? valorNegociacion,
    String? enCartera,
    List<DateTime>? diasFeriados,
    int? currentPage,
  }) =>
      OrdnInmeState(
          valorBuscado: valorBuscado ?? this.valorBuscado,
          filtroBuscador: filtroBuscador ?? this.filtroBuscador,
          valoresNegociacion: valoresNegociacion ?? this.valoresNegociacion,
          tiposOrdenes: tiposOrdenes ?? this.tiposOrdenes,
          precioOrden: precioOrden ?? this.precioOrden,
          enCartera: enCartera ?? this.enCartera,
          tiposVigencia: tiposVigencia ?? this.tiposVigencia,
          cantidadOrden: cantidadOrden ?? this.cantidadOrden,
          tipoOrden: tipoOrden != null ? tipoOrden() : this.tipoOrden,
          tipoVigencia:
              tipoVigencia != null ? tipoVigencia() : this.tipoVigencia,
          tipoAccion: tipoAccion ?? this.tipoAccion,
          negociacionPrecios: negociacionPrecios ?? this.negociacionPrecios,
          fechaVencimiento: fechaVencimiento != null
              ? fechaVencimiento()
              : this.fechaVencimiento,
          valorNegociacion: valorNegociacion != null
              ? valorNegociacion()
              : this.valorNegociacion,
          negociacionPrecio: negociacionPrecio != null
              ? negociacionPrecio()
              : this.negociacionPrecio,
          diasFeriados: diasFeriados ?? this.diasFeriados,
          currentPage: currentPage ?? this.currentPage);
}
