class BuscarPassResponse {
  final String nroDocumento;
  final String msg;
  final String codigo;
  final String pass;
  final bool success;

  BuscarPassResponse({
    required this.nroDocumento,
    required this.msg,
    required this.codigo,
    required this.pass,
    required this.success,
  });

  factory BuscarPassResponse.fromJson(Map<String, dynamic> json) =>
      BuscarPassResponse(
        nroDocumento: json["nro_documento"],
        msg: json["msg"],
        codigo: json["codigo"],
        pass: json["pass"],
        success: json["success"],
      );

  Map<String, dynamic> toJson() => {
        "nro_documento": nroDocumento,
        "msg": msg,
        "codigo": codigo,
        "pass": pass,
        "success": success,
      };
}
