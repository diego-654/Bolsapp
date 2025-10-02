import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/config/router/app_router.dart';
import 'package:sab_bolsapp/constants/storage_keys.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/buscar_pass_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/find_cartera_val_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/find_saldo_dinero_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/indice_evolucion_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/listado_valores_local_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/login_corebit_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/models/terminos_bolsapp_response.dart';
import 'package:sab_bolsapp/features/bolsapp/bolsapp_inicio/services/bolsapp_inicio_service.dart';
import 'package:sab_bolsapp/features/external/login/providers/login_provider.dart';
import 'package:sab_bolsapp/features/external/login/services/auth_service.dart';
import 'package:sab_bolsapp/features/shared/models/service_exception.dart';
import 'package:sab_bolsapp/features/shared/models/user_storage.dart';
import 'package:sab_bolsapp/features/shared/providers/snackbar_provider.dart';
import 'package:sab_bolsapp/features/shared/services/storage_service.dart';

import 'package:sab_bolsapp/features/portafolios/model/portafolios_response.dart';
import 'package:sab_bolsapp/features/portafolios/services/portafolios_service.dart';

final bolsappInicioProvider =
    StateNotifierProvider<BolsappInicioNotifier, BolsappInicioState>((ref) {
  return BolsappInicioNotifier(ref);
});

class BolsappInicioNotifier extends StateNotifier<BolsappInicioState> {
  BolsappInicioNotifier(this.ref) : super(BolsappInicioState());
  final Ref ref;

  initData() {
    state = state.copyWith(
        monedaSaldo: MonedaSaldo.soles,
        indiceBVLcantidad: 5,
        textoTerm:
            'El cliente reconoce haber suscrito un Contrato de Acceso Directo al Mercado con Grupo Coril Sociedad Agente de Bolsa S.A. (Coril SAB), sujetándose a las disposiciones establecidas en el mismo, a la Política de Clientes de Coril SAB, al TUO de Ley del Mercado de Valores, Decreto Supremo N° 093-2002-EF y a las disposiciones reglamentarias emitidas por la Superintendencia del Mercado de Valores. Asimismo, el cliente declara conocer el funcionamiento y costos relacionados  al ADM, su exclusividad de uso así como los riesgos que implica la negociación a través de sistemas de generación automática de órdenes, reconociendo que las órdenes que ingrese a través del ADM serán transmitidas de manera directa al sistema de negociación de la Bolsa de Valores de Lima (BVL) por lo que una vez ingresadas no podrán ser canceladas o modificadas. Por tanto, el cliente reconoce que ha revisado la orden de manera previa a su ingreso por ADM, siendo de su entera responsabilidad la información que ingrese en la misma.',
        valoresCorebit: []);
  }

