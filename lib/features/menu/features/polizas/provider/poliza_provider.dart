import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/models/poliza_response.dart';
import 'package:sab_bolsapp/features/menu/features/polizas/services/polizas_services.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/shared/models/encabezado.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/models/tipo_mercado_response.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/shared/services/negociacion_service.dart';

enum EnumFiltroPoliza {
  todos,
  numeroPoliza,
  fechaRegistro,
  tipoOperacion,
  tipoMercado,
}

enum EnumEncabezadoPoliza {
  fecha,
  numeroPoliza,
  tipoOperacion,
  valor,
  moneda,
  montoOperacion,
}

final polizasProvider =
    StateNotifierProvider<PolizasNotifier, PolizasState>((ref) {
  return PolizasNotifier(ref);
});

class PolizasNotifier extends StateNotifier<PolizasState> {
  PolizasNotifier(this.ref) : super(PolizasState());

  final Ref ref;

  initData() {
    state = state.copyWith(
      polizas: [],
      numeroPoliza: '',
      tipoOperacion: EnumTipoOperacion.todos,
      tipoMercado: EnumTipoMercado.todos,
      fechaRegistroDesde: () => null,
      fechaRegistroHasta: () => null,
      codigoTipoOperacion: '',
      diasFeriados: [],
      tiposMercadosService: [],
      tipoMercadoService: () => null,
    );
  }

  changeFiltroPoliza(EnumFiltroPoliza filtroPoliza) async {
    initData();
    state = state.copyWith(
      filtroPoliza: filtroPoliza,
    );

    if (state.filtroPoliza == EnumFiltroPoliza.todos) {
      getPolizas();
    }
    if (state.filtroPoliza == EnumFiltroPoliza.numeroPoliza) {
      getPolizas();
    }
    if (state.filtroPoliza == EnumFiltroPoliza.fechaRegistro) {}
    if (state.filtroPoliza == EnumFiltroPoliza.tipoOperacion) {
      changeTipoOperacion(EnumTipoOperacion.todos);
    }
    if (state.filtroPoliza == EnumFiltroPoliza.tipoMercado) {
      // changeTipoMercado(EnumTipoMercado.extranjero);
    }
  }

  changeNumeroPoliza(String numeroPoliza) async {
    state = state.copyWith(
      numeroPoliza: numeroPoliza,
    );
    if (numeroPoliza.length == 6) {
      await getPolizas();
    }
  }

  changeFechaRegistroDesde(DateTime? fechaRegistroDesde) {
    state = state.copyWith(
      fechaRegistroDesde: () => fechaRegistroDesde,
    );
  }

  changeFiltroFecha(DateTime? fechaDesde, DateTime? fechaHasta) {
    initData();
    state = state.copyWith(
      fechaRegistroDesde: () => fechaDesde,
      fechaRegistroHasta: () => fechaHasta,
    );
    getPolizas();
  }

  changeFechaRegistroHasta(DateTime? fechaRegistroHasta) {
    state = state.copyWith(
      fechaRegistroHasta: () => fechaRegistroHasta,
    );
  }

  changeTipoOperacion(EnumTipoOperacion tipoOperacion) {
    initData();

    state = state.copyWith(
      tipoOperacion: tipoOperacion,
    );
    getPolizas();
  }

  changeTipoMercado(EnumTipoMercado tipoMercado) {
    initData();
    state = state.copyWith(
      tipoMercado: tipoMercado,
    );
    getPolizas();
  }

  changeCodigoTipoOperacion(String codigoTipoOperacion) {
    state = state.copyWith(
      codigoTipoOperacion: codigoTipoOperacion,
    );
  }

