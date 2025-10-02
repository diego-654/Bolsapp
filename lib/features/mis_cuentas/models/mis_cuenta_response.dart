class MisCuentasResponse {
  final bool success;
  final int coderror;
  final MisCuentasData? data;
  final String? msg;

  MisCuentasResponse({
    required this.success,
    required this.coderror,
    this.data,
    this.msg,
  });

  factory MisCuentasResponse.fromJson(Map<String, dynamic> json) =>
      MisCuentasResponse(
        success: json["success"],
        coderror: json["coderror"],
        data:
            json["data"] == null ? null : MisCuentasData.fromJson(json["data"]),
        msg: json["msg"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "coderror": coderror,
        "data": data?.toJson(),
        "msg": msg,
      };
}

class MisCuentasData {
  final Detalle detalle;
  final List<Movimiento> movimientos;
  final String codigoCliente;

  MisCuentasData({
    required this.detalle,
    required this.movimientos,
    required this.codigoCliente,
  });

  factory MisCuentasData.fromJson(Map<String, dynamic> json) => MisCuentasData(
        detalle: Detalle.fromJson(json["detalle"]),
        movimientos: List<Movimiento>.from(
            json["cuentas"].map((x) => Movimiento.fromJson(x))),
        codigoCliente: json["codigo_cliente"],
      );

  Map<String, dynamic> toJson() => {
        "detalle": detalle.toJson(),
        "cuentas": List<dynamic>.from(movimientos.map((x) => x.toJson())),
        "codigo_cliente": codigoCliente,
      };
}

class Movimiento {
  final String monto;
  final String transaccionDesc;
  final String concepto;
  final String fechaMovimiento;
  final String moneda;
  final String saldo;
  final String referencia;

  Movimiento({
    required this.monto,
    required this.transaccionDesc,
    required this.concepto,
    required this.fechaMovimiento,
    required this.moneda,
    required this.saldo,
    required this.referencia,
  });

  factory Movimiento.fromJson(Map<String, dynamic> json) => Movimiento(
        monto: json["monto"],
        transaccionDesc: json["transaccion_desc"],
        concepto: json["concepto"],
        fechaMovimiento: json["fecha_movimiento"],
        moneda: json["moneda"],
        saldo: json["saldo"],
        referencia: json["referencia"],
      );

  Map<String, dynamic> toJson() => {
        "monto": monto,
        "transaccion_desc": transaccionDesc,
        "concepto": concepto,
        "fecha_movimiento": fechaMovimiento,
        "moneda": moneda,
        "saldo": saldo,
        "referencia": referencia,
      };
}

class Detalle {
  final String lineaCredito;
  final String saldoContable;
  final String saldoDisponible;
  final String saldoDiferido;
  final String saldoCheques;

  Detalle({
    required this.lineaCredito,
    required this.saldoContable,
    required this.saldoDisponible,
    required this.saldoDiferido,
    required this.saldoCheques,
  });

  factory Detalle.fromJson(Map<String, dynamic> json) => Detalle(
        lineaCredito: json["linea_credito"],
        saldoContable: json["saldo_contable"],
        saldoDisponible: json["saldo_disponible"],
        saldoDiferido: json["saldo_diferido"],
        saldoCheques: json["saldo_cheques"],
      );

  Map<String, dynamic> toJson() => {
        "linea_credito": lineaCredito,
        "saldo_contable": saldoContable,
        "saldo_disponible": saldoDisponible,
        "saldo_diferido": saldoDiferido,
        "saldo_cheques": saldoCheques,
      };
}
