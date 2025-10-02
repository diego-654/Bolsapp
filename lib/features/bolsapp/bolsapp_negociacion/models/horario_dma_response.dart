class HorarioDmaResponse {
  final List<Datum> data;
  final String msg;
  final int coderror;
  final bool success;

  HorarioDmaResponse({
    required this.data,
    required this.msg,
    required this.coderror,
    required this.success,
  });

  factory HorarioDmaResponse.fromJson(Map<String, dynamic> json) =>
      HorarioDmaResponse(
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
        msg: json["msg"],
        coderror: json["coderror"],
        success: json["success"],
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "msg": msg,
        "coderror": coderror,
        "success": success,
      };
}

class Datum {
  final int codigo;
  final String estado;
  final String hora;

  Datum({
    required this.codigo,
    required this.estado,
    required this.hora,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        codigo: json["codigo"],
        estado: json["estado"],
        hora: json["hora"],
      );

  Map<String, dynamic> toJson() => {
        "codigo": codigo,
        "estado": estado,
        "hora": hora,
      };
}
