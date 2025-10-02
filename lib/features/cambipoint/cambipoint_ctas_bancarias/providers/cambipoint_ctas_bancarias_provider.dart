import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/models/cambipoint_ctas_bancarias_model.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';

final cambipointCtasBancariasProvider = StateNotifierProvider<
    CambipointCtaBancariaNotifier, CambipointCtaBancariaState>((ref) {
  return CambipointCtaBancariaNotifier(ref);
});

class CambipointCtaBancariaNotifier
    extends StateNotifier<CambipointCtaBancariaState> {
  CambipointCtaBancariaNotifier(this.ref) : super(CambipointCtaBancariaState());
  final Ref ref;

  initData() {
    state = state.copyWith(
      bancoSeleccionado: () => null,
      tipoCuentaSeleccionado: () => null,
      tipoMonedaSeleccionado: () => null,
      nroCuenta: '',
      banco: '',
      tipoCuenta: '',
      tipoMoneda: '',
    );
  }

  addCtaBancaria(CuentaBancaria ctaBancaria) {
    state = state.copyWith(
      ctasBancarias: [...state.ctasBancarias, ctaBancaria],
    );
  }

  selectCtaBancaria(CuentaBancaria ctaBancaria) {
    state = state.copyWith(
      ctaBancariaSeleccionada: () => ctaBancaria,
    );
  }

  selectBanco(Banco banco) {
    state = state.copyWith(
      bancoSeleccionado: () => banco,
      banco: banco.nombre,
    );
  }

  selectTipoCuenta(TipoCuenta tipoCuenta) {
    state = state.copyWith(
      tipoCuentaSeleccionado: () => tipoCuenta,
      tipoCuenta: tipoCuenta.nombre,
    );
  }

  selectTipoMoneda(TipoMoneda tipoMoneda) {
    state = state.copyWith(
      tipoMonedaSeleccionado: () => tipoMoneda,
      tipoMoneda: tipoMoneda.nombre,
    );
  }

  changeNroCuenta(String nroCuenta) {
    state = state.copyWith(
      nroCuenta: nroCuenta,
    );
  }

  eliminarCtaBancaria(CuentaBancaria ctaBancaria) {
    state = state.copyWith(
      ctasBancarias:
          state.ctasBancarias.where((cta) => cta != ctaBancaria).toList(),
    );
  }

  selectEstadoFilter(Estado estado) {
    state = state.copyWith(estadoFilterSeleccionado: () => estado);
  }

  selectTipoMonedaFilter(TipoMoneda tipoMoneda) {
    state = state.copyWith(tipoMonedaFilterSeleccionado: () => tipoMoneda);
  }

  selectBancoFilter(Banco banco) {
    state = state.copyWith(bancoFilterSeleccionado: () => banco);
  }

  clearBancoFilter() {
    state = state.copyWith(bancoFilterSeleccionado: () => null);
  }

  clearTipoMonedaFilter() {
    state = state.copyWith(tipoMonedaFilterSeleccionado: () => null);
  }

  clearEstadoFilter() {
    state = state.copyWith(estadoFilterSeleccionado: () => null);
  }

  List<CuentaBancaria> getCtasBancariasFiltradas() {
    return state.ctasBancarias.where((cta) {
      final bool cumpleBanco = state.bancoFilterSeleccionado == null ||
          cta.banco == state.bancoFilterSeleccionado;
      final bool cumpleEstado = state.estadoFilterSeleccionado == null ||
          cta.estado == state.estadoFilterSeleccionado;
      final bool cumpleTipoMoneda =
          state.tipoMonedaFilterSeleccionado == null ||
              cta.tipoCambio == state.tipoMonedaFilterSeleccionado!.nombre;

      return cumpleBanco && cumpleEstado && cumpleTipoMoneda;
    }).toList();
  }
}

class CambipointCtaBancariaState {
  final List<CuentaBancaria> ctasBancarias;
  final CuentaBancaria? ctaBancariaSeleccionada;
  final Banco? bancoSeleccionado;
  final TipoCuenta? tipoCuentaSeleccionado;
  final TipoMoneda? tipoMonedaSeleccionado;
  final Estado? estadoFilterSeleccionado;
  final TipoMoneda? tipoMonedaFilterSeleccionado;
  final Banco? bancoFilterSeleccionado;
  final String nroCuenta;
  final String banco;
  final String tipoCuenta;
  final String tipoMoneda;

  CambipointCtaBancariaState({
    this.ctasBancarias = const [],
    this.ctaBancariaSeleccionada,
    this.bancoSeleccionado,
    this.tipoCuentaSeleccionado,
    this.tipoMonedaSeleccionado,
    this.estadoFilterSeleccionado,
    this.tipoMonedaFilterSeleccionado,
    this.bancoFilterSeleccionado,
    this.nroCuenta = '',
    this.banco = '',
    this.tipoCuenta = '',
    this.tipoMoneda = '',
  });

  List<Banco> get bancos {
    return [
      Banco(
        id: '1',
        nombre: 'Banco BCP',
        icono: 'assets/icons/bcp_logo.png',
      ),
      Banco(
        id: '2',
        nombre: 'Banco Interbank',
        icono: 'assets/icons/interbank_logo.png',
      ),
      Banco(
        id: '3',
        nombre: 'BBVA',
        icono: 'assets/icons/bbva_logo.png',
      ),
      Banco(
        id: '4',
        nombre: 'Scotiabank',
        icono: 'assets/icons/scotiabank_logo.png',
      ),
      Banco(
        id: '5',
        nombre: 'Alfin',
        icono: 'assets/icons/alfin_logo.png',
      ),
    ];
  }

