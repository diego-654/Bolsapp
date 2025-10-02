class DiasFeriadosResponse {
  final List<Datum> data;
  final bool success;

  DiasFeriadosResponse({
    required this.data,
    required this.success,
  });

  factory DiasFeriadosResponse.fromJson(Map<String, dynamic> json) =>
      DiasFeriadosResponse(
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
        success: json["success"],
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "success": success,
      };
}

class Datum {
  final DateTime fecha;

  Datum({
    required this.fecha,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        fecha: DateTime.parse(json["fecha"]),
      );

  Map<String, dynamic> toJson() => {
        "fecha":
            "${fecha.year.toString().padLeft(4, '0')}-${fecha.month.toString().padLeft(2, '0')}-${fecha.day.toString().padLeft(2, '0')}",
      };
}
