class SoporteResponse {
  final bool success;
  final String? mensaje;
  final String? celular;
  final String? msg;
  final int? coderror;

  SoporteResponse({
    required this.success,
    this.mensaje,
    this.celular,
    this.msg,
    this.coderror,
  });

  factory SoporteResponse.fromJson(Map<String, dynamic> json) =>
      SoporteResponse(
        success: json["success"],
        mensaje: json["mensaje: "],
        celular: json["celular"],
        msg: json["msg"],
        coderror: json["coderror"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "mensaje: ": mensaje,
        "celular": celular,
        "msg": msg,
        "coderror": coderror,
      };
}