  getPolizas() async {
    state = state.copyWith(polizas: []);
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final Portafolio? portafolio = ref.read(portafolioProvider).portafolio;

      //cambio codCliente por CodSab
      final PolizasResponse response = await PolizasService.getPolizas(
        codigoCliente: portafolio?.codigoSab.toString() ?? '',
        numeroPoliza: state.numeroPoliza,
        fechaRegistroDesde: state.fechaDesdeQuery,
        fechaRegistroHasta: state.fechaHastaQuery,
        operacion: state.nombreTipoOperacion,
        tipOperacion: state.tipoMercadoService?.descripcion ?? '',
      );

      if (response.success) {
        state = state.copyWith(
          polizas: response.data,
        );
      } else {
        if (response.data != null &&
            response.data!.isEmpty &&
            response.msg != null) {
          ref
              .read(snackbarProvider.notifier)
              .showSnackbar(response.msg!, SnackbarType.info);
        }
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  getTipoMercado() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final TipoMercadoResponse response =
          await NegociacionesService.getTiposMercado();

      state = state.copyWith(
        tiposMercadosService: response.data,
      );
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  descargarPoliza({required String numeroPoliza}) async {
    ref.read(loaderProvider.notifier).showLoader();
    changeDescargaExito(false);
    try {
      final Portafolio? portafolio = ref.read(portafolioProvider).portafolio;

      await PolizasService.descargarPoliza(
        codCliente: portafolio?.codigoSab.toString() ?? '',
        numeroPoliza: numeroPoliza,
      );
      changeDescargaExito(true);
      ref.read(snackbarProvider.notifier).showSnackbar(
          'Póliza descargada en PDF con éxito', SnackbarType.successWeb);
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
      changeDescargaExito(false);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  changeDescargaExito(bool descargaExito) {
    state = state.copyWith(
      descargaExito: descargaExito,
    );
  }

  changeFiltroEncabezado(Encabezado<EnumEncabezadoPoliza>? filtroEncabezado) {
    state = state.copyWith(
      filtroEncabezado: () => filtroEncabezado,
    );
  }

  changeTipoMercadoService(TipoMercadoService tipoMercadoService) {
    state = state.copyWith(
      tipoMercadoService: () => tipoMercadoService,
    );
  }
}

class TipoMercado {
  final EnumTipoMercado enumTipoMercado;
  final String nombreTipoMercado;

  TipoMercado({
    required this.enumTipoMercado,
    required this.nombreTipoMercado,
  });
}

class PolizasState {
  final List<Poliza> polizas;
  final String numeroPoliza;
  final EnumTipoMercado tipoMercado;
  final EnumTipoOperacion tipoOperacion;
  final DateTime? fechaRegistroDesde;
  final DateTime? fechaRegistroHasta;
  final EnumFiltroPoliza filtroPoliza;
  final List<DateTime> diasFeriados;
  final String codigoTipoOperacion;
  final List<TipoMercadoService> tiposMercadosService;
  final TipoMercadoService? tipoMercadoService;
  final bool descargaExito;
  final Encabezado<EnumEncabezadoPoliza>? filtroEncabezado;

  final List<FiltroPoliza> filtrosPoliza = [
    FiltroPoliza(
      nombreFiltroPoliza: 'Todos',
      enumFiltroPoliza: EnumFiltroPoliza.todos,
    ),
    FiltroPoliza(
      nombreFiltroPoliza: 'Nro. de Póliza',
      enumFiltroPoliza: EnumFiltroPoliza.numeroPoliza,
    ),
    FiltroPoliza(
      nombreFiltroPoliza: 'Fecha de registro',
      enumFiltroPoliza: EnumFiltroPoliza.fechaRegistro,
    ),
    FiltroPoliza(
      nombreFiltroPoliza: 'Tipo de operación',
      enumFiltroPoliza: EnumFiltroPoliza.tipoOperacion,
    ),
    FiltroPoliza(
      nombreFiltroPoliza: 'Tipo de mercado',
      enumFiltroPoliza: EnumFiltroPoliza.tipoMercado,
    ),
  ];

  List<Encabezado<EnumEncabezadoPoliza>> encabezados = [
    Encabezado<EnumEncabezadoPoliza>(
      label: 'Fecha',
      flex: 100,
      enumEncabezado: EnumEncabezadoPoliza.fecha,
    ),
    Encabezado<EnumEncabezadoPoliza>(
      label: 'Nro. Póliza',
      flex: 100,
      enumEncabezado: EnumEncabezadoPoliza.numeroPoliza,
    ),
    Encabezado<EnumEncabezadoPoliza>(
      label: 'Tipo de operación',
      flex: 100,
      enumEncabezado: EnumEncabezadoPoliza.tipoOperacion,
    ),
    Encabezado<EnumEncabezadoPoliza>(
      label: 'Valor',
      flex: 100,
      enumEncabezado: EnumEncabezadoPoliza.valor,
    ),
    Encabezado<EnumEncabezadoPoliza>(
      label: 'Moneda',
      flex: 100,
      enumEncabezado: EnumEncabezadoPoliza.moneda,
    ),
    Encabezado<EnumEncabezadoPoliza>(
      label: 'Monto de operación',
      flex: 100,
      enumEncabezado: EnumEncabezadoPoliza.montoOperacion,
    ),
  ];

  PolizasState({
    this.polizas = const [],
    this.numeroPoliza = '',
    this.tipoMercado = EnumTipoMercado.extranjero,
    this.tipoOperacion = EnumTipoOperacion.todos,
    this.fechaRegistroDesde,
    this.fechaRegistroHasta,
    this.filtroPoliza = EnumFiltroPoliza.todos,
    this.diasFeriados = const [],
    this.codigoTipoOperacion = '',
    this.tiposMercadosService = const [],
    this.tipoMercadoService,
    this.descargaExito = false,
    this.filtroEncabezado,
  });

  String get nombreTipoOperacion {
    if (tipoOperacion == EnumTipoOperacion.todos) {
      return '';
    }
    if (tipoOperacion == EnumTipoOperacion.compra) {
      return 'compra';
    }
    if (tipoOperacion == EnumTipoOperacion.venta) {
      return 'venta';
    }

    return '';
  }

  String get nombreTipoMercado {
    if (tipoMercado == EnumTipoMercado.todos) {
      return '';
    }
    if (tipoMercado == EnumTipoMercado.nacional) {
      return 'nacional';
    }
    if (tipoMercado == EnumTipoMercado.extranjero) {
      return 'extranjero';
    }

    return '';
  }

  String get fechaDesdeQuery {
    if (fechaRegistroDesde != null) {
      return DateFormat('yyyy-MM-dd').format(fechaRegistroDesde!);
    }

    return '';
  }

  String get fechaHastaQuery {
    if (fechaRegistroHasta != null) {
      return DateFormat('yyyy-MM-dd').format(fechaRegistroHasta!);
    }

    return '';
  }

  PolizasState copyWith({
    List<Poliza>? polizas,
    String? numeroPoliza,
    EnumTipoOperacion? tipoOperacion,
    EnumTipoMercado? tipoMercado,
    ValueGetter<DateTime?>? fechaRegistroDesde,
    ValueGetter<DateTime?>? fechaRegistroHasta,
    EnumFiltroPoliza? filtroPoliza,
    List<DateTime>? diasFeriados,
    String? codigoTipoOperacion,
    List<TipoMercadoService>? tiposMercadosService,
    ValueGetter<TipoMercadoService?>? tipoMercadoService,
    bool? descargaExito,
    ValueGetter<Encabezado<EnumEncabezadoPoliza>?>? filtroEncabezado,
  }) =>
      PolizasState(
        polizas: polizas ?? this.polizas,
        numeroPoliza: numeroPoliza ?? this.numeroPoliza,
        tipoOperacion: tipoOperacion ?? this.tipoOperacion,
        tipoMercado: tipoMercado ?? this.tipoMercado,
        fechaRegistroDesde: fechaRegistroDesde != null
            ? fechaRegistroDesde()
            : this.fechaRegistroDesde,
        fechaRegistroHasta: fechaRegistroHasta != null
            ? fechaRegistroHasta()
            : this.fechaRegistroHasta,
        filtroPoliza: filtroPoliza ?? this.filtroPoliza,
        diasFeriados: diasFeriados ?? this.diasFeriados,
        codigoTipoOperacion: codigoTipoOperacion ?? this.codigoTipoOperacion,
        tiposMercadosService: tiposMercadosService ?? this.tiposMercadosService,
        tipoMercadoService: tipoMercadoService != null
            ? tipoMercadoService()
            : this.tipoMercadoService,
        descargaExito: descargaExito ?? this.descargaExito,
        filtroEncabezado: filtroEncabezado != null
            ? filtroEncabezado()
            : this.filtroEncabezado,
      );
}

class FiltroPoliza {
  final String nombreFiltroPoliza;
  final EnumFiltroPoliza enumFiltroPoliza;

  FiltroPoliza({
    required this.nombreFiltroPoliza,
    required this.enumFiltroPoliza,
  });
}

class TipoOperacion {
  final EnumTipoOperacion enumTipoOperacion;
  final String nombreTipoOperacion;

  TipoOperacion({
    required this.enumTipoOperacion,
    required this.nombreTipoOperacion,
  });
}
