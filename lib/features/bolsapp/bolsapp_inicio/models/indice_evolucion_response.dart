class IndiceEvolucionResponse {
  final bool valid;
  final List<IndiceBVL> data;
  final dynamic message;
  final dynamic detail;
  final bool warning;

  IndiceEvolucionResponse({
    required this.valid,
    required this.data,
    required this.message,
    required this.detail,
    required this.warning,
  });

  factory IndiceEvolucionResponse.fromJson(Map<String, dynamic> json) =>
      IndiceEvolucionResponse(
        valid: json["valid"],
        data: List<IndiceBVL>.from(
            json["data"].map((x) => IndiceBVL.fromJson(x))),
        message: json["message"],
        detail: json["detail"],
        warning: json["warning"],
      );

  Map<String, dynamic> toJson() => {
        "valid": valid,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "message": message,
        "detail": detail,
        "warning": warning,
      };
}

class IndiceBVL {
  final num precio; // Changed from double to num to support both int and double
  final DateTime fecha;
  final DateTime fecRegistro;

  IndiceBVL({
    required this.precio,
    required this.fecha,
    required this.fecRegistro,
  });

  factory IndiceBVL.fromJson(Map<String, dynamic> json) => IndiceBVL(
        precio: json["precio"],
        fecha: DateTime.parse(json["fecha"]),
        fecRegistro: DateTime.parse(json["fecRegistro"]),
      );

  Map<String, dynamic> toJson() => {
        "precio": precio,
        "fecha": fecha.toIso8601String(),
        "fecRegistro": fecRegistro.toIso8601String(),
      };
}
