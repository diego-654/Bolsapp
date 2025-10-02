class FondosResponse {
  final int coderror;
  final bool success;
  final String? msg;
  final List<Fondo>? data;

  FondosResponse({
    required this.coderror,
    required this.success,
    this.msg,
    this.data,
  });

  FondosResponse copyWith({
    int? coderror,
    bool? success,
    String? msg,
    List<Fondo>? data,
  }) =>
      FondosResponse(
        coderror: coderror ?? this.coderror,
        success: success ?? this.success,
        msg: msg ?? this.msg,
        data: data ?? this.data,
      );

  factory FondosResponse.fromJson(Map<String, dynamic> json) => FondosResponse(
        coderror: json["coderror"],
        success: json["success"],
        msg: json["msg"],
        data: json["data"] == null
            ? []
            : List<Fondo>.from(json["data"]!.map((x) => Fondo.fromJson(x))),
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

class Fondo {
  final String codFondo;
  final String nombreCliente;
  final String nombreFondo;
  final String codParticipe;
  final String f86Mon;
  final String moneda;
  final String valorCuota;
  final String saldoCuotas;
  final String valorActual;

  Fondo({
    required this.codFondo,
    required this.nombreCliente,
    required this.nombreFondo,
    required this.codParticipe,
    required this.f86Mon,
    required this.moneda,
    required this.valorCuota,
    required this.saldoCuotas,
    required this.valorActual,
  });

  Fondo copyWith({
    String? codFondo,
    String? nombreCliente,
    String? nombreFondo,
    String? codParticipe,
    String? f86Mon,
    String? moneda,
    String? valorCuota,
    String? saldoCuotas,
    String? valorActual,
  }) =>
      Fondo(
        codFondo: codFondo ?? this.codFondo,
        nombreCliente: nombreCliente ?? this.nombreCliente,
        nombreFondo: nombreFondo ?? this.nombreFondo,
        codParticipe: codParticipe ?? this.codParticipe,
        f86Mon: f86Mon ?? this.f86Mon,
        moneda: moneda ?? this.moneda,
        valorCuota: valorCuota ?? this.valorCuota,
        saldoCuotas: saldoCuotas ?? this.saldoCuotas,
        valorActual: valorActual ?? this.valorActual,
      );

  factory Fondo.fromJson(Map<String, dynamic> json) => Fondo(
        codFondo: json["cod_fondo"],
        nombreCliente: json["nombre_cliente"],
        nombreFondo: json["nombre_fondo"],
        codParticipe: json["cod_participe"],
        f86Mon: json["f86mon"],
        moneda: json["moneda"],
        valorCuota: json["valor_cuota"],
        saldoCuotas: json["saldo_cuotas"],
        valorActual: json["valor_actual"],
      );

  Map<String, dynamic> toJson() => {
        "cod_fondo": codFondo,
        "nombre_cliente": nombreCliente,
        "nombre_fondo": nombreFondo,
        "cod_participe": codParticipe,
        "f86mon": f86Mon,
        "moneda": moneda,
        "valor_cuota": valorCuota,
        "saldo_cuotas": saldoCuotas,
        "valor_actual": valorActual,
      };
}
