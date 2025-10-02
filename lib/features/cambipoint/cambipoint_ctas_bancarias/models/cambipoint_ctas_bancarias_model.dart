import 'package:sab_bolsapp/features/cambipoint/cambipoint_ctas_bancarias/providers/cambipoint_ctas_bancarias_provider.dart';
import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/providers/cambipoint_operaciones_provider.dart';

class CuentaBancaria {
  final String id;
  final String clienteNombre;
  final String cuentaNombre;
  final String nroCuenta;
  final String cuentaIcono;
  final String tipoCambio;
  final Estado estado;
  final Banco banco;

  CuentaBancaria({
    required this.id,
    required this.clienteNombre,
    required this.cuentaNombre,
    required this.nroCuenta,
    required this.cuentaIcono,
    required this.tipoCambio,
    required this.estado,
    required this.banco,
  });
}