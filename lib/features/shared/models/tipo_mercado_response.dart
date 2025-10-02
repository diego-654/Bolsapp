class TipoMercadoResponse {
  final List<TipoMercadoService> data;
  final String msg;
  final int coderror;
  final bool success;

  TipoMercadoResponse({
    required this.data,
    required this.msg,
    required this.coderror,
    required this.success,
  });

  factory TipoMercadoResponse.fromJson(Map<String, dynamic> json) =>
      TipoMercadoResponse(
        data: List<TipoMercadoService>.from(
            json["data"].map((x) => TipoMercadoService.fromJson(x))),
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

class TipoMercadoService {
  final String codigo;
  final String descripcion;

  TipoMercadoService({
    required this.codigo,
    required this.descripcion,
  });

  factory TipoMercadoService.fromJson(Map<String, dynamic> json) =>
      TipoMercadoService(
        codigo: json["codigo"],
        descripcion: json["descripcion"],
      );

  Map<String, dynamic> toJson() => {
        "codigo": codigo,
        "descripcion": descripcion,
      };
}
