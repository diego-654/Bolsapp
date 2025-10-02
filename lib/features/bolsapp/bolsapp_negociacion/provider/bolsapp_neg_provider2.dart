import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sab_bolsapp/config/router/router_mobile.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/find_cartera_val_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/find_saldo_dinero_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/listado_valores_internacional_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/listado_valores_local_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/login_corebit_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/providers/bolsapp_inicio_providers.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/services/bolsapp_inicio_service.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/anular_orden_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/data_historica_internacional.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/data_historica_nacional.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/horario_dma_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/indicador_valor_corebit_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/lineas_profundidad_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/obtener_comisiones_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/ordenes_historicas_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/models/ordenes_vigentes_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/services/bolsapp_negociacion_service.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_negociacion/services/servicio_provisional_get_comisiones.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/menu/features/ordenes_no_inmediatas/models/tipos_vigencia_response.dart';
import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';
import 'package:sab_bolsapp/features/shared/models/dias_feriados_response.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/providers/loader_provider.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:sab_bolsapp/features/shared/models/negociacion_precio_response.dart';
import 'package:sab_bolsapp/features/shared/services/negociacion_service.dart';
import 'package:uuid/uuid.dart';

final bolsappNegProvider2 =
    StateNotifierProvider<BolsappNegNotifier, BolsappNegState>((ref) {
  return BolsappNegNotifier(ref);
});

class BolsappNegNotifier extends StateNotifier<BolsappNegState> {
  BolsappNegNotifier(this.ref) : super(BolsappNegState());
  final Ref ref;

  initDataBuscador() {
    state = state.copyWith(
      valorBuscadoLocal: '',
      valorBuscadoInternational: '',
      valoresCorebitLocal: [],
      valoresInternational: [],
      valorInternational: () => null,
      indicadorValorCorebit: () => null,
      currentPageInternacional: 1,
      isLoadingMoreData: false,
    );
  }

  initDataIngresoOrden() {
    state = state.copyWith(
      precioOrden: 'Mercado',
      cantidadOrden: '',
      ordenAccion: OrdenAccion.enviar,
      negociacionPrecio: () => NegociacionPrecio.fromJson(
          {"codigo": "1", "valor": "Precio Mercado"}),
      fechaVencimiento: () => null,
      tipoVigencia: () => TipoVigencia.fromJson(
        {"codigo": "0", "descripcion": "SOLO POR HOY"},
      ),
    );
  }

  initDataModificarOrden() {
    state = state.copyWith(
        // precioOrden: '',
        // cantidadOrden: ''
        ordenAccion: OrdenAccion.modificar);
  }

  initDataOrdenesHistoricas() {
    state = state.copyWith(
      ordenesHistoricas: [],
    );
  }

