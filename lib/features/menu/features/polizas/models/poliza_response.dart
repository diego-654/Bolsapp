class PolizasResponse {
  final int coderror;
  final bool success;
  final String? msg;
  final List<Poliza>? data;

  PolizasResponse({
    required this.coderror,
    required this.success,
    this.msg,
    this.data,
  });

  factory PolizasResponse.fromJson(Map<String, dynamic> json) =>
      PolizasResponse(
        coderror: json["coderror"],
        success: json["success"],
        msg: json["msg"],
        data: json["data"] == null
            ? []
            : List<Poliza>.from(json["data"]!.map((x) => Poliza.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "coderror": coderror,
        "success": success,
        "msg": msg,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Poliza {
  final String codigoCliente;
  final String nroPoliza;
  final String fechaRegistro;
  final String codigoTipoOperacion;
  final String tipoOperacion;
  final String valor;
  final String operacion;
  final String fechaEjecucion;
  final String moneda;
  final String montoTotal;

  Poliza({
    required this.codigoCliente,
    required this.nroPoliza,
    required this.fechaRegistro,
    required this.codigoTipoOperacion,
    required this.tipoOperacion,
    required this.valor,
    required this.operacion,
    required this.fechaEjecucion,
    required this.moneda,
    required this.montoTotal,
  });

  factory Poliza.fromJson(Map<String, dynamic> json) => Poliza(
        codigoCliente: json["codigoCliente"],
        nroPoliza: json["nroPoliza"],
        fechaRegistro: json["fechaRegistro"],
        codigoTipoOperacion: json["codigoTipoOperacion"],
        tipoOperacion: json["tipoOperacion"],
        valor: json["valor"],
        operacion: json["operacion"],
        fechaEjecucion: json["fechaEjecucion"],
        moneda: json["moneda"],
        montoTotal: json["montoTotal"],
      );

  Map<String, dynamic> toJson() => {
        "codigoCliente": codigoCliente,
        "nroPoliza": nroPoliza,
        "fechaRegistro": fechaRegistro,
        "codigoTipoOperacion": codigoTipoOperacion,
        "tipoOperacion": tipoOperacion,
        "valor": valor,
        "operacion": operacion,
        "fechaEjecucion": fechaEjecucion,
        "moneda": moneda,
        "montoTotal": montoTotal,
      };
}
