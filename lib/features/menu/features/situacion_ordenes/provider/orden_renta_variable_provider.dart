import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/features/portafolios/provider/portafolios_provider.dart';
import 'package:sab_bolsapp/features/shared/models/encabezado.dart';
import 'package:sab_bolsapp/features/shared/models/enums.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/models/orden_renta_variable_response.dart';
import 'package:sab_bolsapp/features/menu/features/situacion_ordenes/services/situacion_ordenes_service.dart';

final ordenRentaVariableProvider =
    StateNotifierProvider<OrdenRentaVariableNotifier, OrdenRentaVariableState>(
        (ref) {
  return OrdenRentaVariableNotifier(ref);
});

class OrdenRentaVariableNotifier
    extends StateNotifier<OrdenRentaVariableState> {
  OrdenRentaVariableNotifier(this.ref) : super(OrdenRentaVariableState());
  final Ref ref;

  initData() {
    state = state.copyWith(
      ordenesRentaVariable: [],
      valorEmisor: '',
      tipoOperacion: EnumTipoOperacion.todos,
      estado: '',
      situacionOrden: EnumSituacionOrden.todos,
      codigoRefrendo: '',
      refrendo: '',
    );
  }

  changeFiltro(
    EnumFiltroOrdenRentaVariable filtroOrdenRentaVariable,
  ) {
    state = state.copyWith(
      filtro: filtroOrdenRentaVariable,
    );

    if (state.filtro == EnumFiltroOrdenRentaVariable.todos) {
      initData();
      getOrdenRentaVariable();
    }
    if (state.filtro == EnumFiltroOrdenRentaVariable.situacionOrden) {
      changeSituacionOrden(EnumSituacionOrden.todos);
    }
    if (state.filtro == EnumFiltroOrdenRentaVariable.tipoOperacion) {
      changeTipoOperacion(EnumTipoOperacion.todos);
    }
    if (state.filtro == EnumFiltroOrdenRentaVariable.pendienteFirma) {
      initData();
      changeCodigoRefrendo('0');
      getOrdenRentaVariable();
    }
  }

  changeCodigoRefrendo(String codigoRefrendo) {
    state = state.copyWith(
      codigoRefrendo: codigoRefrendo,
    );
  }

  changeTipoOperacion(EnumTipoOperacion tipoOperacion) {
    initData();
    state = state.copyWith(
      tipoOperacion: tipoOperacion,
    );
    getOrdenRentaVariable();
  }

  changeSituacionOrden(EnumSituacionOrden situacionOrden) {
    initData();
    state = state.copyWith(
      situacionOrden: situacionOrden,
    );
    getOrdenRentaVariable();
  }

  changeEstado(String estado) {
    state = state.copyWith(
      estado: estado,
    );
  }

  getOrdenRentaVariable() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final Portafolio? portafolio = ref.read(portafolioProvider).portafolio;

      final OrdenRentaVariableResponse response =
          await SituacionOrdenesService.getOrdenRentaVariable(
        codigoCliente: portafolio?.codigoSab ?? '',
        tipoOperacion: state.nombreTipoOperacion,
        estado: state.nombreSituacionOrden,
        codigoRefrendo: state.codigoRefrendo,
        refrendo: state.refrendo,
      );

      if (response.success) {
        state = state.copyWith(
          ordenesRentaVariable: response.data,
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

  changeFiltroEncabezado(
    Encabezado<EnumEncabezadoOrdenRentaVariable>? filtroEncabezado,
  ) {
    state = state.copyWith(
      filtroEncabezado: () => filtroEncabezado,
    );
  }
}

class SituacionOrden {
  final EnumSituacionOrden enumSituacionOrden;
  final String nombreSituacionOrden;

  SituacionOrden({
    required this.enumSituacionOrden,
    required this.nombreSituacionOrden,
  });
}

enum EnumSituacionOrden { todos, atendidas, vigentes, anuladas }

class OrdenRentaVariableState {
  final List<OrdenRentaVariable> ordenesRentaVariable;
  final EnumSituacionOrden situacionOrden;
  final String valorEmisor;
  final EnumTipoOperacion tipoOperacion;
  final String estado;
  final String codigoRefrendo;
  final String refrendo;
  final EnumFiltroOrdenRentaVariable filtro;
  final Encabezado<EnumEncabezadoOrdenRentaVariable>? filtroEncabezado;

  List<FiltroOrdenRentaVariable> filtros = [
    FiltroOrdenRentaVariable(
      nombreFiltroOrRentaVariable: 'Todos',
      enumFiltroOrRentaVariable: EnumFiltroOrdenRentaVariable.todos,
    ),
    FiltroOrdenRentaVariable(
      nombreFiltroOrRentaVariable: 'Situación de orden',
      enumFiltroOrRentaVariable: EnumFiltroOrdenRentaVariable.situacionOrden,
    ),
    FiltroOrdenRentaVariable(
      nombreFiltroOrRentaVariable: 'Tipo de operación',
      enumFiltroOrRentaVariable: EnumFiltroOrdenRentaVariable.tipoOperacion,
    ),
    FiltroOrdenRentaVariable(
      nombreFiltroOrRentaVariable: 'Pendientes de firma',
      enumFiltroOrRentaVariable: EnumFiltroOrdenRentaVariable.pendienteFirma,
    ),
  ];

  OrdenRentaVariableState({
    this.situacionOrden = EnumSituacionOrden.todos,
    this.ordenesRentaVariable = const [],
    this.valorEmisor = '',
    this.tipoOperacion = EnumTipoOperacion.todos,
    this.estado = '',
    this.codigoRefrendo = '',
    this.refrendo = '',
    this.filtro = EnumFiltroOrdenRentaVariable.todos,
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

  String get nombreSituacionOrden {
    if (situacionOrden == EnumSituacionOrden.todos) {
      return '';
    }
    if (situacionOrden == EnumSituacionOrden.atendidas) {
      return 'atendida';
    }
    if (situacionOrden == EnumSituacionOrden.vigentes) {
      return 'vigentes';
    }
    if (situacionOrden == EnumSituacionOrden.anuladas) {
      return 'anulada';
    }
    return '';
  }

  List<Encabezado<EnumEncabezadoOrdenRentaVariable>> encabezados = [
    Encabezado(
      label: 'Valor',
      flex: 100,
      enumEncabezado: EnumEncabezadoOrdenRentaVariable.valor,
    ),
    Encabezado(
      label: 'Estado',
      flex: 100,
      enumEncabezado: EnumEncabezadoOrdenRentaVariable.estado,
    ),
    Encabezado(
      label: 'Nro. de orden',
      flex: 100,
      enumEncabezado: EnumEncabezadoOrdenRentaVariable.numeroOrden,
    ),
    Encabezado(
      label: 'Tipo de inversión',
      flex: 100,
      enumEncabezado: EnumEncabezadoOrdenRentaVariable.tipoInversion,
    ),
    Encabezado(
      label: 'Fecha de registro',
      flex: 100,
      enumEncabezado: EnumEncabezadoOrdenRentaVariable.fechaRegistro,
    ),
    Encabezado(
      label: 'Fecha de vencimiento',
      flex: 100,
      enumEncabezado: EnumEncabezadoOrdenRentaVariable.fechaVencimiento,
    ),
  ];

  OrdenRentaVariableState copyWith({
    List<OrdenRentaVariable>? ordenesRentaVariable,
    EnumSituacionOrden? situacionOrden,
    EnumTipoOperacion? tipoOperacion,
    String? valorEmisor,
    String? estado,
    String? fechaRegistroDesde,
    String? fechaRegistroHasta,
    String? codigoRefrendo,
    String? refrendo,
    EnumFiltroOrdenRentaVariable? filtro,
    ValueGetter<Encabezado<EnumEncabezadoOrdenRentaVariable>?>?
        filtroEncabezado,
  }) =>
      OrdenRentaVariableState(
        ordenesRentaVariable: ordenesRentaVariable ?? this.ordenesRentaVariable,
        valorEmisor: valorEmisor ?? this.valorEmisor,
        tipoOperacion: tipoOperacion ?? this.tipoOperacion,
        estado: estado ?? this.estado,
        situacionOrden: situacionOrden ?? this.situacionOrden,
        codigoRefrendo: codigoRefrendo ?? this.codigoRefrendo,
        refrendo: refrendo ?? this.refrendo,
        filtro: filtro ?? this.filtro,
        filtroEncabezado: filtroEncabezado != null
            ? filtroEncabezado()
            : this.filtroEncabezado,
      );
}

class FiltroOrdenRentaVariable {
  final String nombreFiltroOrRentaVariable;
  final EnumFiltroOrdenRentaVariable enumFiltroOrRentaVariable;

  FiltroOrdenRentaVariable({
    required this.nombreFiltroOrRentaVariable,
    required this.enumFiltroOrRentaVariable,
  });
}

enum EnumFiltroOrdenRentaVariable {
  todos,
  situacionOrden,
  tipoOperacion,
  pendienteFirma,
}

enum EnumEncabezadoOrdenRentaVariable {
  valor,
  estado,
  numeroOrden,
  tipoInversion,
  fechaRegistro,
  fechaVencimiento,
}