  Future<void> getListadoValoresBolsappLocal() async {
    // print('obtener listado');
    try {
      final ListadoValoresLocalResponse response =
          await BolsappInicioService.getListadoValoresLocal(
              valor: state.valorBuscadoLocal == ''
                  ? 0
                  : state.valorBuscadoLocal.trim(),
              tipoBusqueda: state.valorBuscadoLocal.trim() == '' ? 'T' : 'L');

      if (response.valid) {
        state = state.copyWith(
          valoresCorebitLocal: response.data,
        );
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
  }

  Future<void> getListadoValoresBolsappInternationalOrdenes() async {
    if (state.isLoadingMoreData) return;

    state = state.copyWith(
      isLoadingMoreData: true,
    );

    try {
      final response =
          await BolsappInicioService.getListadoValoresInternational(
        busquedaInternacional: '',
        page: 1,
        itemsPerPage: 1000000,
      );

      if (response.data.isNotEmpty) {
        state = state.copyWith(
          valoresInternational: [
            ...state.valoresInternational,
            ...response.data
          ],
        );
        // print('valor internacional terminó peticion');
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    } finally {
      state = state.copyWith(
        isLoadingMoreData: false,
      );
    }
  }

  Future<void> getListadoValoresBolsappInternational() async {
    if (state.isLoadingMoreData) return;

    state = state.copyWith(
      isLoadingMoreData: true,
    );

    try {
      final response =
          await BolsappInicioService.getListadoValoresInternational(
        busquedaInternacional: state.valorBuscadoInternational.trim(),
        page: state.currentPageInternacional,
        itemsPerPage: 10,
      );

      if (response.data.isNotEmpty) {
        state = state.copyWith(
          valoresInternational: [
            ...state.valoresInternational,
            ...response.data
          ],
        );
        state = state.copyWith(
          currentPageInternacional: state.currentPageInternacional + 1,
        );
        // print('valor internacional terminó peticion');
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    } finally {
      state = state.copyWith(
        isLoadingMoreData: false,
      );
    }
  }

  Future<void> loadMoreData() async {
    await getListadoValoresBolsappInternational();
  }

  Timer? _debounceTimer;

  changeValorBuscadoLocal(String valorBuscado) async {
    state = state.copyWith(
      valorBuscadoLocal: valorBuscado,
      valoresCorebitLocal: [],
    );

    final valor = state.valorBuscadoLocal;

    if (_debounceTimer?.isActive ?? false) _debounceTimer?.cancel();
    _debounceTimer = Timer(
      const Duration(milliseconds: 1000),
      () {
        if (valor != state.valorBuscadoLocal) return;

        getListadoValoresBolsappLocal();
      },
    );
  }

  changeValorBuscadoInternational(String valorBuscado) async {
    state = state.copyWith(
      valorBuscadoInternational: valorBuscado,
      valoresInternational: [],
    );

    final valor = state.valorBuscadoInternational;

    if (_debounceTimer?.isActive ?? false) _debounceTimer?.cancel();
    _debounceTimer = Timer(
      const Duration(milliseconds: 1000),
      () {
        if (valor != state.valorBuscadoInternational) return;

        state = state.copyWith(
          currentPageInternacional: 1,
        );

        getListadoValoresBolsappInternational();
      },
    );
  }

  changeValorNegociacionLocal(ValorCorebit valorCorebit) {
    state = state.copyWith(
      valorCorebit: () => valorCorebit,
    );
  }

  changeValorNegociacionInternational(ValorInternacional valorInternational) {
    state = state.copyWith(
      valorInternational: () => valorInternational,
    );
  }

  Future<void> chooseValorCorebitFavoritoLocal(
      {required String valor, TipoAccion? tipoAccion}) async {
    try {
      final ListadoValoresLocalResponse response =
          await BolsappInicioService.getListadoValoresLocal(
              valor: 0, tipoBusqueda: 'T');

      ValorCorebit? valorCorebit = response.data
          .where((element) =>
              element.valor == valor.substring(0, valor.length - 1))
          .firstOrNull;

      if (valorCorebit == null) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Error', SnackbarType.info);
      } else {
        state = state.copyWith(
            valorCorebit: () => valorCorebit, valorBuscadoLocal: '');
        if (tipoAccion == null) {
          routerMobile.push('/bolsapp-compra-venta-local/detalle-valor-local');
        } else {
          state = state.copyWith(tipoAccion: tipoAccion);
          final bool horarioDMA =
              await ref.read(bolsappNegProvider2.notifier).horarioDMALocal();
          if (horarioDMA) {
            routerMobile
                .push('/bolsapp-compra-venta-local/ingreso-orden-local');
          }
        }
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error general', SnackbarType.info);
    }
  }

  Future<void> chooseValorInternacionalFavorito(
      {required String valor, TipoAccion? tipoAccion}) async {
    try {
      final ListadoValoresInternacionalResponse response =
          await BolsappInicioService.getListadoValoresInternational(
        busquedaInternacional: state.valorBuscadoInternational,
        page: 1,
        itemsPerPage: 20,
      );

      ValorInternacional? valorInternacional = response.data
          .where((element) =>
              element.symbol01 == valor.substring(0, valor.length - 1))
          .firstOrNull;

      if (valorInternacional == null) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Error', SnackbarType.info);
      } else {
        state = state.copyWith(
          valorInternational: () => valorInternacional,
          valorBuscadoInternational: '',
        );
        if (tipoAccion == null) {
          routerMobile.push(
              '/bolsapp-compra-venta-internacional/detalle-valor-internacional');
        } else {
          state = state.copyWith(tipoAccion: tipoAccion);
          final bool horarioDMA = await ref
              .read(bolsappNegProvider2.notifier)
              .horarioDMAInternacional();
          if (horarioDMA) {
            routerMobile.push(
                '/bolsapp-compra-venta-internacional/ingreso-orden-internacional');
          }
        }
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error general', SnackbarType.info);
    }
  }

  Future<void> chooseValorCorebitOrdenVigente({
    required OrdenVigente ordenVigente,
    required String valor,
    required TipoAccion tipoAccion,
    required String cantidad,
    required String precio,
    required String tipoOrden,
    required String fechaVencimiento,
  }) async {
    try {
      final IndicadorValorCorebitResponse response =
          await BolsappNegociacionService.getIndicadorValorCorebit(
        valor: valor,
      );

      getListadoValoresBolsappLocal();

      changeValorNegociacionLocal(
        state.valoresCorebitLocal.firstWhere(
          (element) => element.valor == valor,
        ),
      );

      if (!response.valid) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Error', SnackbarType.info);
      } else {
        if (tipoOrden == '1') {
          state = state.copyWith(
              negociacionPrecio: () => NegociacionPrecio.fromJson(
                  {"codigo": "1", "valor": "Precio Mercado"}));
        } else {
          state = state.copyWith(
              negociacionPrecio: () => NegociacionPrecio.fromJson(
                  {"codigo": "2", "valor": "Precio Fijo"}));
        }

        if (esHoy(fechaVencimiento)) {
          state = state.copyWith(
            tipoVigencia: () => TipoVigencia.fromJson(
              {"codigo": "0", "descripcion": "SOLO POR HOY"},
            ),
            fechaVencimiento: () => null,
          );
        } else {
          state = state.copyWith(
            tipoVigencia: () => TipoVigencia.fromJson(
              {"codigo": "1", "descripcion": "PERIODO POR VIGENCIA"},
            ),
            fechaVencimiento: () =>
                DateFormat("dd/MM/yyyy HH:mm:ss").parse(fechaVencimiento),
          );
        }

        state = state.copyWith(
          indicadorValorCorebit: () => response.data[0],
          valorBuscadoLocal: '',
          cantidadOrden: cantidad,
          precioOrden: precio,
          ordenAccion: OrdenAccion.modificar,
          ordenVigente: () => ordenVigente,
        );

        state = state.copyWith(tipoAccion: tipoAccion);

        final bool horarioDMA =
            await ref.read(bolsappNegProvider2.notifier).horarioDMALocal();
        if (horarioDMA) {
          routerMobile.push('/bolsapp-compra-venta-local/ingreso-orden-local');
        }
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error general', SnackbarType.info);
    }
  }

  Future<void> chooseValorDetalleOrdenVigente({
    required OrdenVigente ordenVigente,
    required String symbol,
    required TipoAccion tipoAccion,
    required String cantidad,
    required String precio,
    required String tipoOrden,
    required String fechaVencimiento,
  }) async {
    try {
      final ValorInternacionalDetails response =
          await BolsappInicioService.getValorInternacionalDetails(
        symbol: symbol,
      );

      getListadoValoresBolsappInternationalOrdenes();

      changeValorNegociacionInternational(
        state.valoresInternational.firstWhere(
          (element) => element.symbol01 == symbol,
        ),
      );

      if (tipoOrden == '1') {
        state = state.copyWith(
            negociacionPrecio: () => NegociacionPrecio.fromJson(
                {"codigo": "1", "valor": "Precio Mercado"}));
      } else {
        state = state.copyWith(
            negociacionPrecio: () => NegociacionPrecio.fromJson(
                {"codigo": "2", "valor": "Precio Fijo"}));
      }

      if (esHoy(fechaVencimiento)) {
        state = state.copyWith(
          tipoVigencia: () => TipoVigencia.fromJson(
            {"codigo": "0", "descripcion": "SOLO POR HOY"},
          ),
          fechaVencimiento: () => null,
        );
      } else {
        state = state.copyWith(
          tipoVigencia: () => TipoVigencia.fromJson(
            {"codigo": "1", "descripcion": "PERIODO POR VIGENCIA"},
          ),
          fechaVencimiento: () =>
              DateFormat("dd/MM/yyyy HH:mm:ss").parse(fechaVencimiento),
        );
      }

      state = state.copyWith(
        valorInternationalDetails: () => response,
        valorBuscadoLocal: '',
        cantidadOrden: cantidad,
        precioOrden: precio,
        ordenAccion: OrdenAccion.modificar,
        ordenVigente: () => ordenVigente,
      );

      state = state.copyWith(tipoAccion: tipoAccion);

      final bool horarioDMA =
          await ref.read(bolsappNegProvider2.notifier).horarioDMALocal();
      if (horarioDMA) {
        routerMobile.push(
            '/bolsapp-compra-venta-internacional/ingreso-orden-internacional');
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error general', SnackbarType.info);
    }
  }

  bool esHoy(String fechaString) {
    // Definir el formato de la fecha que recibes
    DateFormat formato = DateFormat("dd/MM/yyyy HH:mm:ss");

    // Convertir la cadena a un objeto DateTime
    DateTime fecha = formato.parse(fechaString);

    // Obtener la fecha actual
    DateTime hoy = DateTime.now();

    // Comparar si el día, mes y año son iguales
    return fecha.year == hoy.year &&
        fecha.month == hoy.month &&
        fecha.day == hoy.day;
  }

  Future<void> getIndicadoresValorCorebit() async {
    // print('obtener indicador local');
    try {
      final IndicadorValorCorebitResponse response =
          await BolsappNegociacionService.getIndicadorValorCorebit(
        valor: state.valorCorebit?.valor ?? '',
      );

      if (response.valid) {
        state = state.copyWith(
          indicadorValorCorebit: () => response.data[0],
        );
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
  }

  Future<void> getLineasProfundidad() async {
    try {
      final LineasProfundidadResponse response =
          await BolsappNegociacionService.getLineasProfundidad(
              valor: state.valorCorebit?.valor ?? '');

      if (response.valid) {
        state = state.copyWith(
          lineasProfundidad: () => response.data,
        );
        if (response.data.compra.isNotEmpty) {
          final mejorCompraItem = response.data.compra.reduce(
              (current, next) => current.precio > next.precio ? current : next);

          state = state.copyWith(
            mejorCompraItem: () => mejorCompraItem,
          );
        } else {
          state = state.copyWith(
            mejorCompraItem: () => null,
          );
        }

        if (response.data.venta.isNotEmpty) {
          final mejorVentaItem = response.data.venta.reduce(
              (current, next) => current.precio < next.precio ? current : next);

          state = state.copyWith(
            mejorVentaItem: () => mejorVentaItem,
          );
        } else {
          state = state.copyWith(
            mejorVentaItem: () => null,
          );
        }
      }
    } on ServiceException catch (e) {
      final bool haOcurridoError =
          ref.read(loginProvider).errorLineasProfundidadOcurrido;
      if (!haOcurridoError) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar(e.message, SnackbarType.info);
        ref.read(loginProvider.notifier).changeErrorLineasProfundidadOcurrido();
      }
    }
  }

  Future<void> getDetalleValorLocal() async {
    try {
      await Future.wait([getIndicadoresValorCorebit(), getLineasProfundidad()]);
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    }
  }

  Future<void> getOrdenesHistoricas() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final Portafolio? portafolio = await PortafoliosService().getPortafolio();
      final OrdenesHistoricasResponse response =
          await BolsappNegociacionService.getOrdenesHistoricas(
              codcliente: portafolio?.codigoSab ?? '');

      state = state.copyWith(
        ordenesHistoricas: response.objeto,
      );
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  Future<void> anularOrdenNacional({required String codUUID}) async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final AnularOrdenResponse response =
          await BolsappNegociacionService.anularOrdenNacional(codUUID: codUUID);

      if (response.valid) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Orden anulada', SnackbarType.info);
        getOrdenesVigentesLocal();
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  Future<void> anularOrdenInternacional(
      {required String nord11,
      required String codUUID,
      required String numOrden}) async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final AnularOrdenResponse response =
          await BolsappNegociacionService.anularOrdenInternacional(
              nord11: nord11, codUUID: codUUID, numOrden: numOrden);

      if (response.valid) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Orden anulada', SnackbarType.info);
        getOrdenesVigentesInternational();
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  Future<void> getOrdenesVigentes() async {
    final ModoCambio modoCambio = ref.watch(bolsappInicioProvider).modoCambio;

    if (modoCambio == ModoCambio.local) {
      getOrdenesVigentesLocal();
    } else {
      getOrdenesVigentesInternational();
    }
  }

  Future<void> getOrdenesVigentesLocal() async {
    ref.read(loaderProvider.notifier).showLoader();
    state = state.copyWith(ordenesVigentes: []);

    try {
      final InfoLoginCorebit? infoLoginCorebit =
          await BolsappInicioService.getInfoLoginCorebit();
      final OrdenesVigentesResponse response =
          await BolsappNegociacionService.getOrdenesVigentesLocal(
              codcliente: infoLoginCorebit?.ccli01 ?? '');

      state = state.copyWith(
        ordenesVigentes: response.data,
      );
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    } finally {
      ref.read(loaderProvider.notifier).dismissLoader();
    }
  }

  Future<void> getOrdenesVigentesInternational() async {
    ref.read(loaderProvider.notifier).showLoader();
    state = state.copyWith(ordenesVigentes: []);

    try {
      final InfoLoginCorebit? infoLoginCorebit =
          await BolsappInicioService.getInfoLoginCorebit();
      final OrdenesVigentesResponse response =
          await BolsappNegociacionService.getOrdenesVigentesInternational(
              codcliente: infoLoginCorebit?.ccli01 ?? '');

      state = state.copyWith(
        ordenesVigentes: response.data,
      );
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    } finally {
      ref.read(loaderProvider.notifier).dismissLoader();
    }
  }

  changeTipoAccion(TipoAccion tipoAccion) {
    state = state.copyWith(tipoAccion: tipoAccion);
  }

  Future<String?> obtenerCantAccionesLocal() async {
    // print('obtenierndo cartera');
    final InfoLoginCorebit? infoLoginCorebit =
        await BolsappInicioService.getInfoLoginCorebit();

    try {
      final FindCarteraValResponse responseCartera =
          await BolsappInicioService.findCarteraValCustodio(
              codigoCliente: infoLoginCorebit?.ccli01);
      double suma = 0;

      responseCartera.objeto
          .where(
              (element) => element.titulo == state.indicadorValorCorebit!.valor)
          .map((element) => double.parse(element.cantDisponible))
          .toList()
          .forEach((element) {
        suma += element;
      });

      return '${suma.toInt()}';
    } catch (_) {
      return null;
    }
  }

  Future<String?> obtenerCantAccionesInternacional() async {
    // print('obtenierndo cartera');
    final InfoLoginCorebit? infoLoginCorebit =
        await BolsappInicioService.getInfoLoginCorebit();

    try {
      final FindCarteraValResponse responseCartera =
          await BolsappInicioService.findCarteraValCustodio(
              codigoCliente: infoLoginCorebit?.ccli01);

      return responseCartera.objeto
          .where((element) =>
              element.titulo == state.valorInternational!.symbol01 &&
              element.broker == 'V')
          .map((element) => element.cantDisponible)
          .firstOrNull;
    } catch (_) {
      return null;
    }
  }

  Future<void> obtenerComisionesLocal() async {
    try {
      final InfoLoginCorebit? infoLoginCorebit =
          await BolsappInicioService.getInfoLoginCorebit();

      final double precioOrdendouble = state.precioOrden == 'Mercado'
          ? state.indicadorValorCorebit?.valor1 ?? 0.0
          : double.parse(state.precioOrden!);

      final GetComisionesResponse response =
          await BolsappInicioService.getComisiones(
        codigoCli: infoLoginCorebit?.ccli01,
        moneda: state.indicadorValorCorebit?.moneda == 'S/' ? 'S' : 'D',
        cantidad: state.cantidadOrden ?? '0',
        precio: precioOrdendouble,
        operacion: state.tipoAccion == TipoAccion.comprar ? 'C' : 'V',
      );

      // // print('cartera $response');

      state = state.copyWith(
        comisiones: response.comisiones,
        valorInversion: response.importeTotal,
      );
    } catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error al obtener comisiones', SnackbarType.info);
    }
  }

  Future<void> obtenerComisionesInternacional(TipoAccion tipoAccion) async {
    // // print('obtenierndo comisiones');
    // ref.read(loaderProvider.notifier).showLoader();
    try {
      // final InfoLoginCorebit? infoLoginCorebit =
      //     await BolsappInicioService.getInfoLoginCorebit();

      final precioOrdendouble = state.precioOrden == 'Mercado'
          ? state.valorInternationalDetails?.c ?? 0.0
          : double.parse(state.precioOrden!);

      final cantidad = double.parse(state.cantidadOrden ?? '0');
      final precio = precioOrdendouble;
      final refPrice = state.valorInternationalDetails?.c ?? 0.0;
      final tipoOrden = state.precioOrden == 'Mercado' ? '1' : '2';

      if (tipoAccion == TipoAccion.comprar) {
        final OrdenResultadoService response = CalculoService()
            .calcularOrdenCompra(cantidad, precio, refPrice, tipoOrden);

        state = state.copyWith(
          comisiones: response.totalComisiones,
          valorInversion: response.importe,
        );
      } else {
        final OrdenResultadoService response = CalculoService()
            .calcularOrdenVenta(cantidad, precio, refPrice, tipoOrden);

        state = state.copyWith(
          comisiones: response.totalComisiones,
          valorInversion: response.importe,
        );
      }

      // final GetComisionesResponse response =
      //     await BolsappInicioService.getComisiones(
      //   codigoCli: infoLoginCorebit?.ccli01,
      //   moneda: 'D',
      //   cantidad: state.cantidadOrden ?? '0',
      //   precio: precioOrdendouble,
      //   operacion: state.tipoAccion == TipoAccion.comprar ? 'C' : 'V',
      // );

      // // print('cartera $response');
    } catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error al obtener comisiones', SnackbarType.info);
    }
  }

  enviarOrdenBVLLocal({required String? moneda}) async {
    ref.read(loaderProvider.notifier).showLoader();
    try {
      final InfoLoginCorebit? infoLoginCorebit =
          await BolsappInicioService.getInfoLoginCorebit();

      if (TipoAccion.vender == state.tipoAccion) {
        final String? cantAcciones = await obtenerCantAccionesLocal();

        if (cantAcciones == null) {
          ref.read(snackbarProvider.notifier).showSnackbar(
              'No tiene acciones de este valor', SnackbarType.info);
          ref.read(loaderProvider.notifier).dismissLoader();
          return;
        } else if (int.parse(cantAcciones) < int.parse(state.cantidadOrden!)) {
          // print('no hay suficientes acciones');
          ref.read(snackbarProvider.notifier).showSnackbar(
              'No tiene las acciones suficientes. Ingrese otra cifra',
              SnackbarType.info);
          ref.read(loaderProvider.notifier).dismissLoader();
          return;
        }
      }

      final precioOrdendouble =
          state.precioOrden == 'Mercado' || state.precioOrden == '0.0'
              ? state.indicadorValorCorebit?.valor1 ?? 0.0
              : double.parse(state.precioOrden!);

      if (TipoAccion.comprar == state.tipoAccion) {
        final FindSaldoDineroResponse responseSaldo =
            await BolsappInicioService.getSaldoDinero(
                codigoCliente: infoLoginCorebit?.ccli01);

        double saldo = state.indicadorValorCorebit?.moneda == 'S/'
            ? double.parse(responseSaldo.objeto[0].limiteoperativosoles)
            : double.parse(responseSaldo.objeto[0].limiteoperativodolares);

        double costoAntiguo = 0;

        if (state.ordenAccion == OrdenAccion.modificar) {
          costoAntiguo = double.parse(state.ordenVigente!.cantidad) *
              state.ordenVigente!.precio;
        }

        if ((state.precioOrden == 'Mercado'
                    ? (state.indicadorValorCorebit?.cblimituPMdentrypx ?? 0)
                    : precioOrdendouble) *
                int.parse(state.cantidadOrden!) >
            saldo + costoAntiguo) {
          ref
              .read(snackbarProvider.notifier)
              .showSnackbar('Excede saldo operativo actual', SnackbarType.info);
          ref.read(loaderProvider.notifier).dismissLoader();
          return;
        }

        if(state.precioOrden != 'Mercado' && state.valorInversion! > saldo + costoAntiguo) {
          ref
              .read(snackbarProvider.notifier)
              .showSnackbar('Excede saldo operativo actual', SnackbarType.info);
          ref.read(loaderProvider.notifier).dismissLoader();
          return;
        }
      }

      final response;
      if (state.ordenAccion == OrdenAccion.enviar) {
        var uuid = const Uuid();

        // Genera un UUID v4
        String uniqueId = uuid.v4();
        response = await BolsappNegociacionService.enviarOrdenBVL(
          orderID: '0',
          clOrdID: uniqueId,
          cliPartyId: infoLoginCorebit?.codigofix ?? '',
          valor: state.valorCorebit?.valor ?? '',
          comVen: state.tipoAccion == TipoAccion.comprar ? '1' : '2',
          fecCreacion: DateTime.now().toIso8601String(),
          cantidad: state.cantidadOrden.toString(),
          tipOrden: state.negociacionPrecio?.codigo ?? '',
          precio: state.negociacionPrecio?.codigo == '1'
              ? '0'
              : precioOrdendouble.toString(),
          tipoVigencia: (state.tipoVigencia?.codigo == '1' ? '6' : '0'),
          fecVencimiento: state.tipoVigencia?.codigo == '1'
              ? state.fechaVencimiento?.toIso8601String() ?? ''
              : DateTime.now().toIso8601String(),
          usuario: infoLoginCorebit?.ccli01 ?? '',
          moneda: moneda ?? '',
        );
      } else {
        response = await BolsappNegociacionService.modificarOrdenNacional(
          numOrden: state.ordenVigente?.numOrden ?? '',
          clOrdID: state.ordenVigente?.clOrdId ?? '',
          orderId: state.ordenVigente?.nord11 ?? '',
          fecSys: DateTime.now().toIso8601String(),
          precDisparo: state.ordenVigente?.precDisparo ?? 0,
          cantidad: state.cantidadOrden.toString(),
          precio: precioOrdendouble.toString(),
          tipoVigencia: state.tipoVigencia?.codigo ?? '',
          fechaVenc: DateTime.now().toIso8601String(),
          visible: state.cantidadOrden.toString(),
        );
      }

      if (response.valid) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Acción realizada con éxito', SnackbarType.info);
        routerMobile.push('/bolsapp-compra-venta-local/orden-exito-local');
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    }
    ref.read(loaderProvider.notifier).dismissLoader();
  }

  enviarOrdenBVLInternacional({required String? moneda}) async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final InfoLoginCorebit? infoLoginCorebit =
          await BolsappInicioService.getInfoLoginCorebit();

      if (TipoAccion.vender == state.tipoAccion) {
        final String? cantAcciones = await obtenerCantAccionesInternacional();

        if (cantAcciones == null) {
          ref.read(snackbarProvider.notifier).showSnackbar(
              'No tiene acciones de este valor', SnackbarType.info);
          ref.read(loaderProvider.notifier).dismissLoader();
          return;
        } else if (int.parse(cantAcciones) < int.parse(state.cantidadOrden!)) {
          ref.read(snackbarProvider.notifier).showSnackbar(
              'No tiene las acciones suficientes. Ingrese otra cifra',
              SnackbarType.info);
          ref.read(loaderProvider.notifier).dismissLoader();
          return;
        }
      }

      final precioOrdendouble =
          state.precioOrden == 'Mercado' || state.precioOrden == '-1.0'
              ? state.valorInternationalDetails?.c ?? 0.0
              : double.parse(state.precioOrden!);

      if (TipoAccion.comprar == state.tipoAccion) {
        final FindSaldoDineroResponse responseSaldo =
            await BolsappInicioService.getSaldoDinero(
                codigoCliente: infoLoginCorebit?.ccli01);

        double saldo =
            double.parse(responseSaldo.objeto[0].limiteoperativodolares);

        double costoAntiguo = 0;

        if (state.ordenAccion == OrdenAccion.modificar) {
          costoAntiguo = double.parse(state.ordenVigente!.cantidad) *
              state.ordenVigente!.precio;
        }

        if ((state.precioOrden == 'Mercado'
                    ? (state.valorInternationalDetails?.c ?? 0)
                    : precioOrdendouble) *
                int.parse(state.cantidadOrden!) >
            saldo + costoAntiguo) {
          ref
              .read(snackbarProvider.notifier)
              .showSnackbar('Excede saldo operativo actual', SnackbarType.info);
          ref.read(loaderProvider.notifier).dismissLoader();
          return;
        }
      }

      final response;
      if (state.ordenAccion == OrdenAccion.enviar) {
        var uuid = const Uuid();

        // Genera un UUID v4
        String uniqueId = uuid.v4();
        response = await BolsappNegociacionService.enviarOrdenBVLInternacional(
          orderID: '0',
          clOrdID: uniqueId,
          cliPartyId: infoLoginCorebit?.codigofix ?? '',
          securityId: state.valorInternational?.isin01 ?? '',
          valor: state.valorInternational?.symbol01 ?? '',
          comVen: state.tipoAccion == TipoAccion.comprar ? '1' : '2',
          fecCreacion: DateTime.now().toIso8601String(),
          cantidad: state.cantidadOrden.toString(),
          tipOrden: state.negociacionPrecio?.codigo ?? '',
          precio: precioOrdendouble.toString(),
          tipoVigencia: (state.tipoVigencia?.codigo == '1' ? '6' : '0'),
          fecVencimiento: state.tipoVigencia?.codigo == '1'
              ? state.fechaVencimiento?.toIso8601String() ?? ''
              : DateTime.now().toIso8601String(),
          usuario: infoLoginCorebit?.ccli01 ?? '',
          moneda: moneda ?? '',
        );
      } else {
        response = await BolsappNegociacionService.modificarOrdenInternacional(
          numOrden: state.ordenVigente?.numOrden ?? '',
          clOrdID: state.ordenVigente?.clOrdId ?? '',
          orderId: state.ordenVigente?.nord11 ?? '',
          fecSys: DateTime.now().toIso8601String(),
          precDisparo: state.ordenVigente?.precDisparo ?? 0,
          cantidad: state.cantidadOrden.toString(),
          precio: precioOrdendouble.toString(),
          tipoVigencia: state.tipoVigencia?.codigo ?? '',
          fechaVenc: DateTime.now().toIso8601String(),
          visible: state.cantidadOrden.toString(),
        );
      }

      if (response.valid) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Acción realizada con éxito', SnackbarType.info);
        routerMobile.push(
            '/bolsapp-compra-venta-internacional/orden-exito-internacional');
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  changeNegociacionPrecio(NegociacionPrecio negociacionPrecio) async {
    if (negociacionPrecio.codigo == '1') {
      state = state.copyWith(
        precioOrden: 'Mercado',
      );
    } else {
      state = state.copyWith(
        precioOrden: '',
      );
    }
    state = state.copyWith(
      negociacionPrecio: () => negociacionPrecio,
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

  getTiposVigencia() async {
    try {
      // final TiposVigenciaResponse response =
      //     await ValorNegociacionService.getTiposVigencia();

      state = state.copyWith(
        tiposVigencia: [
          TipoVigencia.fromJson(
            {"codigo": "0", "descripcion": "SOLO POR HOY"},
          ),
          TipoVigencia.fromJson(
            {"codigo": "1", "descripcion": "PERIODO POR VIGENCIA"},
          )
        ],
      );
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
  }

  changeTipoVigencia(TipoVigencia tipoVigencia) async {
    state = state.copyWith(
      tipoVigencia: () => tipoVigencia,
    );
  }

  changeFechaVencimiento(DateTime? fechaVencimiento) async {
    state = state.copyWith(
      fechaVencimiento: () => fechaVencimiento,
    );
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

  changeOrdenAccion(OrdenAccion ordenAccion) {
    state = state.copyWith(ordenAccion: OrdenAccion.enviar);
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
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    }

    ref.read(loaderProvider.notifier).dismissLoader();
  }

  Future<bool> horarioDMALocal() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final HorarioDmaResponse response =
          await BolsappNegociacionService.horarioDMALocal();

      ref.read(loaderProvider.notifier).dismissLoader();

      if (response.data[0].codigo != 1) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar(response.data[0].estado, SnackbarType.info);
      }

      return response.data[0].codigo == 1 ? true : false;
    } on ServiceException catch (_) {
      ref.read(loaderProvider.notifier).dismissLoader();
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
      return false;
    }
  }

  Future<bool> horarioDMAInternacional() async {
    ref.read(loaderProvider.notifier).showLoader();

    try {
      final HorarioDmaResponse response =
          await BolsappNegociacionService.horarioDMAInternacional();

      ref.read(loaderProvider.notifier).dismissLoader();

      if (response.data[0].codigo != 1) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar(response.data[0].estado, SnackbarType.info);
      }

      return response.data[0].codigo == 1 ? true : false;
    } on ServiceException catch (_) {
      ref.read(loaderProvider.notifier).dismissLoader();
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
      return false;
    }
  }

  onChangeValorInternacionalDetail(ValorInternacionalDetails details) {
    state = state.copyWith(
      valorInternationalDetails: () => details,
    );
  }

  getGraficoAreaNacionalData({
    required String valor,
    required String resolution,
  }) async {
    final DateTime fromDate;
    final DateTime toDate = DateTime.now();

    try {
      switch (resolution) {
        case "5m":
          resolution = "5";
          // Mostrar 6 meses (aproximadamente 0.5 año)
          fromDate = DateTime.now().subtract(const Duration(days: 182));
          break;
        case "15m":
          resolution = "15";
          // Mostrar 1 año
          fromDate = DateTime.now().subtract(const Duration(days: 365));
          break;
        case "1h":
          resolution = "60";
          // Mostrar 2 años
          fromDate = DateTime.now().subtract(const Duration(days: 730));
          break;
        case "4h":
          resolution = "240";
          // Mostrar 3 años
          fromDate = DateTime.now().subtract(const Duration(days: 1095));
          break;
        case "1d":
          resolution = "D";
          // Mostrar 5 años
          fromDate = DateTime.now().subtract(const Duration(days: 1825));
          break;
        default:
          resolution = "5";
          fromDate = DateTime.now().subtract(const Duration(days: 182));
          break;
      }
      final DataHistoryNacionalResponse response =
          await BolsappNegociacionService.getDataHistoryNacional(
        valor: valor,
        fromDate: DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").format(fromDate),
        toDate: DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").format(toDate),
        resolution: resolution,
      );

      if (response.valid) {
        final List<GraficoAreaData> graficoData = response.data.map((data) {
          return GraficoAreaData(
            timestamp: data.timestamp,
            value: data.close,
          );
        }).toList();

        state = state.copyWith(
          graficoAreaNacionalData: graficoData,
        );
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
  }

  getGraficoAreaInternacionalData({
    required String symbol,
    required String resolution,
  }) async {
    final DateTime fromDate;
    final DateTime toDate = DateTime.now();

    try {
      switch (resolution) {
        case "5m":
          resolution = "5";
          // Mostrar 6 meses (aproximadamente 0.5 año)
          fromDate = DateTime.now().subtract(const Duration(days: 182));
          break;
        case "15m":
          resolution = "15";
          // Mostrar 1 año
          fromDate = DateTime.now().subtract(const Duration(days: 365));
          break;
        case "1h":
          resolution = "60";
          // Mostrar 2 años
          fromDate = DateTime.now().subtract(const Duration(days: 730));
          break;
        case "4h":
          resolution = "240";
          // Mostrar 3 años
          fromDate = DateTime.now().subtract(const Duration(days: 1095));
          break;
        case "1d":
          resolution = "D";
          // Mostrar 5 años
          fromDate = DateTime.now().subtract(const Duration(days: 1825));
          break;
        default:
          resolution = "5";
          fromDate = DateTime.now().subtract(const Duration(days: 182));
          break;
      }
      final DataHistoryInternacionalResponse response =
          await BolsappNegociacionService.getDataHistoryInternacional(
        symbol: symbol,
        fromDate: fromDate.millisecondsSinceEpoch ~/ 1000,
        toDate: toDate.millisecondsSinceEpoch ~/ 1000,
        resolution: resolution,
      );

      final List<GraficoAreaData> graficoData =
          List.generate(response.c.length, (index) {
        return GraficoAreaData(
          timestamp:
              DateTime.fromMillisecondsSinceEpoch(response.t[index] * 1000),
          value: response.c[index],
        );
      });

      state = state.copyWith(
        graficoAreaInternacionalData: graficoData,
      );
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
  }

  getGraficoVelaInternacionalData({
    required String symbol,
    required String resolution,
  }) async {
    final DateTime fromDate;
    final DateTime toDate = DateTime.now();

    try {
      switch (resolution) {
        case "5m":
          resolution = "5";
          // Mostrar 6 meses (aproximadamente 0.5 año)
          fromDate = DateTime.now().subtract(const Duration(days: 182));
          break;
        case "15m":
          resolution = "15";
          // Mostrar 1 año
          fromDate = DateTime.now().subtract(const Duration(days: 365));
          break;
        case "1h":
          resolution = "60";
          // Mostrar 2 años
          fromDate = DateTime.now().subtract(const Duration(days: 730));
          break;
        case "4h":
          resolution = "240";
          // Mostrar 3 años
          fromDate = DateTime.now().subtract(const Duration(days: 1095));
          break;
        case "1d":
          resolution = "D";
          // Mostrar 5 años
          fromDate = DateTime.now().subtract(const Duration(days: 1825));
          break;
        default:
          resolution = "5";
          fromDate = DateTime.now().subtract(const Duration(days: 182));
          break;
      }
      final DataHistoryInternacionalResponse response =
          await BolsappNegociacionService.getDataHistoryInternacional(
        symbol: symbol,
        fromDate: fromDate.millisecondsSinceEpoch ~/ 1000,
        toDate: toDate.millisecondsSinceEpoch ~/ 1000,
        resolution: resolution,
      );

      final List<GraficoVelaData> graficoData =
          List.generate(response.c.length, (index) {
        return GraficoVelaData(
          timestamp:
              DateTime.fromMillisecondsSinceEpoch(response.t[index] * 1000),
          open: response.o[index],
          close: response.c[index],
          high: response.h[index],
          low: response.l[index],
        );
      });

      state = state.copyWith(
        graficoVelaInternacionalData: graficoData,
      );
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
  }

  getGraficoVelaNacionalData({
    required String valor,
    required String resolution,
  }) async {
    final DateTime fromDate;
    final DateTime toDate = DateTime.now();

    try {
      switch (resolution) {
        case "5m":
          resolution = "5";
          // Mostrar 6 meses (aproximadamente 0.5 año)
          fromDate = DateTime.now().subtract(const Duration(days: 182));
          break;
        case "15m":
          resolution = "15";
          // Mostrar 1 año
          fromDate = DateTime.now().subtract(const Duration(days: 365));
          break;
        case "1h":
          resolution = "60";
          // Mostrar 2 años
          fromDate = DateTime.now().subtract(const Duration(days: 730));
          break;
        case "4h":
          resolution = "240";
          // Mostrar 3 años
          fromDate = DateTime.now().subtract(const Duration(days: 1095));
          break;
        case "1d":
          resolution = "D";
          // Mostrar 5 años
          fromDate = DateTime.now().subtract(const Duration(days: 1825));
          break;
        default:
          resolution = "5";
          fromDate = DateTime.now().subtract(const Duration(days: 182));
          break;
      }
      final DataHistoryNacionalResponse response =
          await BolsappNegociacionService.getDataHistoryNacional(
        valor: valor,
        fromDate: fromDate.toIso8601String(),
        toDate: toDate.toIso8601String(),
        resolution: resolution,
      );

      if (response.valid) {
        final List<GraficoVelaData> graficoData = response.data.map((data) {
          return GraficoVelaData(
            timestamp: data.timestamp,
            open: data.open,
            close: data.close,
            high: data.high,
            low: data.low,
          );
        }).toList();

        state = state.copyWith(
          graficoVelaNacionalData: graficoData,
        );
      }
    } on ServiceException catch (e) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(e.message, SnackbarType.info);
    }
  }
}

enum TipoAccion { comprar, vender }

enum OrdenAccion { enviar, modificar }

class BolsappNegState {
  final String valorBuscadoLocal;
  final String valorBuscadoInternational;
  final List<ValorCorebit> valoresCorebitLocal;
  final List<ValorInternacional> valoresInternational;
  final ValorCorebit? valorCorebit;
  final ValorInternacional? valorInternational;
  final ValorInternacionalDetails? valorInternationalDetails;
  final IndicadorValorCorebit? indicadorValorCorebit;
  final TipoAccion? tipoAccion;
  final LineasProfundidad? lineasProfundidad;
  final List<OrdenHistorica> ordenesHistoricas;
  final NegociacionPrecio? negociacionPrecio;
  final List<NegociacionPrecio> negociacionPrecios;
  final TipoLineasProfundidad? mejorCompraItem;
  final TipoLineasProfundidad? mejorVentaItem;
  final String? cantidadOrden;
  final String? precioOrden;
  final double? comisiones;
  final double? valorInversion;
  final List<TipoVigencia> tiposVigencia;
  final TipoVigencia? tipoVigencia;
  final DateTime? fechaVencimiento;
  final List<OrdenVigente> ordenesVigentes;
  final OrdenAccion ordenAccion;
  final OrdenVigente? ordenVigente;
  final List<DateTime> diasFeriados;
  final int currentPageInternacional;
  final bool isLoadingMoreData;
  final List<GraficoAreaData> graficoAreaNacionalData;
  final List<GraficoAreaData> graficoAreaInternacionalData;
  final List<GraficoVelaData> graficoVelaInternacionalData;
  final List<GraficoVelaData> graficoVelaNacionalData;

  BolsappNegState({
    this.valorBuscadoLocal = '',
    this.valorBuscadoInternational = '',
    this.valoresCorebitLocal = const [],
    this.valoresInternational = const [],
    this.valorCorebit,
    this.valorInternational,
    this.valorInternationalDetails,
    this.indicadorValorCorebit,
    this.tipoAccion,
    this.lineasProfundidad,
    this.ordenesHistoricas = const [],
    this.negociacionPrecio,
    this.negociacionPrecios = const [],
    this.mejorCompraItem,
    this.mejorVentaItem,
    this.cantidadOrden,
    this.precioOrden,
    this.comisiones,
    this.valorInversion,
    this.tiposVigencia = const [],
    this.tipoVigencia,
    this.fechaVencimiento,
    this.ordenesVigentes = const [],
    this.ordenAccion = OrdenAccion.enviar,
    this.ordenVigente,
    this.diasFeriados = const [],
    this.currentPageInternacional = 1,
    this.isLoadingMoreData = false,
    this.graficoAreaNacionalData = const [],
    this.graficoAreaInternacionalData = const [],
    this.graficoVelaInternacionalData = const [],
    this.graficoVelaNacionalData = const [],
  });

  BolsappNegState copyWith({
    String? valorBuscadoLocal,
    String? valorBuscadoInternational,
    List<ValorCorebit>? valoresCorebitLocal,
    List<ValorInternacional>? valoresInternational,
    ValueGetter<ValorCorebit?>? valorCorebit,
    ValueGetter<ValorInternacional?>? valorInternational,
    ValueGetter<ValorInternacionalDetails?>? valorInternationalDetails,
    ValueGetter<IndicadorValorCorebit?>? indicadorValorCorebit,
    TipoAccion? tipoAccion,
    ValueGetter<LineasProfundidad?>? lineasProfundidad,
    ValueGetter<OrdenHistorica?>? ordenHistorica,
    List<OrdenHistorica>? ordenesHistoricas,
    ValueGetter<NegociacionPrecio?>? negociacionPrecio,
    List<NegociacionPrecio>? negociacionPrecios,
    ValueGetter<TipoLineasProfundidad?>? mejorCompraItem,
    ValueGetter<TipoLineasProfundidad?>? mejorVentaItem,
    String? cantidadOrden,
    String? precioOrden,
    double? comisiones,
    double? valorInversion,
    List<TipoVigencia>? tiposVigencia,
    ValueGetter<TipoVigencia?>? tipoVigencia,
    ValueGetter<DateTime?>? fechaVencimiento,
    List<OrdenVigente>? ordenesVigentes,
    OrdenAccion? ordenAccion,
    ValueGetter<OrdenVigente?>? ordenVigente,
    List<DateTime>? diasFeriados,
    int? currentPageInternacional,
    bool? isLoadingMoreData,
    List<GraficoAreaData>? graficoAreaNacionalData,
    List<GraficoAreaData>? graficoAreaInternacionalData,
    List<GraficoVelaData>? graficoVelaInternacionalData,
    List<GraficoVelaData>? graficoVelaNacionalData,
  }) =>
      BolsappNegState(
        valorBuscadoLocal: valorBuscadoLocal ?? this.valorBuscadoLocal,
        valorBuscadoInternational:
            valorBuscadoInternational ?? this.valorBuscadoInternational,
        valoresCorebitLocal: valoresCorebitLocal ?? this.valoresCorebitLocal,
        valoresInternational: valoresInternational ?? this.valoresInternational,
        valorCorebit: valorCorebit != null ? valorCorebit() : this.valorCorebit,
        valorInternational: valorInternational != null
            ? valorInternational()
            : this.valorInternational,
        valorInternationalDetails: valorInternationalDetails != null
            ? valorInternationalDetails()
            : this.valorInternationalDetails,
        indicadorValorCorebit: indicadorValorCorebit != null
            ? indicadorValorCorebit()
            : this.indicadorValorCorebit,
        mejorCompraItem:
            mejorCompraItem != null ? mejorCompraItem() : this.mejorCompraItem,
        mejorVentaItem:
            mejorVentaItem != null ? mejorVentaItem() : this.mejorVentaItem,
        tipoAccion: tipoAccion ?? this.tipoAccion,
        lineasProfundidad: lineasProfundidad != null
            ? lineasProfundidad()
            : this.lineasProfundidad,
        ordenesHistoricas: ordenesHistoricas ?? this.ordenesHistoricas,
        negociacionPrecio: negociacionPrecio != null
            ? negociacionPrecio()
            : this.negociacionPrecio,
        negociacionPrecios: negociacionPrecios ?? this.negociacionPrecios,
        cantidadOrden: cantidadOrden ?? this.cantidadOrden,
        precioOrden: precioOrden ?? this.precioOrden,
        comisiones: comisiones ?? this.comisiones,
        valorInversion: valorInversion ?? this.valorInversion,
        tipoVigencia: tipoVigencia != null ? tipoVigencia() : this.tipoVigencia,
        tiposVigencia: tiposVigencia ?? this.tiposVigencia,
        fechaVencimiento: fechaVencimiento != null
            ? fechaVencimiento()
            : this.fechaVencimiento,
        ordenesVigentes: ordenesVigentes ?? this.ordenesVigentes,
        ordenAccion: ordenAccion ?? this.ordenAccion,
        ordenVigente: ordenVigente != null ? ordenVigente() : this.ordenVigente,
        diasFeriados: diasFeriados ?? this.diasFeriados,
        currentPageInternacional:
            currentPageInternacional ?? this.currentPageInternacional,
        isLoadingMoreData: isLoadingMoreData ?? this.isLoadingMoreData,
        graficoAreaNacionalData:
            graficoAreaNacionalData ?? this.graficoAreaNacionalData,
        graficoAreaInternacionalData:
            graficoAreaInternacionalData ?? this.graficoAreaInternacionalData,
        graficoVelaInternacionalData:
            graficoVelaInternacionalData ?? this.graficoVelaInternacionalData,
        graficoVelaNacionalData:
            graficoVelaNacionalData ?? this.graficoVelaNacionalData,
      );
}
