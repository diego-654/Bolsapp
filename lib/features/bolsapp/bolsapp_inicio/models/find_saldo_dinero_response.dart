class FindSaldoDineroResponse {
  final String codigo;
  final List<SaldoDinero> objeto;
  final String mensaje;

  FindSaldoDineroResponse({
    required this.codigo,
    required this.objeto,
    required this.mensaje,
  });

  factory FindSaldoDineroResponse.fromJson(Map<String, dynamic> json) =>
      FindSaldoDineroResponse(
        codigo: json["codigo"],
        objeto:
            List<SaldoDinero>.from(json["objeto"].map((x) => SaldoDinero.fromJson(x))),
        mensaje: json["mensaje"],
      );

  Map<String, dynamic> toJson() => {
        "codigo": codigo,
        "objeto": List<dynamic>.from(objeto.map((x) => x.toJson())),
        "mensaje": mensaje,
      };
}

class SaldoDinero {
  final String limiteoperativosoles;
  final String limiteoperativodolares;
  final String saldosol;
  final String saldodol;
  final String tc;
  final String ccli01;
  final String fcierre;

  SaldoDinero({
    required this.limiteoperativosoles,
    required this.limiteoperativodolares,
    required this.saldosol,
    required this.saldodol,
    required this.tc,
    required this.ccli01,
    required this.fcierre,
  });

  factory SaldoDinero.fromJson(Map<String, dynamic> json) => SaldoDinero(
        limiteoperativosoles: json["limiteoperativosoles"],
        limiteoperativodolares: json["limiteoperativodolares"],
        saldosol: json["saldosol"],
        saldodol: json["saldodol"],
        tc: json["tc"],
        ccli01: json["ccli01"],
        fcierre: json["fcierre"],
      );

  Map<String, dynamic> toJson() => {
        "limiteoperativosoles": limiteoperativosoles,
        "limiteoperativodolares": limiteoperativodolares,
        "saldosol": saldosol,
        "saldodol": saldodol,
        "tc": tc,
        "ccli01": ccli01,
        "fcierre": fcierre,
      };
}
