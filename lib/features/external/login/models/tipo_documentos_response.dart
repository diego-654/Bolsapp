class TipoDocumentosResponse {
  final List<TipoDocumento> data;
  final String msg;
  final int coderror;
  final bool success;

  TipoDocumentosResponse({
    required this.data,
    required this.msg,
    required this.coderror,
    required this.success,
  });

  factory TipoDocumentosResponse.fromJson(Map<String, dynamic> json) =>
      TipoDocumentosResponse(
        data: List<TipoDocumento>.from(
            json["data"].map((x) => TipoDocumento.fromJson(x))),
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

class TipoDocumento {
  final String codigo;
  final String descripcion;

  TipoDocumento({
    required this.codigo,
    required this.descripcion,
  });

  factory TipoDocumento.fromJson(Map<String, dynamic> json) => TipoDocumento(
        codigo: json["codigo"],
        descripcion: json["descripcion"],
      );

  Map<String, dynamic> toJson() => {
        "codigo": codigo,
        "descripcion": descripcion,
      };
}