  Future<void> getTermBolsapp() async {
    try {
      final TerminosBolsappResponse response =
          await BolsappInicioService.getTermBolsapp();

      if (response.success) {
        state = state.copyWith(
          textoTerm: response.data[0].descripcion,
        );
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar(_.message, SnackbarType.info);
    }
  }

  Future<void> buscarPass() async {
    final UserStorage? usuario = await AuthService.getUserStorage();
    final String? numeroDocumento = usuario?.numeroDocumento;
    final Portafolio? portafolio = await PortafoliosService().getPortafolio();
    // Convierte el código del portafolio a String
    final String codigoCliente = portafolio?.codigoSab.toString() ?? '';
    //// print('El valor de codigoCliente es: $codigoCliente');
    final BuscarPassResponse response = await BolsappInicioService.buscarPass(
        numeroDocumento: numeroDocumento ?? '', codigoCliente: codigoCliente);
    if (response.success) {
      state = state.copyWith(pass: response.pass, ccli01: response.codigo);
    }
  }

  Future<void> loginCorebit() async {
    final UserStorage? usuario = await AuthService.getUserStorage();

    final String? numeroDocumento = usuario?.numeroDocumento;

    final LoginCorebitResponse response =
        await BolsappInicioService.loginCorebit(
            username: numeroDocumento ?? '',
            password: state.pass,
            ccli01: state.ccli01);
    // // print('ccli01: ${state.ccli01}'); // Aquí imprimimos el valor de ccli01

    if (response.valid) {
      state = state.copyWith(tipoCambio: response.data.tc);
      await StorageService.set<String>(
        StorageKeys.tokenCorebit,
        response.data.token,
      );
      await StorageService.set<Map<String, dynamic>>(
        StorageKeys.infoLoginCorebit,
        response.data.toJson(),
      );
    }
  }

  Future<void> getListadoValores() async {
    try {
      final ListadoValoresLocalResponse response =
          await BolsappInicioService.getListadoValoresLocal(
              valor: 0, tipoBusqueda: 'T');

      if (response.valid) {
        List<ValorCorebit> valores = response.data;

        valores.sort((a, b) => b.variacion.compareTo(a.variacion));

        List<ValorCorebit> top5 = valores.take(5).toList();

        List<ValorCorebit> bottom5 = valores.reversed.take(5).toList();

        List<ValorCorebit> combined = top5 + bottom5;

        state = state.copyWith(
          valoresCorebit: combined,
        );
      }
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
    }
  }

  Future<void> findSaldoDinero() async {
    // print('obtenierndo saldo');
    try {
      final FindSaldoDineroResponse response =
          await BolsappInicioService.getSaldoDinero(
              codigoCliente: state.ccli01);

      state = state.copyWith(
        saldoDinero: () => response.objeto[0],
      );
    } on ServiceException catch (_) {
      final bool haOcurridoError = ref.read(loginProvider).errorSaldoOcurrido;
      if (!haOcurridoError) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar('Error', SnackbarType.info);
        ref.read(loginProvider.notifier).changeErrorSaldoOcurrido();
      }
    }
  }

  Future<void> findCarteraVal() async {
    try {
      final FindCarteraValResponse response =
          await BolsappInicioService.findCarteraValCustodio(
              codigoCliente: state.ccli01);
      List<ValorCartera> valoresCartera = response.objeto;

      valoresCartera.sort((a, b) {
        double aValue = double.parse(a.accionesxprecioSoles);
        double bValue = double.parse(b.accionesxprecioSoles);
        return bValue.compareTo(aValue); // Ordenar de mayor a menor
      });

      state = state.copyWith(
        valorCarteraSoles: response.objeto[0].sumaCarteraSoles.toString(),
        valorCarteraDolares: response.objeto[0].sumaTotalDolares.toString(),
        valoresCartera: valoresCartera.take(3).toList(),
      );
    } on ServiceException catch (e) {
      final bool haOcurridoError = ref.read(loginProvider).errorCarteraOcurrido;
      if (!haOcurridoError) {
        ref
            .read(snackbarProvider.notifier)
            .showSnackbar(e.message, SnackbarType.info);
        ref.read(loginProvider.notifier).changeErrorCarteraOcurrido();
      }
    }
  }

  Future<void> indicesEvolucion() async {
    try {
      final IndiceEvolucionResponse response =
          await BolsappInicioService.indiceSPBVL(
              cantidad: state.indiceBVLcantidad);

      await StorageService.set<List<IndiceBVL>>(
        StorageKeys.indicesBVL,
        response.data,
      );

      state = state.copyWith(
        indicesBVL: response.data,
      );
    } on ServiceException catch (_) {
      final indicesBvl =
          await StorageService.get<List<IndiceBVL>>(StorageKeys.indicesBVL);
      state = state.copyWith(
        indicesBVL: indicesBvl,
      );
    }
  }

  changeIndiceBVLCantidad({int? cantidad}) {
    state = state.copyWith(indiceBVLcantidad: cantidad);
    indicesEvolucion();
  }

  Future<void> funcionHome() async {
    // print('obtenierndo saldo y cartera');
    try {
      await Future.wait([
        findSaldoDinero(),
        findCarteraVal(),
      ]);
    } on ServiceException catch (_) {
      // ref
      //     .read(snackbarProvider.notifier)
      //     .showSnackbar('Error', SnackbarType.info);
    }
  }

