class TerminosBolsappResponse {
  final List<Datum> data;
  final String msg;
  final int coderror;
  final bool success;

  TerminosBolsappResponse({
    required this.data,
    required this.msg,
    required this.coderror,
    required this.success,
  });

  factory TerminosBolsappResponse.fromJson(Map<String, dynamic> json) =>
      TerminosBolsappResponse(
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
  final String titulo;
  final String descripcion;

  Datum({
    required this.titulo,
    required this.descripcion,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        titulo: json["titulo"],
        descripcion: json["descripcion"],
      );

  Map<String, dynamic> toJson() => {
        "titulo": titulo,
        "descripcion": descripcion,
      };
}
