class TiposInstrumentoResponse {
  final List<TipoInstrumento> data;
  final String msg;
  final int coderror;
  final bool success;

  TiposInstrumentoResponse({
    required this.data,
    required this.msg,
    required this.coderror,
    required this.success,
  });

  factory TiposInstrumentoResponse.fromJson(Map<String, dynamic> json) =>
      TiposInstrumentoResponse(
        data: List<TipoInstrumento>.from(
            json["data"].map((x) => TipoInstrumento.fromJson(x))),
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

class TipoInstrumento {
  final String codigo;
  final String descripcion;

  TipoInstrumento({
    required this.codigo,
    required this.descripcion,
  });

  factory TipoInstrumento.fromJson(Map<String, dynamic> json) =>
      TipoInstrumento(
        codigo: json["codigo"],
        descripcion: json["descripcion"],
      );

  Map<String, dynamic> toJson() => {
        "codigo": codigo,
        "descripcion": descripcion,
      };
}