  List<TipoCuenta> get tiposCuenta {
    return [
      TipoCuenta(
        id: '1',
        nombre: 'Cuenta de ahorros',
      ),
      TipoCuenta(
        id: '2',
        nombre: 'Cuenta corriente',
      ),
    ];
  }

  List<TipoMoneda> get tiposMoneda {
    return [
      TipoMoneda(
        id: '1',
        nombre: 'Soles',
      ),
      TipoMoneda(
        id: '2',
        nombre: 'Dólares',
      ),
    ];
  }

  List<Banco> get filtrosBanco {
    return [
      Banco(
        id: '1',
        nombre: 'Banco BCP',
        icono: 'assets/icons/bcp_logo.png',
      ),
      Banco(
        id: '2',
        nombre: 'Banco Interbank',
        icono: 'assets/icons/interbank_logo.png',
      ),
      Banco(
        id: '3',
        nombre: 'BBVA',
        icono: 'assets/icons/bbva_logo.png',
      ),
      Banco(
        id: '4',
        nombre: 'Scotiabank',
        icono: 'assets/icons/scotiabank_logo.png',
      ),
      Banco(
        id: '5',
        nombre: 'Alfin',
        icono: 'assets/icons/alfin_logo.png',
      ),
    ];
  }

  List<TipoMoneda> get filtrosTipoMoneda {
    return [
      TipoMoneda(
        id: '1',
        nombre: 'Soles',
      ),
      TipoMoneda(
        id: '2',
        nombre: 'Dólares',
      ),
    ];
  }

  List<Estado> filtrosEstado = [
    Estado(
      id: '1',
      nombre: 'En validación',
      colorDarkMode: AppColors.filtroCta1,
      colorLightMode: AppColors.filtroCta2,
    ),
    Estado(
      id: '2',
      nombre: 'Validado',
      colorDarkMode: AppColors.filtroCta3,
      colorLightMode: AppColors.filtroCta4,
    ),
    Estado(
      id: '3',
      nombre: 'Rechazado',
      colorDarkMode: AppColors.filtroCta5,
      colorLightMode: AppColors.filtroCta6,
    ),
  ];

  CambipointCtaBancariaState copyWith({
    List<CuentaBancaria>? ctasBancarias,
    ValueGetter<CuentaBancaria?>? ctaBancariaSeleccionada,
    ValueGetter<Banco?>? bancoSeleccionado,
    ValueGetter<TipoCuenta?>? tipoCuentaSeleccionado,
    ValueGetter<TipoMoneda?>? tipoMonedaSeleccionado,
    ValueGetter<Estado?>? estadoFilterSeleccionado,
    ValueGetter<TipoMoneda?>? tipoMonedaFilterSeleccionado,
    ValueGetter<Banco?>? bancoFilterSeleccionado,
    String? nroCuenta,
    String? banco,
    String? tipoCuenta,
    String? tipoMoneda,
  }) {
    return CambipointCtaBancariaState(
      ctasBancarias: ctasBancarias ?? this.ctasBancarias,
      ctaBancariaSeleccionada: ctaBancariaSeleccionada != null
          ? ctaBancariaSeleccionada()
          : this.ctaBancariaSeleccionada,
      bancoSeleccionado: bancoSeleccionado != null
          ? bancoSeleccionado()
          : this.bancoSeleccionado,
      tipoCuentaSeleccionado: tipoCuentaSeleccionado != null
          ? tipoCuentaSeleccionado()
          : this.tipoCuentaSeleccionado,
      tipoMonedaSeleccionado: tipoMonedaSeleccionado != null
          ? tipoMonedaSeleccionado()
          : this.tipoMonedaSeleccionado,
      nroCuenta: nroCuenta ?? this.nroCuenta,
      banco: banco ?? this.banco,
      tipoCuenta: tipoCuenta ?? this.tipoCuenta,
      tipoMoneda: tipoMoneda ?? this.tipoMoneda,
      estadoFilterSeleccionado: estadoFilterSeleccionado != null
          ? estadoFilterSeleccionado()
          : this.estadoFilterSeleccionado,
      tipoMonedaFilterSeleccionado: tipoMonedaFilterSeleccionado != null
          ? tipoMonedaFilterSeleccionado()
          : this.tipoMonedaFilterSeleccionado,
      bancoFilterSeleccionado: bancoFilterSeleccionado != null
          ? bancoFilterSeleccionado()
          : this.bancoFilterSeleccionado,
    );
  }
}

class Banco {
  final String id;
  final String nombre;
  final String icono;

  Banco({
    required this.id,
    required this.nombre,
    required this.icono,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Banco && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class TipoCuenta {
  final String id;
  final String nombre;

  TipoCuenta({
    required this.id,
    required this.nombre,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TipoCuenta && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class TipoMoneda {
  final String id;
  final String nombre;

  TipoMoneda({
    required this.id,
    required this.nombre,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TipoMoneda && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
