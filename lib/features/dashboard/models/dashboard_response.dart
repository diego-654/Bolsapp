class DashboardResponse {
  final bool success;
  final int coderror;
  final DataDashboard data;

  DashboardResponse({
    required this.success,
    required this.coderror,
    required this.data,
  });

  factory DashboardResponse.fromJson(Map<String, dynamic> json) =>
      DashboardResponse(
        success: json["success"],
        coderror: json["coderror"],
        data: DataDashboard.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "coderror": coderror,
        "data": data.toJson(),
      };
}

class DataDashboard {
  final String codigoCliente;
  final Acciones acciones;
  final Acciones cuentaCorriente;
  final Acciones fondos;
  final Acciones rentaFija;
  final Acciones montoAcreedor;
  final Acciones montoDeudor;
  final Inversiones inversiones;
  final Acciones saldoDisponible;
  final String totalSoles;
  final String totalDolares;
  final double tipoCambio;

  DataDashboard({
    required this.codigoCliente,
    required this.acciones,
    required this.cuentaCorriente,
    required this.fondos,
    required this.rentaFija,
    required this.montoAcreedor,
    required this.montoDeudor,
    required this.inversiones,
    required this.saldoDisponible,
    required this.totalSoles,
    required this.totalDolares,
    required this.tipoCambio,
  });

  factory DataDashboard.fromJson(Map<String, dynamic> json) => DataDashboard(
        codigoCliente: json["codigo_cliente"],
        acciones: Acciones.fromJson(json["acciones"]),
        cuentaCorriente: Acciones.fromJson(json["cuenta_corriente"]),
        fondos: Acciones.fromJson(json["fondos"]),
        rentaFija: Acciones.fromJson(json["renta_fija"]),
        montoAcreedor: Acciones.fromJson(json["monto_acreedor"]),
        montoDeudor: Acciones.fromJson(json["monto_deudor"]),
        inversiones: Inversiones.fromJson(json["inversiones"]),
        saldoDisponible: Acciones.fromJson(json["saldo_disponible"]),
        totalSoles: json["total_soles"],
        totalDolares: json["total_dolares"],
        tipoCambio: json["tipo_cambio"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "codigo_cliente": codigoCliente,
        "acciones": acciones.toJson(),
        "cuenta_corriente": cuentaCorriente.toJson(),
        "fondos": fondos.toJson(),
        "renta_fija": rentaFija.toJson(),
        "monto_acreedor": montoAcreedor.toJson(),
        "monto_deudor": montoDeudor.toJson(),
        "inversiones": inversiones.toJson(),
        "saldo_disponible": saldoDisponible.toJson(),
        "total_soles": totalSoles,
        "total_dolares": totalDolares,
        "tipo_cambio": tipoCambio,
      };
}

class Acciones {
  final String sol;
  final String usd;
  final String porcentajeSoles;
  final String porcentajeDolares;

  Acciones({
    required this.sol,
    required this.usd,
    required this.porcentajeSoles,
    required this.porcentajeDolares,
  });

  factory Acciones.fromJson(Map<String, dynamic> json) => Acciones(
        sol: json["SOL"],
        usd: json["USD"],
        porcentajeSoles: json["porcentaje_soles"],
        porcentajeDolares: json["porcentaje_dolares"],
      );

  Map<String, dynamic> toJson() => {
        "SOL": sol,
        "USD": usd,
        "porcentaje_soles": porcentajeSoles,
        "porcentaje_dolares": porcentajeDolares,
      };
}

class Inversiones {
  final String sol;
  final String usd;

  Inversiones({
    required this.sol,
    required this.usd,
  });

  factory Inversiones.fromJson(Map<String, dynamic> json) => Inversiones(
        sol: json["SOL"],
        usd: json["USD"],
      );

  Map<String, dynamic> toJson() => {
        "SOL": sol,
        "USD": usd,
      };
}
