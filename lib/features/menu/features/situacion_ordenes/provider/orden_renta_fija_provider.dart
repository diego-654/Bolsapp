import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/shared/models/encabezado.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/models/orden_renta_fija_response.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/models/tipo_ordenes_response.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/services/situacion_ordenes_service.dart';

final ordenRentaFijaProvider =
    StateNotifierProvider<OrdenRentaFijaNotifier, OrdenRentaFijaState>((ref) {
  return OrdenRentaFijaNotifier(ref);
});

class OrdenRentaFijaNotifier extends StateNotifier<OrdenRentaFijaState> {
  OrdenRentaFijaNotifier(this.ref) : super(OrdenRentaFijaState());
  final Ref ref;

  initData() {
    state = state.copyWith(
      ordenesRentaFija: [],
      obligado: '',
      estado: '',
      tipoOrden: EnumTipoOrden.todos,
      codigoRefrendo: '',
      refrendo: '',
      operacion: '',
      tipoOperacion: EnumTipoOperacion.todos,
      fechaRegistroDesde: () => null,
      fechaRegistroHasta: () => null,
      codigoTipoOrden: '',
      tiposInstrumento: [],
      tipoInstrumento: () => null,
    );
  }

  changeFiltro(EnumFiltroOrdenRentaFija filtro) async {
    state = state.copyWith(filtro: filtro);

    if (state.filtro == EnumFiltroOrdenRentaFija.todos) {
      initData();
      getOrdenRentaFija();
    }
    if (state.filtro == EnumFiltroOrdenRentaFija.tipoOperacion) {
      changeTipoOperacion(EnumTipoOperacion.todos);
    }
    if (state.filtro == EnumFiltroOrdenRentaFija.fechaRegistro) {
      initData();
    }
    if (state.filtro == EnumFiltroOrdenRentaFija.tipoInstrumento) {
      // changeTipoOrden(EnumTipoOrden.bonos);
    }
    if (state.filtro == EnumFiltroOrdenRentaFija.pendienteFirma) {
      initData();
      changeCodigoRefrendo('0');
      getOrdenRentaFija();
    }
  }

  changeOperacion(String operacion) {
    state = state.copyWith(
      operacion: operacion,
    );
  }

  changeFechaRegistroDesde(DateTime? fechaRegistroDesde) {
    state = state.copyWith(
      fechaRegistroDesde: () => fechaRegistroDesde,
    );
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
    getOrdenRentaFija();
  }

  changeTipoOrden(EnumTipoOrden tipoOrden) {
    initData();
    state = state.copyWith(
      tipoOrden: tipoOrden,
    );
    getOrdenRentaFija();
  }

  changeCodigoTipoOrden(String codigoTipoOrden) {
    state = state.copyWith(
      codigoTipoOrden: codigoTipoOrden,
    );
  }

  changeCodigoRefrendo(String codigoRefrendo) {
    state = state.copyWith(
      codigoRefrendo: codigoRefrendo,
    );
  }

  changeFiltroFecha(DateTime? fechaDesde, DateTime? fechaHasta) {
    state = state.copyWith(
      fechaRegistroDesde: () => fechaDesde,
      fechaRegistroHasta: () => fechaHasta,
    );
    getOrdenRentaFija();
  }

  getOrdenRentaFija() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final Portafolio? portafolio = ref.read(portafolioProvider).portafolio;

      //cambio codCliente por CodSab
      final OrdenRentaFijaResponse response =
          await SituacionOrdenesService.getOrdenRentaFija(
        codigoCliente: portafolio?.codigoSab ?? '',
        obligado: state.obligado,
        tipoOperacion: state.nombreTipoOperacion,
        estado: state.estado,
        fechaRegistroDesde: state.fechaDesdeQuery,
        fechaRegistroHasta: state.fechaHastaQuery,
        codigoTipoOrden: state.codigoTipoOrden,
        tipoOrden: state.tipoInstrumento?.descripcion ?? '',
        codigoRefrendo: state.codigoRefrendo,
      );

