class TiposVigenciaResponse {
  final bool status;
  final String message;
  final List<TipoVigencia> data;

  TiposVigenciaResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory TiposVigenciaResponse.fromJson(Map<String, dynamic> json) =>
      TiposVigenciaResponse(
        status: json["status"],
        message: json["message"],
        data: List<TipoVigencia>.from(json["data"].map((x) => TipoVigencia.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class TipoVigencia {
  final String codigo;
  final String descripcion;

  TipoVigencia({
    required this.codigo,
    required this.descripcion,
  });

  factory TipoVigencia.fromJson(Map<String, dynamic> json) => TipoVigencia(
        codigo: json["codigo"],
        descripcion: json["descripcion"],
      );

  Map<String, dynamic> toJson() => {
        "codigo": codigo,
        "descripcion": descripcion,
      };
}
