class RegistrarFavoritoResponse {
  final bool valid;
  final Data data;
  final dynamic message;
  final dynamic detail;
  final bool warning;

  RegistrarFavoritoResponse({
    required this.valid,
    required this.data,
    required this.message,
    required this.detail,
    required this.warning,
  });

  factory RegistrarFavoritoResponse.fromJson(Map<String, dynamic> json) =>
      RegistrarFavoritoResponse(
        valid: json["valid"],
        data: Data.fromJson(json["data"]),
        message: json["message"],
        detail: json["detail"],
        warning: json["warning"],
      );

  Map<String, dynamic> toJson() => {
        "valid": valid,
        "data": data.toJson(),
        "message": message,
        "detail": detail,
        "warning": warning,
      };
}

class Data {
  final int idfav;
  final String codcli;
  final String mercado;
  final String valor;
  final DateTime fecregistro;

  Data({
    required this.idfav,
    required this.codcli,
    required this.mercado,
    required this.valor,
    required this.fecregistro,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        idfav: json["idfav"],
        codcli: json["codcli"],
        mercado: json["mercado"],
        valor: json["valor"],
        fecregistro: DateTime.parse(json["fecregistro"]),
      );

  Map<String, dynamic> toJson() => {
        "idfav": idfav,
        "codcli": codcli,
        "mercado": mercado,
        "valor": valor,
        "fecregistro": fecregistro.toIso8601String(),
      };
}
