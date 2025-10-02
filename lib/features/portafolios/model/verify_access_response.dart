class VerifyAccessResponse {
  final String msg;
  final int coderror;
  final bool success;
  final Data data;

  VerifyAccessResponse({
    required this.msg,
    required this.coderror,
    required this.success,
    required this.data,
  });

  factory VerifyAccessResponse.fromJson(Map<String, dynamic> json) =>
      VerifyAccessResponse(
        msg: json["msg"],
        coderror: json["coderror"],
        success: json["success"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "msg": msg,
        "coderror": coderror,
        "success": success,
        "data": data.toJson(),
      };
}

class Data {
  final String codigo;
  final String descripcion;

  Data({
    required this.codigo,
    required this.descripcion,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        codigo: json["codigo"],
        descripcion: json["descripcion"],
      );

  Map<String, dynamic> toJson() => {
        "codigo": codigo,
        "descripcion": descripcion,
      };
}