  Future<void> funcionEspera() async {
    try {
      await buscarPass();
      // // print('paso 1');
      await loginCorebit();
      // // print('paso 2');

      await Future.wait([
        // getTermBolsapp(),
        getListadoValores(),
        // findSaldoDinero(),
        // findCarteraVal(),
        indicesEvolucion(),
      ]);

      AppRouter.go('/bolsapp-home');
    } on ServiceException catch (_) {
      ref
          .read(snackbarProvider.notifier)
          .showSnackbar('Error', SnackbarType.info);
      AppRouter.pop('');
    }
  }

  changeMonedaSaldo(MonedaSaldo monedaSaldo) {
    state = state.copyWith(monedaSaldo: monedaSaldo);
  }

  changeModoCambio(ModoCambio modoCambio) {
    state = state.copyWith(modoCambio: modoCambio);
  }
}

class PortafolioState {
  final List<Portafolio> portafolios;
  final Portafolio? portafolio;
  final bool bolsappHabilitado;

  PortafolioState({
    this.portafolios = const [],
    this.portafolio,
    this.bolsappHabilitado = true,
  });

  PortafolioState copyWith(
          {List<Portafolio>? portafolios,
          ValueGetter<Portafolio?>? portafolio,
          bool? bolsappHabilitado}) =>
      PortafolioState(
        portafolios: portafolios ?? this.portafolios,
        portafolio: portafolio != null ? portafolio() : this.portafolio,
        bolsappHabilitado: bolsappHabilitado ?? this.bolsappHabilitado,
      );
}

enum MonedaSaldo { soles, dolares }

enum ModoCambio { local, internacional }

class BolsappInicioState {
  final String textoTerm;
  final String pass;
  final String ccli01;
  final String tipoCambio;
  final List<ValorCorebit> valoresCorebit;
  final MonedaSaldo monedaSaldo;
  final ModoCambio modoCambio;
  final SaldoDinero? saldoDinero;
  final String valorCarteraSoles;
  final String valorCarteraDolares;
  final List<ValorCartera> valoresCartera;
  final List<IndiceBVL> indicesBVL;
  final List<IndiceBVL> indicesBVLBackup;
  final int indiceBVLcantidad;

  BolsappInicioState({
    this.textoTerm = '',
    this.pass = '',
    this.ccli01 = '',
    this.tipoCambio = '',
    this.valoresCorebit = const [],
    this.monedaSaldo = MonedaSaldo.soles,
    this.modoCambio = ModoCambio.local,
    this.saldoDinero,
    this.valorCarteraSoles = '',
    this.valorCarteraDolares = '',
    this.valoresCartera = const [],
    this.indicesBVL = const [],
    this.indicesBVLBackup = const [],
    this.indiceBVLcantidad = 5,
  });

  BolsappInicioState copyWith({
    String? textoTerm,
    String? pass,
    String? ccli01,
    String? tipoCambio,
    List<ValorCorebit>? valoresCorebit,
    MonedaSaldo? monedaSaldo,
    ModoCambio? modoCambio,
    ValueGetter<SaldoDinero?>? saldoDinero,
    String? valorCarteraSoles,
    String? valorCarteraDolares,
    List<ValorCartera>? valoresCartera,
    List<IndiceBVL>? indicesBVL,
    int? indiceBVLcantidad,
  }) =>
      BolsappInicioState(
        textoTerm: textoTerm ?? this.textoTerm,
        pass: pass ?? this.pass,
        ccli01: ccli01 ?? this.ccli01,
        tipoCambio: tipoCambio ?? this.tipoCambio,
        valoresCorebit: valoresCorebit ?? this.valoresCorebit,
        monedaSaldo: monedaSaldo ?? this.monedaSaldo,
        modoCambio: modoCambio ?? this.modoCambio,
        saldoDinero: saldoDinero != null ? saldoDinero() : this.saldoDinero,
        valorCarteraSoles: valorCarteraSoles ?? this.valorCarteraSoles,
        valorCarteraDolares: valorCarteraDolares ?? this.valorCarteraDolares,
        valoresCartera: valoresCartera ?? this.valoresCartera,
        indicesBVL: indicesBVL ?? this.indicesBVL,
        indiceBVLcantidad: indiceBVLcantidad ?? this.indiceBVLcantidad,
      );
}