      if (response.success) {
        state = state.copyWith(
          ordenesRentaFija: response.data,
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

  getTiposInstrumento() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final TiposInstrumentoResponse response =
          await SituacionOrdenesService.getTiposInstrumento();

      state = state.copyWith(
        tiposInstrumento: response.data,
      );
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  changeFiltroEncabezado(
    Encabezado<EnumEncabezadoOrdenRentaFija>? filtroEncabezado,
  ) {
    state = state.copyWith(
      filtroEncabezado: () => filtroEncabezado,
    );
  }

  changeTipoInstrumento(
    TipoInstrumento tipoInstrumento,
  ) {
    state = state.copyWith(
      tipoInstrumento: () => tipoInstrumento,
    );
  }
}

class TipoOrden {
  final EnumTipoOrden enumTipoOrden;
  final String nombreTipoOrden;

  TipoOrden({
    required this.enumTipoOrden,
    required this.nombreTipoOrden,
  });
}

class OrdenRentaFijaState {
  final List<OrdenRentaFija> ordenesRentaFija;
  final String obligado;
  final EnumTipoOperacion tipoOperacion;
  final EnumTipoOrden tipoOrden;
  final String estado;
  final String operacion;
  final DateTime? fechaRegistroDesde;
  final DateTime? fechaRegistroHasta;
  final String codigoTipoOrden;
  final String codigoRefrendo;
  // final String refrendo;
  final EnumFiltroOrdenRentaFija filtro;
  final List<TipoInstrumento> tiposInstrumento;
  final Encabezado<EnumEncabezadoOrdenRentaFija>? filtroEncabezado;
  final TipoInstrumento? tipoInstrumento;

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

  String get nombreTipoOrden {
    if (tipoOrden == EnumTipoOrden.bonos) {
      return 'Bono';
    }
    if (tipoOrden == EnumTipoOrden.facturas) {
      return 'Facturas';
    }
    if (tipoOrden == EnumTipoOrden.icps) {
      return 'Inst. Corto Plazo';
    }
    if (tipoOrden == EnumTipoOrden.letras) {
      return 'Letra';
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

  List<FiltroOrdenRentaFija> filtros = [
    FiltroOrdenRentaFija(
      nombreFiltroOrRentaFija: 'Todos',
      enumFiltroOrRentaFija: EnumFiltroOrdenRentaFija.todos,
    ),
    FiltroOrdenRentaFija(
      nombreFiltroOrRentaFija: 'Tipo de operación',
      enumFiltroOrRentaFija: EnumFiltroOrdenRentaFija.tipoOperacion,
    ),
    FiltroOrdenRentaFija(
      nombreFiltroOrRentaFija: 'Fecha de registro',
      enumFiltroOrRentaFija: EnumFiltroOrdenRentaFija.fechaRegistro,
    ),
    FiltroOrdenRentaFija(
      nombreFiltroOrRentaFija: 'Tipos de instrumentos',
      enumFiltroOrRentaFija: EnumFiltroOrdenRentaFija.tipoInstrumento,
    ),
    FiltroOrdenRentaFija(
      nombreFiltroOrRentaFija: 'Pendientes de firma',
      enumFiltroOrRentaFija: EnumFiltroOrdenRentaFija.pendienteFirma,
    ),
  ];

  List<Encabezado<EnumEncabezadoOrdenRentaFija>> encabezados = [
    Encabezado(
      label: 'Valor',
      flex: 100,
      enumEncabezado: EnumEncabezadoOrdenRentaFija.valor,
    ),
    Encabezado(
      label: 'Estado',
      flex: 100,
      enumEncabezado: EnumEncabezadoOrdenRentaFija.estado,
    ),
    Encabezado(
      label: 'Nro. de orden',
      flex: 100,
      enumEncabezado: EnumEncabezadoOrdenRentaFija.numeroOrden,
    ),
    Encabezado(
      label: 'Tipo de inversión',
      flex: 100,
      enumEncabezado: EnumEncabezadoOrdenRentaFija.tipoInversion,
    ),
    Encabezado(
      label: 'Fecha de registro',
      flex: 100,
      enumEncabezado: EnumEncabezadoOrdenRentaFija.fechaRegistro,
    ),
    Encabezado(
      label: 'Fecha de vencimiento',
      flex: 100,
      enumEncabezado: EnumEncabezadoOrdenRentaFija.fechaVencimiento,
    ),
  ];

  OrdenRentaFijaState({
    this.ordenesRentaFija = const [],
    this.obligado = '',
    this.tipoOperacion = EnumTipoOperacion.todos,
    this.estado = '',
    this.operacion = '',
    this.fechaRegistroDesde,
    this.fechaRegistroHasta,
    this.codigoTipoOrden = '',
    this.tipoOrden = EnumTipoOrden.todos,
    this.codigoRefrendo = '',
    this.filtro = EnumFiltroOrdenRentaFija.todos,
    this.tiposInstrumento = const [],
    this.filtroEncabezado,
    this.tipoInstrumento,
  });

  OrdenRentaFijaState copyWith({
    List<OrdenRentaFija>? ordenesRentaFija,
    String? obligado,
    EnumTipoOperacion? tipoOperacion,
    EnumTipoOrden? tipoOrden,
    String? estado,
    String? operacion,
    ValueGetter<DateTime?>? fechaRegistroDesde,
    ValueGetter<DateTime?>? fechaRegistroHasta,
    String? codigoTipoOrden,
    String? codigoRefrendo,
    String? refrendo,
    EnumFiltroOrdenRentaFija? filtro,
    List<TipoInstrumento>? tiposInstrumento,
    List<FiltroOrdenRentaFija>? filtros,
    ValueGetter<Encabezado<EnumEncabezadoOrdenRentaFija>?>? filtroEncabezado,
    ValueGetter<TipoInstrumento?>? tipoInstrumento,
  }) =>
      OrdenRentaFijaState(
        ordenesRentaFija: ordenesRentaFija ?? this.ordenesRentaFija,
        obligado: obligado ?? this.obligado,
        tipoOperacion: tipoOperacion ?? this.tipoOperacion,
        estado: estado ?? this.estado,
        operacion: operacion ?? this.operacion,
        fechaRegistroDesde: fechaRegistroDesde != null
            ? fechaRegistroDesde()
            : this.fechaRegistroDesde,
        fechaRegistroHasta: fechaRegistroHasta != null
            ? fechaRegistroHasta()
            : this.fechaRegistroHasta,
        codigoTipoOrden: codigoTipoOrden ?? this.codigoTipoOrden,
        tipoOrden: tipoOrden ?? this.tipoOrden,
        codigoRefrendo: codigoRefrendo ?? this.codigoRefrendo,
        filtro: filtro ?? this.filtro,
        tiposInstrumento: tiposInstrumento ?? this.tiposInstrumento,
        filtroEncabezado: filtroEncabezado != null
            ? filtroEncabezado()
            : this.filtroEncabezado,
        tipoInstrumento:
            tipoInstrumento != null ? tipoInstrumento() : this.tipoInstrumento,
      );
}

class FiltroOrdenRentaFija {
  final String nombreFiltroOrRentaFija;
  final EnumFiltroOrdenRentaFija enumFiltroOrRentaFija;

  FiltroOrdenRentaFija({
    required this.nombreFiltroOrRentaFija,
    required this.enumFiltroOrRentaFija,
  });
}

enum EnumFiltroOrdenRentaFija {
  todos,
  tipoOperacion,
  fechaRegistro,
  tipoInstrumento,
  pendienteFirma,
}

enum EnumEncabezadoOrdenRentaFija {
  valor,
  estado,
  numeroOrden,
  tipoInversion,
  fechaRegistro,
  fechaVencimiento,
}
