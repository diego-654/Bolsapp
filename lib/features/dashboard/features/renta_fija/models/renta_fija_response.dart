class RentaFijaResponse {
  final int coderror;
  final String? msg;
  final bool success;
  final RentaFijaData? data;

  RentaFijaResponse({
    required this.coderror,
    this.msg,
    required this.success,
    this.data,
  });

  factory RentaFijaResponse.fromJson(Map<String, dynamic> json) =>
      RentaFijaResponse(
        coderror: json["coderror"],
        msg: json["msg"],
        success: json["success"],
        data:
            json["data"] == null ? null : RentaFijaData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "coderror": coderror,
        "msg": msg,
        "success": success,
        "data": data?.toJson(),
      };
}

class RentaFijaData {
  final List<Cuenta> cuentas;
  final String total;

  RentaFijaData({
    required this.cuentas,
    required this.total,
  });

  factory RentaFijaData.fromJson(Map<String, dynamic> json) => RentaFijaData(
        cuentas:
            List<Cuenta>.from(json["cuentas"].map((x) => Cuenta.fromJson(x))),
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "cuentas": List<dynamic>.from(cuentas.map((x) => x.toJson())),
        "total": total,
      };
}

class Cuenta {
  final String aceptante;
  final String fechaVencimiento;
  final String diasVencimiento;
  final String poliza;
  final String valorCupones;
  final String pais;
  final String tipoDocumento;
  final String valorFuturo;
  final String codigoInversion;
  final String fechaCompra;
  final String valorInvertido;
  final String moneda;
  final String rendimientoAnual;
  final String valorActual;
  final String emisor;

  Cuenta({
    required this.aceptante,
    required this.fechaVencimiento,
    required this.diasVencimiento,
    required this.poliza,
    required this.valorCupones,
    required this.pais,
    required this.tipoDocumento,
    required this.valorFuturo,
    required this.codigoInversion,
    required this.fechaCompra,
    required this.valorInvertido,
    required this.moneda,
    required this.rendimientoAnual,
    required this.valorActual,
    required this.emisor,
  });

  factory Cuenta.fromJson(Map<String, dynamic> json) => Cuenta(
        aceptante: json["aceptante"],
        fechaVencimiento: json["fecha_vencimiento"],
        diasVencimiento: json["dias_vencimiento"],
        poliza: json["poliza"],
        valorCupones: json["valor_cupones"],
        pais: json["pais"],
        tipoDocumento: json["tipo_documento"],
        valorFuturo: json["valor_futuro"],
        codigoInversion: json["codigo_inversion"],
        fechaCompra: json["fecha_compra"],
        valorInvertido: json["valor_invertido"],
        moneda: json["moneda"],
        rendimientoAnual: json["rendimiento_anual"],
        valorActual: json["valor_actual"],
        emisor: json["emisor"],
      );

  Map<String, dynamic> toJson() => {
        "aceptante": aceptante,
        "fecha_vencimiento": fechaVencimiento,
        "dias_vencimiento": diasVencimiento,
        "poliza": poliza,
        "valor_cupones": valorCupones,
        "pais": pais,
        "tipo_documento": tipoDocumento,
        "valor_futuro": valorFuturo,
        "codigo_inversion": codigoInversion,
        "fecha_compra": fechaCompra,
        "valor_invertido": valorInvertido,
        "moneda": moneda,
        "rendimiento_anual": rendimientoAnual,
        "valor_actual": valorActual,
        "emisor": emisor,
      };
}
